# Pre-Optimization Diagnostics: `coPapersDBLP` (`spla` OpenCL `mxm`)

- **Date:** 2026-12-07
- **Target Graph:** `coPapersDBLP` (`N = 540,486`, `nnz(A) = 15,245,729`, `nnz(R) = 139,827,598`, `plus_times`)
- **Baseline (`bench/results.md`):** `spla` = **11,588.10 ms** vs `GraphBLAS` = **2,027.64 ms** (**5.72× slower**)

---

## 1. Chunk Statistics & Skew (Before Merge Phase)

Measured directly on GPU buffers after `compute_spgemm_part` + `assign_combine_blocks` (`CL_MXM_THREADS=128`, `INPUT=2`, `RETAIN=1`, `LongRowCutOff=192`):

- **Total `shared_rows`:** `246,087` (`simple_blocks = 58,299`, `simple_rows = 91,159`, `max_chunks_rows = 135,794`, `generalized_rows = 19,134`)
- **All chunks (`chunks_pointers`):** `1,578,966` total chunks, of which **`271,442` (`17.19%`)** are **direct chunks** (`b_length >= 192`).

| Merge Path | Rows | `num_chunks` / row (`min / p50 / p90 / p99 / max / mean`) | Total Chunks | Direct Chunks (%) | Raw Input Elements | Direct Elements (%) |
| :--- | ---: | :--- | ---: | ---: | ---: | ---: |
| `merge_simple` | 91,159 | `2 / 2 / 2 / 2 / 2 / 2.00` | 182,318 | 0 (0.00%) | 21,699,632 | 0 (0.00%) |
| `merge_max_chunks` | 135,794 | `1 / 4 / 10 / 15 / 15 / 5.38` | 730,965 | 56,561 (7.74%) | 122,801,642 | 12,976,140 (10.57%) |
| `merge_generalized` | 19,134 | `16 / 25 / 66 / 155 / 245 / 35.58` | 680,846 | **214,881 (31.56%)** | **131,528,580** | **50,399,373 (38.32%)** |
| **Total (merge input)** | **246,087** | — | **1,594,129*** | **271,442** | **276,029,854** | **63,375,513 (22.96%)** |

*\*`1,594,129` chunk-list entries walked across shared rows vs `1,578,966` `chunks_pointers` (split front/back chunks can appear in two rows' lists).*

**Key takeaways:**
- Total raw elements entering merge = **`276,029,854`** (~**1.97×** `nnz(R) = 139.83M`), showing substantial redundant work due to small chunks (`RETAIN = 128` items).
- Just **19,134 rows (`3.5%` of matrix)** in `merge_generalized` accumulate **680,846 chunks** (`p99 = 155`, `max = 245`) and **131.5M raw elements** (**47.7%** of all merge input), of which **31.56% of chunks (38.32% of elements)** are **direct chunks** created because `LongRowCutOff = 192` (vs `1024` in GALATIC).

---

## 2. Root Cause of `restart_count = 1`

From `estimate_chunk_pool` and `compute_spgemm_part` pass snapshots:
- **Heuristic (`cl_mxm_chunk_estimate`):**
  - `a_avg_row = 28.21`, `b_avg_row = 28.21`, `single_chunk_estimate = 141.02` (`merges = 5`)
  - `output_estimate = 4.727e+08`, `intermediate_estimate = 4.730e+08`, `expected_nnz = 472,998,001`
  - Unclamped `raw_pool_bytes` ≈ `3.95 GiB`, **clamped to `max_pool_bytes = 0x70000000` (`1,879,048,192` bytes = `1.7500 GiB`)**.
  - `chunk_pointer_count = 14,846,723` (`118,773,784` bytes).
- **Actual execution:**
  - **Pass 1:** `flags = 1` (`CL_MXM_POOL_FAIL = 1`, `CL_MXM_POINTER_FAIL = 0`), `chunk_alloc = 1,879,079,168` bytes (`1.75003 GiB`), `pointer_alloc = 1,546,237`.
  - **Pass 2:** `flags = 0`, `chunk_alloc = 50,424,624` bytes (**`48.09 MiB`** / `0.0470 GiB`), `pointer_alloc = 1,578,966`.

**Conclusion:** `cl_mxm_chunk_estimate` did **not** underestimate; the restart is **100% caused by the hardcoded `1.75 GiB` (`0x70000000`) pool cap**. Pass 1 fell short by only **48.1 MiB (2.7%)**, forcing a second 1.75 GiB allocation and a second full `compute_spgemm_part` pass (~2.4 s wasted).

---

## 3. Real Kernel Compilation Stats (IGC Shader Dump)

Collected via `IGC_ShaderDumpEnable=1 IGC_DumpToCurrentDir=1` on `Intel(R) UHD Graphics` (Alder Lake-P GT1, TGLLP, 48 EUs, 65,536 B SLM):

| Kernel | SIMD | GRF | Inst Count | Private Mem / Thread | Scratch Spill Ops | Flag Spill (st/ld) | SLM (Bytes) |
| :--- | :---: | :---: | ---: | ---: | ---: | :---: | ---: |
| `spla_mxm_compute_spgemm_part_kernel` | **8** | 128 | 5,605 | 0 B | 0 | 19 / 47 | 11,616 |
| `spla_mxm_merge_max_chunks_kernel` | **8** | 128 | 8,309 | 0 B | 0 | 14 / 34 | 7,136 |
| `spla_mxm_merge_generalized_kernel` | **8** | 128 | 6,946 | 64 B (`8,192 B`/WG) | 0 | 23 / 59 | ~19,164 |
| `spla_mxm_merge_simple_kernel` | **16** | 128 | 2,349 | 128 B | 0 | 4 / 11 | 11,104 |
| `spla_mxm_chunks_to_csr_kernel` | **32** | 128 | 412 | 0 B | 0 | 2 / 2 | — |

- All three heavy kernels (`compute_spgemm_part`, `merge_max_chunks`, `merge_generalized`) compile at **SIMD8** (not SIMD32 as VTune misattributed to `prefix_sum_prescan_unroll`), with **0 GRF-to-scratch spills** (`scratch_ops = 0`).
- `merge_generalized` has **`private memory size = 64 B/thread`** (8,192 B per 128-thread WG) and **~19.2 KiB SLM** (mostly `MxMMergeGeneralizedCommon` `[256]` arrays), explaining its **57.1%** occupancy.

---

## 4. VTune `source-analysis` (`mem-latency`) Breakdown of `merge_generalized`

Collected on current `bench/mxm_spla` (`coPapersDBLP/plus_times`, 1 iter, `bench/vtune_results/coPapersDBLP_source_analysis`):
- **Kernel Average Latency:** `97` cycles (`Memory Reads = 97`, `Synchronization = 0`)
- **Total `Estimated GPU Cycles`:** **`959,060,437`**

| Category / Source Location (`OCL_asm7a1fa91dd5cbc2da.cl`) | Est. GPU Cycles | Share | Avg Latency (cycles) |
| :--- | ---: | ---: | ---: |
| **`spla_sac_radix_sort` (line 2170)** — 8 passes of 4-bit radix sort (`MGG_KEY_BITS=32`) | 472,874,959 | **49.31%** | 120 |
| **`spla_block_scan_sum_uint` (line 655)** — block scan inside radix sort | 157,966,127 | **16.47%** | 60 |
| **`spla_sac_combine_entries` (lines 2338–2340)** — subgroup prefix SLM reads | 50,938,762 | **5.31%** | 55–61 |
| **`wd_scan_sum` / `wd_scan_max` (lines 643, 649, 1794–1929)** — work distribution | ~52,000,000 | **~5.4%** | 63–215 |
| **`spla_mgg_binary_search` (lines 2614, 2617, 2625, 2631)** — global-mem binary search | 49,864,034 | **5.20%** | 140–171 |
| **Chunk/Direct reads (`lines 2678, 3014–3026`)** — `values[]`, `indices[]`, `common.*` | ~67,000,000 | **~7.0%** | 69–476 |
| **`spla_mgg_sort_index` (line 2524)** — initial chunk sort-key radix sort | 10,296,425 | **1.07%** | 116 |
| **Global write of 256 `elements_consumed` per tile (line 3108)** | 6,620,843 | **0.69%** | 158 |

**Key conclusion from `source-analysis`:**
Over **75% of all latency cycles** in `merge_generalized` come from **radix sort + block scan + combine + work distribution** (`spla_sac_radix_sort` + `spla_block_scan_sum_uint` alone = **65.78%**), **not** from binary search (**5.20%**) or the `elements_consumed` store (**0.69%**). This happens because `MGG_TILE = 512` (4× smaller than GALATIC's `2048`) forces `131.5M` elements through **>257,000 tiles**, each running **8 full 4-bit radix sort passes (`MGG_KEY_BITS = 32`)** even though `cols = 540,486` fits in 20 bits (≤5 passes) and dynamic `max_col - min_col` per tile is often smaller.
