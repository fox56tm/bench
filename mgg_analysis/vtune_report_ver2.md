# VTune & IGC Deep-Dive Report v2 (`spla` OpenCL `mxm`)

---

## Part 1. VTune

### 1. Line-Level Profiling (`source-analysis` with OpenCL `-g`)

Collected on `Intel(R) UHD Graphics` (Alder Lake-P GT1, 48 EUs, driver NEO OpenCL 3.0) with `SPLA_OPENCL_DEBUG=1` (`-g`) using `vtune -collect gpu-hotspots`:
- `bb-latency` (`-knob source-analysis=bb-latency`): `Estimated GPU Cycles` per OpenCL source line.
- `mem-latency` (`-knob source-analysis=mem-latency`): `Average Latency, Cycles` (`Memory Reads` vs `Synchronization`) per OpenCL source line.

> **Note on `spla_mxm_compute_spgemm_part_kernel`:** GTPin failed to instrument `spla_mxm_compute_spgemm_part_kernel` in both `coPapersDBLP/plus_times` and `amazon-2008/plus_times` (`Could not register to OCL function 118..155`, `Estimated GPU Cycles` empty even with `-knob computing-tasks-of-interest=spla_mxm_compute_spgemm_part_kernel`). On `amazon-2008/plus_times`, `merge_generalized` is not invoked (`max_row_sym = 100`), and `merge_simple` / `prefix_sum` / `determine_block_starts` were instrumented cleanly.

#### 1.1 `spla_mxm_merge_generalized_kernel` on `coPapersDBLP/plus_times` (`bb-latency`, total = `241,765,222` Estimated GPU Cycles)

| Section / Function | Preprocessed `.cl` Lines | Estimated GPU Cycles | Share |
| --- | --- | ---: | ---: |
| `spla_sac_radix_sort` (`L2206`) + `spla_block_scan_sum_uint` (`L668`) | `L2206`, `L668` | `102,649,772` | **42.5%** |
| `sort_and_combine_device` (combine, subgroup shuffles, state/memoffset) | `L2267–2540` | `25,383,567` | **10.5%** |
| **Total `sort_and_combine_device`** | — | **`128,033,339`** | **53.0%** |
| `work_distribution` (`wd_scan_sum`/`max` `L656`,`L662` + `L1819–2160`) | `L656`, `L662`, `L1819–2160` | `~43,400,000` | **~18.0%** |
| `merge_generalized_kernel` body (`barrier`, chunk load/store, `run_flag`) | `L2744–3210` | `44,777,317` | **18.5%** |
| `merge_generalized` helpers (`spla_mgg_binary_search`, sampling, `read_value`) | `L2541–2743` | `20,061,311` | **8.3%** |

**Top hot lines in `merge_generalized` (`bb-latency`):**
- `L668` (`SPLA_DEFINE_BLOCK_SCAN_SUBGROUP(spla_block_scan_sum_uint, ...)` inside radix sort): **52,437,644 cyc (21.7%)**
- `L2206` (`SPLA_DEFINE_BLOCK_RADIX_SORT(spla_sac_radix_sort, ...)`): **50,212,128 cyc (20.8%)**
- `L656` (`SPLA_DEFINE_BLOCK_SCAN_SUBGROUP(spla_block_scan_sum_int, ...)` in `wd_initialize`): **16,376,349 cyc (6.8%)**
- `L662` (`SPLA_DEFINE_BLOCK_SCAN_SUBGROUP(spla_block_scan_max_int, ...)` in `wd_assign_prepare`): **7,734,205 cyc (3.2%)**
- `L3069`, `L2963`, `L3158`, `L3184`, `L3197`, `L2890` (`barrier(CLK_LOCAL_MEM_FENCE)` in kernel body): **23,152,428 cyc (9.6%)**
- `L2672`, `L2642` (`spla_mgg_binary_search` + sampling barrier): **8,623,778 cyc (3.6%)**

#### 1.2 Origin of `27.26 GB/s` L3 BW at `Spill = 0` and `DRAM = 0.32 GB/s` (`mem-latency` on `coPapersDBLP/plus_times`)

In `mem-latency` (`spla_mxm_merge_generalized_kernel`, average read latency = **92 cycles**, `Synchronization` = **0 cycles**, `Estimated GPU Cycles` = `38,673,957`):

| Line | Source | Avg Latency (cyc) | Share of Mem-Latency Cycles | Cause |
| --- | --- | ---: | ---: | --- |
| `L2206` | `SPLA_DEFINE_BLOCK_RADIX_SORT` | `88` | **42.7%** (`16.52M`) | SLM scatter/gather exchange across 8 passes |
| `L668` | `SPLA_DEFINE_BLOCK_SCAN_SUBGROUP` | `56` | **10.1%** (`3.92M`) | Subgroup/SLM scan reads |
| `L2741` | `return values[element];` (`spla_mgg_read_value`) | **`493`** | **5.5%** (`2.13M`) | Scattered global chunk value reads (L3-resident) |
| `L2672` | `if (target < values[middle])` (`spla_mgg_binary_search`) | **`206`** | **3.4%** (`1.31M`) | Binary search probes into chunk indices |
| `L3100` | `keys[i] = (SacKey) indices[start + work_element[i]];` | **`257`** | **3.3%** (`1.27M`) | Scattered global chunk index reads (L3-resident) |
| `L3097`, `L3094`, `L3092`, `L3104` | `common.index_kind`, `current_path_elements`, `indexing`, `value_offset` | `96–157` | **5.9%** (`2.29M`) | SLM `common` lookups per tile element |

- **Why DRAM is only `0.32–0.41 GB/s` while L3 is `26–27 GB/s`:** The chunk working set for the `19,134` rows merged in `merge_generalized` fits in L3 cache. Every tile performs scattered global reads (`L2741` at `493` cyc, `L3100` at `257` cyc) and binary-search probes (`L2672` at `206` cyc) that hit L3 rather than DRAM, generating `27.26 GB/s` L3 traffic.

---

### 2. EU Stall & Bandwidth / Instruction Breakdown (`gpu-hotspots`)

Collected on `coPapersDBLP/plus_times` via `overview`, `global-memory-accesses`, and `instruction-count`:

| Metric | `spla_mxm_compute_spgemm_part_kernel` | `spla_mxm_merge_generalized_kernel` | `spla_mxm_merge_max_chunks_kernel` |
| --- | ---: | ---: | ---: |
| **Total Time (ms)** (`overview`) | `5903.489` (2 calls) | `4044.217` (1 call) | `851.610` (1 call) |
| **EU Active / Stalled / Idle** | `50.1% / 49.9% / 0.1%` | `25.9% / 74.0% / 0.1%` | `66.4% / 33.5% / 0.1%` |
| **Occupancy (Actual / Peak SLM Limit)** | `57.1% / 80.6%` | `28.6% / 46.3%` | `99.8% / 100.0%` |
| **SLM Read / Write BW (GB/s)** (`gma`) | `41.20 / 25.61` | *(not in `gma` top)* | *(not in `gma` top)* |
| **L3 BW (GB/s)** | `8.10` | `27.26` | `6.60` |
| **DRAM Read / Write BW (GB/s)** (`gma`) | `0.59 / 0.82` | `~0.32` (total) | `~2.08` (total) |
| **GPU Barriers** | `1,683,202,484` | `263,604,880` | `351,282,546` |
| **GPU Atomics** | `669,345,562` | `94,832,164` | `116,698,934` |

**Instruction Mix (`instruction-count`, `compute_spgemm_part` on `coPapersDBLP/plus_times`):**
- Total: `197,823,744` (SIMD utilization `86.8%`)
- `Other` (bit/mov/sel/addr): `90,897,168` (**45.9%**)
- `Int32 & SP Float`: `60,255,912` (**30.5%**)
- `Send` (SLM + L3/global): `19,410,704` (**9.8%**)
- `Control Flow`: `12,792,431` (**6.5%**)
- `Int16 & HP Float`: `10,742,410` (**5.4%**)
- `Synchronization`: `3,644,737` (**1.8%**)

**Problem Class Diagnosis:**
- **`merge_generalized` (`EU Stalled = 74.0%`, `Occupancy = 28.6%`):** Bound by **low occupancy (2 WGs/subslice due to SLM > 16 KB)** combined with **high-latency scattered L3 chunk reads (`206–493` cycles)** and **barrier serialization (`53%` of cycles in `sort_and_combine_device`, `9.6%` in kernel-body barriers)** that cannot be hidden with only 2 WGs/subslice.
- **`compute_spgemm_part` (`EU Stalled = 49.9%`, `Occupancy = 57.1%`):** Bound by **heavy SLM traffic (`41.2 GB/s` read + `25.6 GB/s` write)**, **barriers (`1.68B`)**, and **SLM/global atomics (`669M`)** at `80.6%` SLM occupancy ceiling.

---

## Part 2. Local Diagnostics

### 3. IGC Dump Audit: `compute_spgemm_part` & `sort_and_combine_device`

From `/tmp/igc_csp/OCL_asm36254ae22d4debc7_simd16_entry_0008.asm` (`PlusTimesSingleBlock`, `simd16`):
- **Source of `Spill = 1024` in `compute_spgemm_part`:**
  - `private memory size` = **`0`**, `%scratch` ops in `.isaasm` = **`1`** (`.decl` only, 0 actual scratch loads/stores).
  - `//.spill size 128` -> **128 B/lane real GRF register spill** (rounded to `1024` B `PerThreadScratchSpace` in VTune/NEO), NOT private memory arrays.
- **`CL_KERNEL_LOCAL_MEM_SIZE` & Occupancy (`80.6%` SLM limit):**
  - `Peak EU Threads Occupancy: SLM Use Limit(%) = 80.6%` on 64 KB SLM/subslice (`LWS = 128` = 8 SIMD16 threads/WG) corresponds to ~11 KB SLM/WG (5–6 WGs/subslice).
- **`spla_sac_radix_sort` passes, barriers, and atomics:**
  - `SPLA_BLOCK_RADIX_BITS = 4u` (`sort_radix.cl`).
  - **Atomics per pass:** **`0`** (uses per-thread private columns in `digit_counters` + raking scan + `spla_block_scan_sum_uint_scalar`).
  - **Barriers per pass:** `5` barriers on the first pass (`4` in `sort_radix.cl` + `1` in `spla_block_scan_sum_uint_scalar`), `6` barriers on each subsequent pass (`+1` at `L68` loop boundary). Total for `p` passes = `5 + 6 * (p - 1)`.
  - **Actual pass count:**
    - `compute_spgemm_part.cl`: dynamic `sort_bits = key_row_bits + key_col_bits` (per-block `col_range`).
    - `mxm_merge_generalized.cl` & `mxm_merge_max_chunks.cl`: hardcoded **`MGG_KEY_BITS = 32`** / **`MMC_KEY_BITS = 32`** -> **fixed 8 passes (`47` barriers/tile)** even when `cols = 540,486` only needs `20` bits (`5` passes = `29` barriers, **38% fewer barriers**)!
  - In `compute_spgemm_part` `.asm`, there are `105` `synchronized SLM fence` (`send.dc0`) instructions across the kernel.

---

### 4. Input Statistics (`belgium_osm`, `amazon-2008`, `coPapersDBLP`)

| Graph | `N` | `nnz(A)` | `max_deg(A)` | Symbolic Products (`A*A`) | `nnz(R)` | Global Duplicate Ratio (`sym / nnz(R)`) | Rows > 256 sym | Rows > 1024 sym |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `belgium_osm` | `1,441,295` | `1,549,970` | `5` | `1,470,177` | `1,466,933` | **1.002×** | `0` | `0` |
| `amazon-2008` | `735,323` | `5,158,388` | `10` | `46,082,867` | `25,366,745` | **1.82×** | `0` | `0` |
| `coPapersDBLP` | `540,486` | `15,245,729` | `419` | `765,599,186` | `139,827,598` | **5.48×** | `304,487` | `158,715` |

**`coPapersDBLP` `num_chunks` distribution (before intra-block dedup, `NNZ_PER_BLOCK = 256`, `CL_MXM_MAX_CHUNKS = 16`):**
- `0` chunks: `6,083` rows
- `1` chunk: `225,217` rows
- `2..8` chunks: `212,677` rows
- `9..16` chunks: `44,637` rows (`heavy_direct_under_16 = 0`)
- `17..32` chunks: **`34,125` rows (65.8% of all rows > 16 chunks)**
- `33..64` chunks: `12,883` rows
- `65..128` chunks: `4,028` rows
- `129..256` chunks: `832` rows
- `>256` chunks: `4` rows (`max_chunks = 268`)

In the actual `coPapersDBLP/plus_times` execution (VTune `GWS / 128`):
- `merge_simple`: `116,475` rows (`0.24s`)
- `merge_max_chunks`: `135,794` rows (`0.85s`, **99.8% occupancy**)
- `merge_generalized`: **`19,134` rows** (`3.5%` of `N`, **`4.04s` = 40%+ of GPU time**).
- Raising `CL_MXM_MAX_CHUNKS` from `16` to `32` would shift the majority of the `17..32`-chunk rows into `merge_max_chunks` (`99.8%` occupancy, `66–75%` EU active), directly cutting `merge_generalized` workload.

---

### 5. SLM ≤ 16 KB in `merge_generalized` at `Spill = 0`

Tested `CL_MXM_MAX_CHUNKS_GENERALIZED = 128u` in `cl_mxm_pipeline.hpp` (reducing `merge_generalized` SLM from ~19 KB to ~12 KB ≤ 16 KB, i.e., 4 WGs/subslice / `57.1%` occupancy) with `Spill = 0` on `coPapersDBLP/plus_times`:
- **Result:** **Still hangs** on Intel UHD Graphics driver `23.43` (timed out >180s on `plus_times` with no progress).
- **Conclusion:** The <16 KB SLM (4 WGs/subslice) hang in `merge_generalized` on driver `23.43` is **not** caused by private-memory scratch spills; `CL_MXM_MAX_CHUNKS_GENERALIZED` must remain `256u` (SLM > 16 KB, 2 WGs/subslice) on this driver.
