# Сравнительный анализ объёма работы, алгоритмических счётчиков и VTune-профиля (`cit-Patents`, `coPapersDBLP`, `amazon-2008`, `plus_times`)

Собрано на ветке `mxm-opencl` (коммит `1ab544aa`) для полукольца **`plus_times`**.

---

## 1. Истинный объём работы по входной матрице (CPU-расчёт, `R = A * A`)

| Метрика | `cit-Patents` | `coPapersDBLP` | `amazon-2008` |
| --- | ---: | ---: | ---: |
| **$N$ (строки = столбцы)** | 3 774 768 | 540 486 | 735 323 |
| **$\text{nnz}(A)$** | 16 518 948 | 15 245 729 | 5 158 388 |
| **$\text{nnz}(R)$** | 68 848 721 | 139 827 598 | 25 366 745 |
| **$\text{FLOPs} = \sum_i \sum_{k \in A_i} \text{nnz}(B_k)$** | **82 152 992** | **765 599 186** | **46 082 867** |
| **Compression ratio ($\text{FLOPs} / \text{nnz}(R)$)** | **1.1932** | **5.4753** | **1.8167** |
| **FLOPs / строка $A$ (`mean`)** | 21.76 | 1 416.50 | 62.67 |
| **FLOPs / строка $A$ (`p95`)** | 97 | 6 264 | 100 |
| **FLOPs / строка $A$ (`p99`)** | 234 | 15 692 | 100 |
| **FLOPs / строка $A$ (`max`)** | 6 142 | 73 670 | 100 |

---

## 2. Алгоритмические счётчики `spla` (1 итерация `plus_times`, `1ab544aa`)

Конфигурация `spla` ([cl_mxm_pipeline.hpp](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/cl_mxm_pipeline.hpp#L39-L45)):
`THREADS = 256`, `NNZ_PER_THREAD = 2` (`nnz_per_block = 512`), `INPUT = 4`, `RETAIN = 2` (`cut_off = (4 + 2) * 256 / 2 = 768`), `MAX_CHUNKS = 16`.

| Счётчик | `cit-Patents` | `coPapersDBLP` | `amazon-2008` |
| --- | ---: | ---: | ---: |
| **Число WG (`block_count`, `determine_block_starts`)** | 32 264 | 29 777 | 10 075 |
| **Суммарное число запусков `sort_radix` (`total_sorts`)** | **71 137** | **607 354** | **37 189** |
| **`sort_radix` на WG (`mean` / `p99` / `max`)** | 2.20 / 4 / 9 | 20.40 / 62 / 91 | 3.69 / 4 / 4 |
| **FLOPs на WG (`mean` / `p99` / `max`)** | 2 546.3 / 5 677 / 11 662 | 25 711.1 / 75 194 / 108 169 | 4 574.0 / 5 088 / 5 120 |
| **Сгенерировано чанков (`spgemm_pointer_alloc`)** | **71 055** | **286 409** | **34 794** |
| **`spgemm_chunk_alloc` (B)** | 556 126 928 (530.36 MiB) | 1 264 461 632 (1205.88 MiB) | 205 248 512 (195.74 MiB) |
| **Всего общих строк (`num_shared_rows`)** | 17 806 | 83 636 | 8 566 |
| **`merge_simple`: строк / WGs / чанков** | 17 613 / 2 310 / 35 226 | 59 508 / 26 323 / 119 016 | 8 566 / 1 031 / 17 132 |
| **`merge_max_chunks`: строк (=WGs) / чанков** | 193 / 601 | 24 120 / 92 794 | 0 / 0 |
| **`merge_generalized`: строк (=WGs) / чанков** | 0 / 0 | 8 / 129 | 0 / 0 |

### Сверка с референсом на CUDA (`GALATIC/`)
- **`nnz_per_block` и число WG (`determine_block_starts`):** в `GALATIC` ([acSpGEMM_SpGEMM.cuh](file:///home/dmitry-sergeev/SPLA/GALATIC/include/device/acSpGEMM_SpGEMM.cuh#L81), [performTestCase.cu:313](file:///home/dmitry-sergeev/SPLA/GALATIC/source/performTestCase.cu#L313)) для `256`-поточного профиля используются `THREADS = 256`, `NNZ_PER_THREAD = 2`, т.е. `NNZ_PER_BLOCK = 512` и формула `divup(nnz(A), 512)` — **полное совпадение** с `spla` (`29 777` WG на `coPapersDBLP`, `32 264` WG на `cit-Patents`, `10 075` WG на `amazon-2008`).
- **Итоговое число чанков на `coPapersDBLP`:** `RETAIN` в `GALATIC` ([performTestCase.cu:313](file:///home/dmitry-sergeev/SPLA/GALATIC/source/performTestCase.cu#L313)) равен **`4`** (`1024` удерживаемых элементов, `cut_off = 1024`), а в `spla` (`1ab544aa`) равен **`2`** (`512` удерживаемых элементов, `cut_off = 768`). Поэтому число чанков не совпадает 1-в-1 с `GALATIC` (`RETAIN = 4` даёт заметно меньше сбросов чанков и меньше общих строк; в частности, при переходе `spla` с `RETAIN = 1` к `RETAIN = 2` число чанков на `coPapersDBLP` упало с `438 770` до `286 409`, а `num_shared_rows` — со `136 278` до `83 636`).

---

## 3. VTune `gpu-hotspots` (`overview`, `1ab544aa`, `warmup=1, iters=1` — 2 вызова)

Метрики **`spla_mxm_compute_spgemm_part_kernel`** (`SIMD = 16`, `LWS = 256`, `SLM = 25 888 B`):

| Метрика | `cit-Patents` | `coPapersDBLP` | `amazon-2008` |
| --- | ---: | ---: | ---: |
| **GWS** | 8 259 584 (`32 264` WG) | 7 622 912 (`29 777` WG) | 2 579 200 (`10 075` WG) |
| **Total Time (2 вызова, ms)** | **1094.200** | **5962.021** | **469.054** |
| **Avg Time (1 вызов, ms)** | **547.100** | **2981.010** | **234.527** |
| **GPU Barriers (2 вызова)** | 204 153 090 | 1 217 648 674 | 93 891 826 |
| **GPU Atomics (2 вызова)** | 126 539 705 | 743 210 045 | 56 363 879 |
| **SLM BW (R + W, GB/s)** | **55.78** | **63.70** | **60.50** |
| **L3 BW (GB/s)** | **11.58** | **6.89** | **9.52** |
| **DRAM BW (R + W, GB/s)** | **7.35** | **1.04** | **2.03** |
| **EU Active / Stalled (%)** | **43.3% / 56.1%** | **48.7% / 51.0%** | **46.6% / 53.4%** |
| **Occupancy (%)** | **57.2%** | **57.2%** | **57.1%** |

*(Сырые CSV-отчёты сохранены в [vtune_results_head](file:///home/dmitry-sergeev/SPLA/bench/vtune_results_head): `kernels_cit-Patents_plus_times.csv`, `kernels_coPapersDBLP_plus_times.csv`, `kernels_amazon-2008_plus_times.csv`.)*
