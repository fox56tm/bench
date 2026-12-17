# Профилирование `spgemm` (`spla` `mxm-opencl` @ `1ab544aa`) на `coPapersDBLP`

Сбор выполнен на ветке `mxm-opencl` (коммит `1ab544aa`) для графа **`coPapersDBLP`** ($N = 540\,486$, $\text{nnz}(A) = 15\,245\,729$, $\text{nnz}(R) = 139\,827\,598$) и полуколец **`plus_times`** и **`pair_plus`**.

---

## 1. Текущий wall-clock и хост-профиль (`coPapersDBLP`, `plus_times` и `pair_plus`)

### 1.1 Итоговый wall-clock: `spla` vs `SuiteSparse:GraphBLAS`

Источник: [results.md](file:///home/dmitry-sergeev/SPLA/bench/results.md) (5 прогревов + 15 замеров, `taskset -c 0-7`, CPU `2.0 GHz`, GPU `1.2 GHz`, `1ab544aa`):

| Полукольцо | `spla` (mean / min) | `GraphBLAS` (mean / min) | Отношение (`mean`) | Отношение (`min`) | Корректность (`nnz` / `checksum`) |
| --- | ---: | ---: | ---: | ---: | --- |
| **`plus_times`** | **4462.16 / 4458.68 мс** | 2030.84 / 2013.08 мс | +119.7% (**2.20×**) | +121.5% (**2.21×**) | 100% (`139 827 598` / `765 599 186`) |
| **`pair_plus`** | **4910.42 / 4908.43 мс** | 4231.75 / 4215.11 мс | +16.0% (**1.16×**) | +16.4% (**1.16×**) | 100% (`139 827 598` / `67 355 025 546 327`) |

### 1.2 Хост-трейс одной измеренной итерации (после 2 прогревов)

Замер на `1ab544aa` (`warmup=2, iters=1`, без фиксации частот):

| Метрика / этап итерации | `coPapersDBLP / plus_times` | `coPapersDBLP / pair_plus` |
| --- | ---: | ---: |
| **Wall-clock итерации (`mxm_spla`)** | **4354.42 мс** | **4765.69 мс** |
| `clCreateBuffer`: `chunk_pool` (`CLAllocGeneral::alloc`, `3 758 096 384 B` = `3.50 GiB`) | **575.153 мс** | **549.208 мс** |
| `clCreateBuffer`: `R.Ap / R.Aj / R.Ax` (`cl_mxm_resize_csr`, `rows=540 486`, `nnz=139 827 598`) | **157.602 мс** (`sizeof(T)=4`, `1068.86 MiB`) | **238.463 мс** (`sizeof(T)=8`, `1602.26 MiB`) |
| **Итого `clCreateBuffer` (хост-аллокации)** | **732.755 мс (16.8%)** | **787.671 мс (16.5%)** |
| `clEnqueueReadBuffer #1` (`28 B`, `spgemm_snapshot`, blocking) | 2829.020 мс | 3116.200 мс |
| `clEnqueueReadBuffer #2` (`28 B`, `merge_snapshot`, blocking) | 720.911 мс | 778.457 мс |
| `clEnqueueReadBuffer #3` (`4 B`, `output_count`, blocking) | 0.426 мс | 0.384 мс |
| `final clFinish` (ожидание копирования `R.Ap` + `chunks_to_csr`) | 68.373 мс | 79.910 мс |
| **Итого чистое время GPU (ожидания `ReadBuffer` + `final clFinish`)** | **3618.730 мс (83.1%)** | **3974.951 мс (83.4%)** |
| Неучтённый остаток (прочий CPU-код / enqueue) | 2.935 мс (0.1%) | 3.068 мс (0.1%) |
| `chunk_pool_bytes` | `3 758 096 384 B` (`3.50 GiB`) | `3 758 096 384 B` (`3.50 GiB`) |
| `chunk_pointer_bytes` (`CLAllocLinear`) | `30 075 864 B` (`28.68 MiB`) | `30 075 864 B` (`28.68 MiB`) |
| `spgemm_chunk_alloc` | `1 264 461 632 B` (`1205.88 MiB`) | `1 889 805 664 B` (`1802.26 MiB`) |
| `final_chunk_alloc` | `1 852 074 592 B` (`1766.28 MiB`) | `2 769 728 896 B` (`2641.42 MiB`) |
| `chunk_segments_count` | `1` | `1` |

### Вывод по п. 1
Чёткая граница: **~83.1–83.4%** времени итерации (`3618.7 мс` для `plus_times`, `3975.0 мс` для `pair_plus`) — это чистое время выполнения GPU-кернелов, а **~16.5–16.8%** (`732.8 мс` / `787.7 мс`) — накладные расходы хоста на `clCreateBuffer` (`chunk_pool` + `R.Ap/Aj/Ax`). Перезапусков пула чанков нет (`chunk_segments_count = 1`).

---

## 2. Профиль GPU-кернелов и причины простоев (`coPapersDBLP`, `plus_times` и `pair_plus`)

Собрано на `1ab544aa` после `sudo sysctl -w dev.i915.perf_stream_paranoid=0` с `LD_PRELOAD=/usr/lib/x86_64-linux-gnu/libOpenCL.so.1` и `-knob collect-programming-api=true` (`warmup=1, iters=1`, итого 2 запуска каждого этапа за прогон).

### 2.1 Таблица VTune `gpu-hotspots` (`characterization-mode=overview`)

#### `coPapersDBLP / plus_times` (все основные кернелы и операции > 0.1 мс)

| Kernel / Task | Calls | Total (ms) | Avg (ms) | Occ (%) [SLM Lim] | SIMD | SLM (B) | EU Act / Stl / Idl (%) | SLM BW R+W (GB/s) | L3 BW (GB/s) | DRAM BW R+W (GB/s) | GWS | LWS | Barriers | Atomics |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | :---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `spla_mxm_compute_spgemm_part_kernel` | 2 | 5962.021 | **2981.010** | 57.2% [72.3%] | 16 | 25 888 | 48.7 / 51.0 / 0.3 | 40.91+22.79 (**63.70**) | 6.89 | 0.46+0.58 (**1.04**) | 7 622 912 | 256 | 1 217 648 674 | 743 210 045 |
| `spla_mxm_merge_generalized_kernel` | 1 | 548.575 | **548.575** | 57.0% [64.0%] | 16 | 29 280 | 49.2 / 50.6 / 0.2 | 29.47+14.95 (**44.42**) | 3.84 | 0.79+0.62 (**1.41**) | 6 174 720 | 256 | 91 536 354 | 39 267 206 |
| `spla_mxm_merge_max_chunks_kernel` | 1 | 547.933 | **547.933** | 57.1% [95.0%] | 16 | 19 712 | 49.3 / 50.5 / 0.2 | 29.49+14.96 (**44.45**) | 3.85 | 0.81+0.63 (**1.44**) | 6 174 720 | 256 | 91 488 188 | 39 245 542 |
| `spla_mxm_merge_simple_kernel` (iter 1) | 1 | 204.255 | **204.255** | 57.1% [61.2%] | 16 | 30 592 | 47.2 / 52.2 / 0.6 | 45.47+24.00 (**69.47**) | 6.48 | 2.21+1.74 (**3.94**) | 6 732 288 | 256 | 41 965 076 | 26 941 033 |
| `spla_mxm_merge_simple_kernel` (iter 2) | 1 | 200.662 | **200.662** | 57.0% [61.2%] | 16 | 30 592 | 47.8 / 52.2 / 0.0 | 46.25+24.41 (**70.66**) | 6.43 | 1.84+1.53 (**3.37**) | 6 734 336 | 256 | 41 946 304 | 26 928 255 |
| `spla_mxm_chunks_to_csr_kernel` | 2 | 147.488 | **73.744** | 93.1% [100%] | 16 | - | 20.6 / 79.4 / 0.0 | 12.43+0.49 (**12.92**) | 65.17 | 17.33+15.28 (**32.61**) | 24 576 | 256 | 24 234 788 | 0 |
| `clEnqueueReadBuffer` | 13 | 64.495 | 4.961 | 34.7% | - | - | 1.8 / 34.6 / 63.6 | 0.00 | 19.07 | 8.61+8.49 (17.10) | - | - | 0 | 0 |
| `clEnqueueCopyBuffer` | 17 | 41.762 | 2.457 | 95.0% | - | - | 5.7 / 94.1 / 0.2 | 0.00 | 53.14 | 26.71+26.52 (53.23) | - | - | 0 | 0 |
| `spla_mxm_merge_generalized_kernel` (tail) | 2 | 1.347 | 0.674 | 41.0% [64.0%] | 16 | 29 280 | 32.2 / 62.1 / 5.8 | 23.18+11.66 (34.84) | 7.03 | 1.03+1.16 (2.19) | 2 048 | 256 | 166 502 | 79 096 |
| `prefix_sum_prescan_unroll` | 2 | 0.585 | 0.292 | 88.8% [100%] | 16 | - | 58.6 / 32.5 / 8.9 | 18.83+3.64 (22.47) | 11.71 | 3.05+0.15 (3.19) | 270 336 | 256 | 66 477 | 0 |
| `determine_block_starts` | 2 | 0.388 | 0.194 | 0.0% [100%] | 16 | - | 0.0 / 0.0 / 100.0 | 0.00 | 0.00 | 0.00 | 540 544 | 64 | 0 | 0 |

#### `coPapersDBLP / pair_plus` (все основные кернелы и операции > 0.1 мс)

| Kernel / Task | Calls | Total (ms) | Avg (ms) | Occ (%) [SLM Lim] | SIMD | SLM (B) | EU Act / Stl / Idl (%) | SLM BW R+W (GB/s) | L3 BW (GB/s) | DRAM BW R+W (GB/s) | GWS | LWS | Barriers | Atomics |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | :---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `spla_mxm_compute_spgemm_part_kernel` | 2 | 6499.704 | **3249.852** | 57.1% [58.6%] | 16 | 31 968 | 48.7 / 51.3 / 0.0 | 38.06+20.90 (**58.96**) | 14.24 | 0.34+0.64 (**0.98**) | 7 622 912 | 256 | 1 217 613 456 | 743 162 186 |
| `spla_mxm_merge_generalized_kernel` | 1 | 576.176 | **576.176** | 57.1% [61.8%] | 16 | 30 304 | 49.6 / 50.4 / 0.0 | 28.07+14.24 (**42.31**) | 10.00 | 1.09+0.89 (**1.98**) | 6 174 720 | 256 | 91 560 096 | 39 292 269 |
| `spla_mxm_merge_max_chunks_kernel` | 1 | 573.979 | **573.979** | 57.1% [94.7%] | 16 | 19 776 | 49.8 / 50.2 / 0.0 | 28.15+14.28 (**42.43**) | 10.01 | 1.08+0.89 (**1.97**) | 6 174 720 | 256 | 91 488 218 | 39 243 154 |
| `spla_mxm_merge_simple_kernel` (iter 1) | 1 | 237.381 | **237.381** | 56.9% [61.2%] | 16 | 30 592 | 46.7 / 53.0 / 0.3 | 39.15+20.66 (**59.81**) | 34.68 | 2.41+2.13 (**4.54**) | 6 739 712 | 256 | 41 997 792 | 26 961 731 |
| `spla_mxm_merge_simple_kernel` (iter 2) | 1 | 234.337 | **234.337** | 57.0% [61.2%] | 16 | 30 592 | 47.3 / 52.7 / 0.0 | 39.66+20.93 (**60.59**) | 35.07 | 2.36+2.09 (**4.44**) | 6 737 664 | 256 | 42 004 202 | 26 966 479 |
| `spla_mxm_chunks_to_csr_kernel` | 2 | 173.469 | **86.734** | 93.2% [100%] | 16 | - | 19.7 / 79.9 / 0.4 | 10.60+0.42 (**11.02**) | 67.89 | 21.80+19.61 (**41.40**) | 24 576 | 256 | 24 290 276 | 2 016 |
| `clEnqueueReadBuffer` | 13 | 103.283 | 7.945 | 22.0% | - | - | 1.2 / 22.0 / 76.8 | 0.01 | 12.38 | 5.60+5.51 (11.11) | - | - | 2 624 | 0 |
| `clEnqueueCopyBuffer` | 17 | 73.393 | 4.317 | 92.5% | - | - | 14.3 / 85.2 / 0.6 | 0.00 | 45.51 | 23.06+22.87 (45.93) | - | - | 0 | 0 |
| `spla_mxm_merge_generalized_kernel` (tail) | 2 | 1.499 | 0.749 | 41.5% [61.8%] | 16 | 30 304 | 34.2 / 59.2 / 6.7 | 30.22+15.30 (45.52) | 15.55 | 1.53+1.40 (2.94) | 2 048 | 256 | 242 006 | 115 892 |
| `prefix_sum_prescan_unroll` | 2 | 0.588 | 0.294 | 93.0% [100%] | 16 | - | 61.8 / 33.4 / 4.8 | 17.90+3.45 (21.35) | 11.11 | 2.83+0.21 (3.04) | 270 336 | 256 | 63 290 | 0 |
| `determine_block_starts` | 2 | 0.390 | 0.195 | 0.0% [100%] | 16 | - | 0.0 / 0.0 / 100.0 | 0.00 | 0.00 | 0.00 | 540 544 | 64 | 0 | 0 |

*(Примечание: `SLM (B)` приведён по `.zeinfo` компилятора IGC; в таблице `merge_generalized` и `merge_max_chunks` на итерациях 1 и 2 чередовались или запускались по 1 разу в зависимости от `chunk_segments` / ветки merge.)*

### 2.2 Причины `EU Stalled` и данные `source-analysis=bb-latency` / `global-memory-accesses`

1. **Ограничение `bb-latency` на OpenCL-ядрах без DWARF:**
   При запуске `-knob gpu-profiling-mode=source-analysis -knob source-analysis=bb-latency` OpenCL-кернелы `spla` компилируются из строк без отладочной информации (`-g`), поэтому отчёт `vtune -report hotspots -group-by computing-task,source-line` (и `-group-by basic-block`, который вернул пустой результат) агрегирует время на уровне всего кернела с пометкой `[Unknown source file]`.
   Зафиксированные `Estimated GPU Cycles` (`plus_times`, 2 вызова):
   - `spla_mxm_compute_spgemm_part_kernel`: `2 189 828 302` циклов
   - `spla_mxm_merge_max_chunks_kernel`: `1 923 525 514` циклов
   - `spla_mxm_merge_generalized_kernel` (`GWS=2048`): `7 163 416 120` циклов (под инструментированием GTPin)

2. **Что однозначно показывают аппаратные счётчики (`overview` и `global-memory-accesses`):**
   - **Не упирается в DRAM/L3:** для `compute_spgemm_part` DRAM BW составляет всего **~1.0 GB/s** (`1.04 GB/s` `plus_times`, `0.98 GB/s` `pair_plus`), а L3 BW — **6.89–14.24 GB/s** (`GPU L3 Bandwidth Bound = 7.3%` от пика). При этом для `pair_plus` L3 BW в `compute_spgemm_part` вдвое выше (`14.24` vs `6.89 GB/s`) и в `merge_simple` в 5.4× выше (`34.8` vs `6.45 GB/s`) — прямое следствие GRF-спилла в `scratch` (`288–800 B`).
   - **Упирается в SLM, барьеры и 16-битные RMW-транзакции:**
     - **Occupancy = 57.0–57.2%** (4 из 7 потоков на EU) жёстко ограничен размером SLM (`SLM Use Limit = 58.6%–72.3%`).
     - **SLM BW = 59–71 GB/s** (`compute_spgemm_part` и `merge_simple`), **EU Stalled = 50.2%–53.0%**.
     - **~608.8 млн барьеров** и **~371.6 млн атомиков** за 1 вызов `compute_spgemm_part` (где большая часть `GPU Atomics` — аппаратные 16-bit SLM RMW от `ushort digit_counters`, см. п. 3.2).

### Вывод по п. 2
iGPU (Alder Lake-P GT1, 48 EU) **не упирается в глобальную память (DRAM BW ~1 GB/s, L3 Bound 7.3%)**. Половина времени EU (`50–53% EU Stalled`) уходит на **внутреннюю синхронизацию и работу с SLM в ядре алгоритма**: высокую плотность барьеров (`7–8` барьеров на каждый 4-битный проход `sort_radix`, ~609M барьеров за вызов), 16-битные SLM RMW (`ushort digit_counters`), а также ограничение occupancy на уровне `57.1%` из-за размера SLM (`25–32 KiB`). У `pair_plus` дополнительно добавляется паразитный трафик L3/scratch от GRF-спилла.

---

## 3. Проверка компилятора и ISA (`IGC_ShaderDumpEnable=1` + `ocloc disasm -device adl-p`)

Собрано на текущем `HEAD` (`1ab544aa`) при `NEO_CACHE_PERSISTENT=0 IGC_ShaderDumpEnable=1` и дизассемблировано через `ocloc disasm -device adl-p`.

### 3.1 Сводная таблица по 4 основным кернелам (`plus_times` и `pair_plus`)

| Полукольцо | Кернел | SIMD | Финальный RA pass | `slm_size` (B) | `grf_count` | `//.spill size` (B) | Scratch `send` в ISA | Flag spill (`store / load`) |
| --- | --- | ---: | --- | ---: | ---: | ---: | ---: | ---: |
| **`plus_times`** | `spla_mxm_compute_spgemm_part_kernel` | 16 | retry (`_1_`) | 25 888 | 128 | **0** | **0** | 19 / 47 |
| **`plus_times`** | `spla_mxm_merge_simple_kernel` | 16 | retry (`_1_`) | 30 592 | 128 | **0** | **0** | 12 / 32 |
| **`plus_times`** | `spla_mxm_merge_max_chunks_kernel` | 16 | retry (`_1_`) | 19 712 | 128 | **0** | **0** | 9 / 22 |
| **`plus_times`** | `spla_mxm_merge_generalized_kernel` | 16 | retry (`_1_`) | 29 280 | 128 | **0** | **0** | 9 / 28 |
| **`pair_plus`** | `spla_mxm_compute_spgemm_part_kernel` | 16 | retry (`_1_`) | 31 968 | 128 | **288** | **32** | 27 / 63 |
| **`pair_plus`** | `spla_mxm_merge_simple_kernel` | 16 | retry (`_1_`) | 30 592 | 128 | **800** | **34** | 14 / 48 |
| **`pair_plus`** | `spla_mxm_merge_max_chunks_kernel` | 16 | retry (`_1_`) | 19 776 | 128 | **416** | **21** | 9 / 30 |
| **`pair_plus`** | `spla_mxm_merge_generalized_kernel` | 16 | retry (`_1_`) | 30 304 | 128 | **608** | **37** | 9 / 44 |

*(Примечание: во всех случаях IGC при первом RA-проходе делал fallback на retry pass `_1_`, где для `plus_times` RA spill полностью ушёл в 0, а для `pair_plus` сохранился на уровне 288–800 B и 21–37 `hword scratch block read/write`.)*

### 3.2 Ассемблер одного прохода `sort_radix` в `compute_spgemm_part` (`items = 6`, Gen ISA)

По дизассемблеру `.text.spla_mxm_compute_spgemm_part_kernel.asm` (строки 2880–3345 для `plus_times`, `items = 6`):

1. **Число `send`-инструкций в SLM за один 4-битный проход — 52 `send` данных в SLM** (плюс 7–8 `send.dc0 synchronized SLM fence` и 7–8 `send.gtwy signal barrier`):
   - Обнуление 9 строк `digit_counters`: **9** × `send.dc1 (16|M0) untyped surface write with x`
   - Подсчёт 6 элементов в `digit_counters` (`ushort`): **6** × `send.dc0 (16|M0) byte gathering read 16b` + **6** × `send.dc0 (16|M0) byte scattering write 16b`
   - Чтение `raking_grid` (9 `uint`): **2** × `untyped surface read with xyzw` + **1** × `untyped surface read with x` (**3** `send`)
   - `spla_block_scan_sum_uint_scalar` (`scan_storage`): **1** × `untyped surface write with x` + **2** × `byte gathering read 32b` (**3** `send`)
   - Запись `raking_grid` (9 `uint`): **2** × `untyped surface write with xyzw` + **1** × `untyped surface write with x` (**3** `send`)
   - Чтение `*counter_ptrs[i]` для 6 элементов (`ushort`): **6** × `send.dc0 (16|M0) byte gathering read 16b`
   - Перекладка `keys[6]` в `scratch->exchange`: **6** × `untyped surface write with x` (scatter) + **2** × `untyped surface read with xyzw/xy` (vectorized gather) (**8** `send`)
   - Перекладка `payloads[6]` в `scratch->exchange`: **6** × `untyped surface write with x` (scatter) + **2** × `untyped surface read with xyzw/xy` (vectorized gather) (**8** `send`)

2. **Остались ли 16-битные атомарные RMW (`ushort`-счётчики)?**
   **Да, остались.** В [sort_radix.cl](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/sort_radix.cl#L46) `digit_counters` по-прежнему имеет тип `ushort`. За один проход генерируется **6** инструкций `send.dc0 (16|M0) byte scattering write 16b` (плюс 12 `byte gathering read 16b`), каждая из которых на Gen12 вызывает суб-dword RMW-транзакции в 32-битных банках SLM.

3. **Сколько барьеров внутри одного прохода `sort_radix`?**
   **7 барьеров на `bit == 0` и 8 барьеров на `bit > 0`** (по `send.gtwy signal barrier` + `send.dc0 synchronized SLM fence` перед каждым):
   - `#1` (`bit > 0`, [sort_radix.cl:68](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/sort_radix.cl#L68)): защита `exchange` от перезаписи `digit_counters` (общий `union`)
   - `#2` ([sort_radix.cl:91](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/sort_radix.cl#L91)): после подсчёта `digit_counters`
   - `#3` ([prefix_sum.cl:233](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/prefix_sum.cl#L233)): внутри `spla_block_scan_sum_uint_scalar`
   - `#4` ([sort_radix.cl:115](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/sort_radix.cl#L115)): после записи префиксов в `raking_grid`
   - `#5` ([sort_radix.cl:121](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/sort_radix.cl#L121)): после чтения `*counter_ptrs[i]` перед записью в `exchange`
   - `#6` ([sort_radix.cl:127](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/sort_radix.cl#L127)): после scatter `keys` в `exchange`
   - `#7` ([sort_radix.cl:132](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/sort_radix.cl#L132)): после gather `keys` перед scatter `payloads`
   - `#8` ([sort_radix.cl:138](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/sort_radix.cl#L138)): после scatter `payloads` в `exchange`

### Вывод по п. 3
- Для `plus_times` GRF-спилл в `scratch` полностью устранён (`0 B`, `0` scratch `send`), но сохраняется flag spill (`9–19` stores / `22–47` loads).
- Для `pair_plus` во всех 4 кернелах остаётся реальный GRF-спилл (`288–800 B`, `21–37` `hword scratch block read/write`).
- В `sort_radix` внутри одного прохода по-прежнему **7–8 барьеров** (из-за раздельного scatter/gather для `keys` и `payloads` + `union`) и **6 × `byte scattering write 16b`** (`ushort digit_counters`).
