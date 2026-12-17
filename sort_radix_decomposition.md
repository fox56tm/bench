# Декомпозиция `compute_spgemm_part` и анализ `sort_radix` (`coPapersDBLP / plus_times`, `1ab544aa`)

---

## 1. Контрольный эксперимент `1× sort` vs `2× sort` (`coPapersDBLP / plus_times`)

В `spla_sac_sort_and_combine_entries_with_col_bits` ([auto_mxm_compute_spgemm_part.hpp](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/generated/auto_mxm_compute_spgemm_part.hpp#L2534-L2538)) перед сжатием выполнен двойной вызов `spla_sac_radix_sort` с `barrier(CLK_LOCAL_MEM_FENCE)` между вызовами.
Корректность 100% сохранена: `nnz(R) = 139 827 598`, `checksum = 765 599 186`.

Сравнение VTune `gpu-hotspots` (`overview`, `warmup=1, iters=1`, 2 вызова `spla_mxm_compute_spgemm_part_kernel`):

| Метрика (`compute_spgemm_part_kernel`) | `1× sort` (baseline) | `2× sort` (эксперимент) | $\Delta = \text{2×} - \text{1×}$ (**вклад `sort_radix`**) | Доля в `1× sort` |
| --- | ---: | ---: | ---: | ---: |
| **Total Time (2 вызова, ms)** | 5 962.021 | 9 227.058 | **+3 265.037** | **54.8%** |
| **Avg Time (1 вызов, ms)** | **2 981.010** | **4 613.529** | **$T_{\text{sort}} = \mathbf{1\,632.519}$** | **54.8%** |
| **GPU Barriers (за 1 вызов)** | 608 824 337 | 1 044 775 784 | **+435 951 447** | **71.6%** |
| **GPU Atomics (за 1 вызов)** | 371 605 022 | 698 552 785 | **+326 947 762** | **88.0%** |
| **EU Active / Stalled (%)** | 48.7% / 51.0% | 49.1% / 50.8% | +0.4% / -0.2% | — |
| **Occupancy (%)** | 57.2% | 57.1% | -0.1% | — |
| **SLM BW (R + W, GB/s)** | 63.70 (`40.91+22.79`) | 69.12 (`42.68+26.44`) | +5.42 GB/s | — |

### Итоговая декомпозиция `compute_spgemm_part` (`1` вызов)
- **$T_{\text{sort}}$ (`sort_radix`):** **1 632.52 мс (54.8%)**, **436.0M барьеров (71.6%)**, **326.9M `GPU Atomics` (88.0% — 16-битные SLM RMW)**.
- **$T_{\text{rest}}$ (генерация пар, `wd_assign_striped`, `combine`, `emit_chunk`):** **1 348.49 мс (45.2%)**, **172.9M барьеров (28.4%)**, **44.7M `GPU Atomics` (12.0% — глобальные/SLM атомики)**.

*(Примечание: `2× sort` также содержит 1 дополнительный `barrier(CLK_LOCAL_MEM_FENCE)` между двумя вызовами `sort_radix`, т.е. ~0.6M барьеров из 436.0M — пренебрежимо мало, ~0.14%.)*

---

## 2. Сверка битности ключа и устройства сортировки: `spla` vs `GALATIC / CUB`

### 2.1 Состав и битность ключа сортировки
В обоих проектах ([auto_mxm_compute_spgemm_part.hpp:3696-3719](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/generated/auto_mxm_compute_spgemm_part.hpp#L3696-L3719) и [acSpGEMM_SpGEMM.cuh:584-591](file:///home/dmitry-sergeev/SPLA/GALATIC/include/device/acSpGEMM_SpGEMM.cuh#L584-L591)) ключ сортировки **составной `(row_local, col_id_local)`**, сдвинутый относительно минимумов текущего батча:
- `key = ((row - min_row) << key_col_bits) | (col - min_col)`
- На `coPapersDBLP` ($N = 540\,486$):
  - `key_col_bits = bit_width(max_col - min_col)` — **до 20 бит** на столбец;
  - `key_row_bits = bit_width(max_row - min_row + 1)` — обычно **4–6 бит** (при среднем `deg(A) = 28.2` в 512 nnz на WG помещается ~18 строк, максимум до 9 бит).
  - Суммарно `sort_bits = key_row_bits + key_col_bits` $\approx$ **24–25 бит** (6–7 4-битных проходов `sort_radix`).

### 2.2 Что передаёт `GALATIC` в `cub::BlockRadixSort` и как устроен проход в CUB
1. **`begin_bit / end_bit`:** в [SortAndCombine.cuh:154](file:///home/dmitry-sergeev/SPLA/GALATIC/include/device/SortAndCombine.cuh#L154) и [acSpGEMM_SpGEMM.cuh:591](file:///home/dmitry-sergeev/SPLA/GALATIC/include/device/acSpGEMM_SpGEMM.cuh#L591) `GALATIC` передаёт ровно `begin_bit = 0`, `end_bit = colBits + rowBits` — **идентично `spla`**.
2. **Тип счётчиков в `CUB`:** в [block_radix_rank.cuh:205-266](file:///home/dmitry-sergeev/SPLA/cub/cub/block/block_radix_rank.cuh#L205-L266) `DigitCounter = unsigned short` (`ushort`), упакованный по 2 в `PackedCounter = uint32_t` (`digit_counters[PADDED_COUNTER_LANES][BLOCK_THREADS][PACKING_RATIO]`). `spla` ([sort_radix.cl:46](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/sort_radix.cl#L46)) портировал эту структуру 1-в-1; но на Intel Gen12 запись в `ushort` в SLM транслируется в `byte scattering write 16b` и вызывает 16-битные RMW в 32-битных банках SLM.
3. **Барьеры на один 4-битный проход в `CUB`:**
   - В `BlockRadixRank::RankKeys` ([block_radix_rank.cuh:495,500](file:///home/dmitry-sergeev/SPLA/cub/cub/block/block_radix_rank.cuh#L495-L500)): **2** `CTA_SYNC()` + **1** `CTA_SYNC()` внутри `BlockScan` (`ScanCounters`) = **3 барьера**.
   - В `BlockRadixSort::SortBlocked` ([block_radix_sort.cuh:403-414](file:///home/dmitry-sergeev/SPLA/cub/cub/block/block_radix_sort.cuh#L403-L414)): **1** `CTA_SYNC()` после `RankKeys` + **1** в `ScatterToBlocked(keys)` + **1** в `ScatterToBlocked(values)` + **1** в конце цикла (кроме последнего прохода) = **6–7 барьеров на проход**.
   - В `spla` (`sort_radix.cl`): **7 барьеров** при `bit == 0` и **8 барьеров** при `bit > 0` (добавляется барьер на `bit > 0` перед затиранием `union` и отдельный барьер после чтения `counter_ptrs`).

---

## 3. Разбивка Gen ISA инструкций одного 4-битного прохода `sort_radix`

Анализ тела одного прохода в `.text.spla_mxm_compute_spgemm_part_kernel.asm` (`plus_times`, `items = 6`, строки `2891–3294` после `L35864:` до `while`):

| Категория Gen ISA инструкций | Число инструкций | Доля |
| --- | ---: | ---: |
| **ALU / `mov` / адресная арифметика** (`add`, `shl`, `and`, `shr`, `sel`, `cmp`, `mov`, `csel`) | **253** | **64.9%** |
| **SLM `send` (данные)** (`send.dc0` / `send.dc1` чтение/запись SLM) | **52** | **13.3%** |
| **Flag spill** (`mov f0/f1 <-> rX:uw`) | **32** | **8.2%** |
| **Control flow / sync.nop** (`sync.nop`, `while`) | **32** | **8.2%** |
| **Fence / Barrier** (`send.dc0 synchronized SLM fence` + `send.gtwy signal barrier` + `sync.bar`, 7 барьеров × 3 инстр.) | **21** | **5.4%** |
| **Итого за тело прохода (`bit == 0`)** | **390** | **100.0%** |

*(При `bit > 0` в начале прохода выполняется ещё 1 входной барьер: `+3` инструкции `fence/barrier`, итого 393 инструкции и 8 барьеров.)*
