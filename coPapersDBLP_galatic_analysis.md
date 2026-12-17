# GALATIC → spla SpGEMM Port Analysis: `coPapersDBLP / plus_times`

All measurements, simulations, and ISA inspections below were collected on the current `spla` OpenCL build (`Intel(R) UHD Graphics`, 48 EUs, `1200 MHz`, `TGLLP`, driver `23.43.027642`, `coPapersDBLP.mtx`: `540 486` rows, `15 245 729` nnz, `R = A * A` has `139 827 598` nnz).

---

## 1. Host Profile and Allocations on `coPapersDBLP / plus_times`

Captured via `LD_PRELOAD` OpenCL API tracer (`1` warmup + `3` measured iterations, with `final clFinish` inserted right after `spla_mxm_chunks_to_csr_kernel` to isolate per-iteration host/device boundaries):

### 1.1 Per-iteration Host Breakdown

| Metric | Iter 1 | Iter 2 | Iter 3 | Mean (Iters 1–3) |
| --- | ---: | ---: | ---: | ---: |
| **Wall-clock / iter** | **4893.008 ms** | **4878.258 ms** | **4884.904 ms** | **4885.390 ms** |
| `clCreateBuffer` | 702.854 ms (4 calls, 4652.86 MiB) | 686.023 ms (6 calls, 4654.98 MiB) | 700.250 ms (4 calls, 4652.86 MiB) | **696.376 ms** |
| `clEnqueueReadBuffer (CL_TRUE)` | 4098.275 ms (4 calls, 76 B) | 4095.816 ms (4 calls, 76 B) | 4091.980 ms (4 calls, 76 B) | **4095.357 ms** |
| `final clFinish` (after `chunks_to_csr`) | 89.636 ms | 94.203 ms | 90.636 ms | **91.492 ms** |
| `clEnqueueNDRangeKernel` (host API) | 0.394 ms (20 calls) | 0.587 ms (20 calls) | 0.376 ms (20 calls) | **0.452 ms** |
| `clReleaseMemObject` | 0.090 ms (98 calls) | 0.085 ms (98 calls) | 0.079 ms (98 calls) | **0.085 ms** |
| `clSetKernelArg` | 0.058 ms (216 calls) | 0.061 ms (216 calls) | 0.057 ms (216 calls) | **0.059 ms** |
| `clCreateSubBuffer` | 0.009 ms (14 calls) | 0.011 ms (14 calls) | 0.010 ms (14 calls) | **0.010 ms** |
| Other host CPU work | 1.692 ms | 1.472 ms | 1.515 ms | **1.560 ms** |

**Why ~915 ms is non-kernel time:**
- **`clCreateBuffer` accounts for ~696.4 ms** per iteration (`~76%` of the non-kernel gap): `~549.3 ms` for `chunk_pool` (`3584.00 MiB`) + `~151.0 ms` for `R.Ap / R.Aj / R.Ax` (`1068.86 MiB`).
- **`final clFinish` (~91.5 ms)** drains `spla_mxm_chunks_to_csr_kernel` (GPU time + queue sync).
- The remaining `~2.2 ms` is OpenCL host API overhead (`ndrange`, `relMem`, `setArg`, `subBuf`) + `~1.6 ms` CPU glue, plus minor driver/readback sync latency across the 4 blocking `clEnqueueReadBuffer` calls:
  1. Status snapshot after `compute_spgemm_part` (28 B): **`2973.151 ms`** (`chunk_alloc=1 429 705 568`, `ptr_alloc=438 770`, `shared_rows=136 278`).
  2. `assign_combine_blocks` pass-1 count (4 B): **`0.318 ms`** (`80 729`).
  3. `assign_combine_blocks` pass-2 offsets (16 B): **`0.438 ms`** (`[80 729, 54 473, 1 076, 24 439]`).
  4. Status snapshot after `merge_*` + `prefix_sum` (28 B): **`1118.073 ms`** (`flag=0`, `chunk_alloc=2 199 270 688`, `ptr_alloc=592 451`, `out_cnt=139 827 598`).

### 1.2 Chunk Pool Estimates, Peak Usage, and CSR Output Allocations

From [cl_mxm_chunk_estimate.hpp](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/cl_mxm_chunk_estimate.hpp#L82-L133), [coPapersDBLP_pool.json](file:///home/dmitry-sergeev/SPLA/bench/optimiz/gipot2/coPapersDBLP_pool.json), and the live trace (Iter 3):

| Parameter / Buffer | Value | Notes |
| --- | ---: | --- |
| `output_estimate` | `472 711 680.96` | `overallocation_factor = 1.1f` |
| `intermediate_estimate` | `472 936 295.03` | `merges = 10.0`, `single_chunk_estimate = 282.01` |
| `expected_nnz` | **`472 936 295`** | **Does NOT hit** `max_expected_nnz = 500 000 000` cap |
| `chunk_pool_bytes` (allocated) | **`3 758 096 384 B` (`3584.00 MiB`)** | Clamped by `max_pool_bytes = 0xE0000000` (`3.5 GiB`) &lt; `global_mem / 3`; `clCreateBuffer` = **`549.264 ms`** |
| `spgemm_chunk_alloc` (after `compute_spgemm_part`) | `1 429 705 568 B` (`1363.47 MiB`) | Matches previous `~1363 MiB` figure (`38.0%` of pool) |
| **`final_chunk_alloc`** (peak after `merge_*`) | **`2 199 270 688 B` (`2097.39 MiB`)** | `58.5%` of allocated `3584 MiB` pool |
| `chunk_segments_count` | **`1`** | **No pool restarts** (`flag = 0` on first pass) |
| `R.Ap` (`cl_mxm_resize_csr`) | `2 161 948 B` (`2.06 MiB`) | `clCreateBuffer` = **`0.084 ms`** |
| `R.Aj` (`cl_mxm_resize_csr`) | `559 310 392 B` (`533.40 MiB`) | `clCreateBuffer` = **`72.446 ms`** |
| `R.Ax` (`cl_mxm_resize_csr`) | `559 310 392 B` (`533.40 MiB`) | `clCreateBuffer` = **`78.455 ms`** |
| **Total `R.Ap + R.Aj + R.Ax` alloc** | **`1068.86 MiB`** | **`150.985 ms`** |

---

## 2. Static Comparison Against GALATIC: `cut_off` and `merge_*` Routing

### 2.1 `LongRowCutOff` (`cut_off`) and `direct` Chunks

- **Formula:** Both GALATIC ([acSpGEMM_SpGEMM.cuh](file:///home/dmitry-sergeev/SPLA/GALATIC/include/device/acSpGEMM_SpGEMM.cuh#L93-L96)) and `spla` ([cl_mxm_compute_spgemm_part.hpp](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/cl_mxm_compute_spgemm_part.hpp#L175-L180)) compute:
  $$\text{LongRowCutOff} = (\text{INPUT\_ELEMENTS\_PER\_THREAD} + \text{RETAIN\_ELEMENTS\_PER\_THREAD}) \times \frac{\text{THREADS}}{2}$$
- **Actual values:**
  - `spla` ([cl_mxm_pipeline.hpp](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/cl_mxm_pipeline.hpp#L39-L43)): `THREADS = 256`, `INPUT = 4`, `RETAIN = 1` → `cut_off = (4 + 1) * 256 / 2 = 640`.
  - GALATIC benchmark traits ([performTestCase.cu](file:///home/dmitry-sergeev/SPLA/GALATIC/source/performTestCase.cu#L313)): `{256, 3, 2, 4, 4, 16, 256, 8}` (`THREADS = 256`, `INPUT = 4`, `RETAIN = 4`) → `LongRowCutOff = (4 + 4) * 256 / 2 = 1024`. (Smaller `128, 2, 1` traits in `minimal_example.cu` / `main.cu` give `192`).
- **`direct` chunks on `coPapersDBLP`:** Max row degree of $B$ (= $A$) is `419`. Since `419 < 640` (and `419 < 1024`), **`0` `direct` chunks** are emitted on `coPapersDBLP` in both `spla` and GALATIC.

### 2.2 Row-Distribution Thresholds (`merge_*` and `assign_combine_blocks_*`)

Comparing GALATIC's `CaseCombinerConverter` ([HelperFunctions.cuh](file:///home/dmitry-sergeev/SPLA/GALATIC/include/device/HelperFunctions.cuh#L349-L353)) and `assignCombineBlocks` ([HelperFunctions.cuh](file:///home/dmitry-sergeev/SPLA/GALATIC/include/device/HelperFunctions.cuh#L634-L723)) against `spla`'s [mxm_assign_combine_blocks.cl](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/mxm_assign_combine_blocks.cl#L140-L150) and [cl_mxm_assign_combine_blocks.hpp](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/cl_mxm_assign_combine_blocks.hpp#L76-L120):

| Case (`type`) | Condition (identical in GALATIC & `spla`) | Block Assignment | `coPapersDBLP` Live Counts |
| --- | --- | --- | --- |
| `0`: `merge_simple` | `chunks == 2 && max_per_row < 2048` (`2 * 256 * 4`) | Bin-packed via `BlockOffsetCombiner<256, 2048>` | `80 729` rows → `24 439` WGs (`GWS = 6 256 384`, `LWS = 256`) |
| `1`: `merge_max_chunks` | `(chunks & ~0x80000000u) < 16 && (chunks & 0x40000000u) == 0` | 1 WG per row | **`54 473` rows → `54 473` WGs (`GWS = 13 945 088`, `LWS = 256`)** |
| `2`: `merge_generalized` | Remaining (`chunks >= 16` or `CASE_DISTINCTION` set) | 1 WG per row | `1 076` rows → `1 076` WGs (`GWS = 275 456`, `LWS = 256`) |

**Conclusion:** The routing thresholds and `assign_combine_blocks` scan/packing logic in `spla` match GALATIC 1-to-1 (`80 729 + 54 473 + 1 076 = 136 278` shared rows). GALATIC's dispatch of `54 473` WGs (`GWS = 13 945 088`, `LWS = 256`) to `merge_max_chunks` is an exact consequence of `RETAIN = 1` chunking + identical routing.

---

## 3. CPU Simulation of `coPapersDBLP`: `spla` (`RETAIN = 1`) vs GALATIC (`RETAIN = 4`)

Extended `sim_sac.cpp` (`sim_sac_v2.cpp`) with exact parameters `THREADS = 256`, `NNZ_PER_BLOCK = 512`, `INPUT_ELEMENTS_PER_THREAD = 4`, and the two `emit_now` conditions:
- **`spla` (`RETAIN = 1`)**: `COMBINE_ITEMS = 1280`, `TEMP_ITEMS = 256`, `emit_now = (uniq_n >= 256 || work_rem == 0)` ([mxm_compute_spgemm_part.cl](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/mxm_compute_spgemm_part.cl#L928)). *(Note: the earlier `845 369` / `4.24M` simulation used `COMBINE_ITEMS = 1024` instead of `1280`.)*
- **GALATIC (`RETAIN = 4`)**: `COMBINE_ITEMS = 2048`, `TEMP_ITEMS = 1024`, `emit_now = (uniq_n >= 1024 || work_rem == 0 || last_row_count < uniq_n)` ([acSpGEMM_SpGEMM.cuh](file:///home/dmitry-sergeev/SPLA/GALATIC/include/device/acSpGEMM_SpGEMM.cuh#L612)).

### 3.1 Simulation Comparison

| Counter | Previous `sim_sac` (`COMBINE=1024`) | `spla` (`RETAIN=1, COMBINE=1280`) | GPU Live (`spla`) | GALATIC (`RETAIN=4, COMBINE=2048`) | Delta (`RETAIN=4` vs `RETAIN=1`) |
| --- | ---: | ---: | ---: | ---: | ---: |
| `while` iterations (`sac` calls) | 845 369 | 659 147 | — | **472 199** | **-28.4%** |
| Total radix-4 passes | 4.24M | 3 320 122 (`5.04`/iter) | — | **2 398 164** (`5.08`/iter) | **-27.8%** |
| Emitted chunks | — | 436 881 | 438 770 | **242 590** | **-44.5%** |
| `shared_rows` | — | 135 173 | 136 278 | **46 394** | **-65.7%** |
| `merge_simple` rows | — | 80 417 | 80 729 | **39 099** | **-51.4%** |
| `merge_max_chunks` WGs | — | 53 709 | 54 473 | **7 295** | **-86.4% (7.4× fewer)** |
| `merge_generalized` WGs | — | 1 047 | 1 076 | **0** | **-100% (eliminated)** |

### 3.2 Distribution of Chunk-Chain Lengths per Row

| Chunks per row | `spla` (`RETAIN = 1`) | GALATIC (`RETAIN = 4`) |
| ---: | ---: | ---: |
| 1 (non-shared) | 394 531 | 483 310 |
| 2 | 80 417 | 40 329 *(39 099 simple, 1 230 max_chunks)* |
| 3 | 26 372 | 4 797 |
| 4 | 10 818 | 993 |
| 5 | 5 704 | 239 |
| 6 | 3 545 | 31 |
| 7 | 2 309 | 5 |
| 8–15 | 5 070 *(1406, 1024, 791, 594, 410, 307, 238, 191)* | 0 |
| ≥ 16 (`merge_generalized`) | 1 047 | 0 |

---

## 4. Analysis of `spla_mxm_merge_max_chunks_kernel` on `coPapersDBLP / plus_times`

### 4.1 Work-Group Statistics and Load Imbalance

From [mxm_merge_max_chunks.cl](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/kernels/mxm_merge_max_chunks.cl) and the `RETAIN = 1` simulation over its `53 709` simulated WGs (matching the `54 473` live WGs):
- **Chunks per WG:** avg **`4.44`**, median **`4`**, p95 **`9`**, max **`15`**.
- **Elements per WG:** avg **`1521.7`**, min **`267`**, median **`1224`**, p95 **`3504`**, max **`7463`**.
- **Underloaded WGs & load imbalance:**
  - `942` WGs (`1.8%`) have `≤ 512` elements; `18 999` WGs (`35.4%`) have `≤ 1024` elements (`1` `while` iteration).
  - `34 710` WGs (`64.6%`) have `> 1024` elements, requiring `2`–`8` `while` iterations (total `105 001` `while` iterations, avg **`1.95` iterations/WG**).
- **Radix-sort passes, barriers, and atomics:**
  - `spla_mmc_sort_index` (line 509, once per WG) + `spla_mmc_sort_samples` (line 577, per `while` iter) + `spla_sac_sort_and_combine_entries` (line 876, per `while` iter) all use `SPLA_DEFINE_BLOCK_RADIX_SORT` with `SPLA_BLOCK_RADIX_BITS = 4` and hardcoded **`MMC_KEY_BITS = 32`** ([cl_mxm_merge_max_chunks.hpp](file:///home/dmitry-sergeev/SPLA/spla/src/opencl/cl_mxm_merge_max_chunks.hpp#L406)), even though `b_cols = 540 486` only requires 20 bits.
  - Each sort runs **`32 / 4 = 8` radix-4 passes** (`~6–7` `barrier(CLK_LOCAL_MEM_FENCE)` per pass). Thus each WG executes **`8 + 16 * k`** radix-4 passes (`24` for `k = 1`, avg **`~39.2`** passes/WG, `~2.1M` passes total), explaining the **`143.6M` barriers** in VTune.
  - Inside each `while` iteration, `spla_mmc_local_atomic_min(&common.use_max_id, id)` (line 719) and `spla_mmc_local_atomic_min(&common.take_elements[chunk], i + 1u)` (line 805) execute across threads alongside global `atomic_add` on `chunk_alloc` / `chunk_pointer_alloc`, explaining the **`78.1M` atomics**.

### 4.2 ISA & Register Spill Check (`IGC` Dump + `ocloc disasm`)

Inspected the exact compiled binaries from `coPapersDBLP / plus_times` via `IGC_ShaderDumpEnable=1` and `ocloc disasm -device tgllp`:

| Kernel | Final RA Pass | `SIMD` / `GRF` / `EU threads` | `instCount` | `slm_size` | `private memory size` | Real RA Register Spill |
| --- | --- | --- | ---: | ---: | ---: | --- |
| `spla_mxm_merge_max_chunks_kernel` | `GRAPH_COLORING_FF_BC_RA` (`_1_simd16`) | `16` / `128` / `7` | `5896` | `19 712 B` | `512 B` | **`0 B`** (`SpillMemOffset = 512`, `1` `oword` block read in `ocloc disasm`, `9` `%scratch` refs in `.isaasm` for private local arrays) |
| `spla_mxm_merge_simple_kernel` | `GRAPH_COLORING_FF_BC_RA` (`_1_simd16`) | `16` / `128` / `7` | `2952` | `30 592 B` | `0 B` | **`0 B`** (`0` scratch ops in `ocloc disasm`, `0` `SpillMemOffset`) |

*(Note: IGC's initial `GRAPH_COLORING_SPILL_FF_BC_RA` attempt for `merge_max_chunks` had `spill size 1472`, which was superseded in the final binary by `_1_simd16` `GRAPH_COLORING_FF_BC_RA` with `0 B` RA spill; `CL_KERNEL_PRIVATE_MEM_SIZE` reports `0 B` in both kernels.)*
