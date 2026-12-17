# Декомпозиция $T_{\text{rest}}$ в `compute_spgemm_part` (`coPapersDBLP / plus_times`, `1ab544aa`)

---

## 1. Счётчики выполнений этапов $T_{\text{rest}}$ за 1 итерацию (`coPapersDBLP / plus_times`)

| Этап | Число выполнений за 1 итерацию | Примечание |
| --- | ---: | --- |
| **Основной `while (wd_work_available > 0)`** | **607 354** | Равно `total_sorts` |
| **`wd_assign_striped` + генерация пар + `min/max`** (блок A) | **607 354** | 1 раз на итерацию `while` |
| **`sort_radix`** (`spla_sac_radix_sort`) | **607 354** | 1 раз на итерацию `while` |
| **`combine`** (`spla_sac_combine_entries`) (блок B) | **607 354** | 1 раз на итерацию `while` |
| **`emit_chunk`** (`csp_emit_chunk_range`) (блок C) | **286 409** | Равно числу сгенерированных чанков (`47.16%` итераций `while` сбрасывают чанк, `52.84%` удерживают хвост в SLM) |

---

## 2. Разбивка `.asm` дампа `compute_spgemm_part` (`plus_times`) по блокам (A), (B), (C)

По дизассемблеру `.text.spla_mxm_compute_spgemm_part_kernel.asm`:

| Блок в теле `while` (вне `sort_radix`) | Строки ISA | Gen ISA инструкций | Барьеры (`send.gtwy`) в `spla` | `CTA_SYNC` / warp-примитивы в `GALATIC` | `byte scattering write 16b/8b` | `atomic_*` `send` |
| --- | --- | ---: | ---: | --- | ---: | --- |
| **(A) `wd_assign_striped` + генерация пар + `min/max`** | `2104–2881` | **698** | **1** (+1 перед циклом) | `2` (`__syncthreads()` в `wd` / после `min/max`) | **0** | **4 SLM `atomic_min/max`** (скалярные `1\|M0` на подгруппу) |
| **(B) `combine` + `last_row_count`** | `3300–4010` | **640** | **6** (1 после `sort` + 4 в `combine` + 1 после `last_row_count`) | **3** `__syncthreads()` в [SortAndCombine.cuh:155,161,179](file:///home/dmitry-sergeev/SPLA/GALATIC/include/device/SortAndCombine.cuh#L155-L179) + warp-shuffle scan в CUB | **0** | **0** |
| **(C) `emit_chunk` + удержание хвоста** | `4011–7605` | **3 132** | **9** | `5–9` `__syncthreads()` ([acSpGEMM_SpGEMM.cuh:625–1070](file:///home/dmitry-sergeev/SPLA/GALATIC/include/device/acSpGEMM_SpGEMM.cuh#L625-L1070)) | **0** | **1 SLM `atomic_or`** + **12 global `a64 atomic`** (`chunk_alloc`, `ptr_alloc`, `output_row_count`, `list_heads`, `shared_rows`, `chunk_count`) |

### Источник `44.7M GPU Atomics` в $T_{\text{rest}}$
- В блоках (A), (B), (C) **нет ни одного** `byte scattering write 16b/8b` в SLM.
- Почти весь объём `44.7M GPU Atomics` в $T_{\text{rest}}$ создают:
  1. **Блок (A):** `4` скалярных `atomic_min/max` в SLM на подгруппу (`4 × 16 = 64` на WG за итерацию `while`) $\times 607\,354 = \mathbf{38.87\text{M}}$ атомиков (**~87%** от $44.7\text{M}$).
  2. **Блок (C) (`emit_chunk`):** глобальные `a64` атомики (`chunk_alloc`, `chunk_pointer_alloc`, `output_row_count`, `output_row_list_heads`, `shared_rows_alloc`, `output_row_chunk_count`) на `286 409` чанков $\approx \mathbf{5.8\text{M}}$ атомиков (**~13%** от $44.7\text{M}$).

---

## 3. Контрольный эксперимент `1× combine` vs `2× combine` (`coPapersDBLP / plus_times`)

В `spla_sac_sort_and_combine_entries_with_col_bits` ([auto_mxm_compute_spgemm_part.hpp:2534-2538](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/generated/auto_mxm_compute_spgemm_part.hpp#L2534-L2538)) выполнен двойной вызов `spla_sac_combine_entries` на копии `(keys_tmp, values_tmp, states_tmp)` и оригинале `(keys, values, states)` с `barrier(CLK_LOCAL_MEM_FENCE)` между ними.
Корректность 100% сохранена: `nnz(R) = 139 827 598`, `checksum = 765 599 186`.

| Метрика (`compute_spgemm_part_kernel`) | `1× combine` (baseline) | `2× combine` (эксперимент) | $\Delta = \text{2×} - \text{1×}$ (**вклад `combine`**) | Доля в `1×` |
| --- | ---: | ---: | ---: | ---: |
| **Total Time (2 вызова, ms)** | 5 962.021 | 6 506.903 | **+544.882** | **9.1%** |
| **Avg Time (1 вызов, ms)** | **2 981.010** | **3 253.452** | **$T_{\text{combine}} = \mathbf{272.442}$** | **9.1%** |
| **GPU Barriers (за 1 вызов)** | 608 824 337 | 657 452 247 | **+48 627 910** | **8.0%** |
| **GPU Atomics (за 1 вызов)** | 371 605 022 | 371 616 380 | **+11 358** | **0.0%** |
| **EU Active / Stalled (%)** | 48.7% / 51.0% | 48.7% / 51.3% | 0.0% / +0.3% | — |
| **Occupancy (%)** | 57.2% | 57.1% | -0.1% | — |
| **SLM BW (R + W, GB/s)** | 63.70 | 62.28 | -1.42 GB/s | — |

---

## 4. Полная декомпозиция `compute_spgemm_part` (`1` вызов = `2 981.01 ms`)

| Компонент | Время (ms) | Доля времени | Барьеры (за 1 вызов) | Доля барьеров | `GPU Atomics` (за 1 вызов) | Доля атомиков |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| **`sort_radix`** (`607 354` вызовов) | **1 632.52** | **54.8%** | **435.95M** | **71.6%** | **326.95M** (16-bit SLM RMW) | **88.0%** |
| **`combine`** (`607 354` вызовов) | **272.44** | **9.1%** | **48.63M** | **8.0%** | **~0.01M** | **0.0%** |
| **`wd_assign_striped` + генерация пар + `emit_chunk`** | **1 076.05** | **36.1%** | **124.25M** | **20.4%** | **44.65M** (SLM `min/max` + `a64`) | **12.0%** |
| **Итого `compute_spgemm_part`** | **2 981.01** | **100.0%** | **608.82M** | **100.0%** | **371.61M** | **100.0%** |
