# Source of GPU Atomics and SLM/Barrier Analysis (`spla` OpenCL `mxm`)

## 1. Source of `669M / 117M / 95M` GPU Atomics

- **Mostly a hardware OA counter artifact from `SLM fence` / barrier gateways, plus real atomics in `compute_spgemm_part`:**
  - In `spla/src/opencl/kernels/mxm_merge_generalized.cl`, there are **zero** `__local` atomics and only **1** `lid == 0u` global `atomic_add(chunk_pointer_alloc, 1u)` per output chunk (`L680`, plus OOM-only `atomic_or` at `L351`, `L677`, `L684`). Yet VTune reports `94,832,164` `GPU Atomics` vs `263,604,880` `GPU Barriers` (`0.36×` ratio).
  - In `.asm` for `spla_mxm_merge_generalized_kernel`, there are **26** `send.dc0 ... synchronized SLM fence` (`0x0219E0FE`) instructions and only **1–2** `send.dc1 ... untyped a64 atomic int32 logical OR` (`0x040482FF`) instructions. Even `clEnqueueReadBuffer` in `belgium_osm/plus_times` reported `93,986` barriers / `39,533` atomics (`0.42×`).
  - In `spla/src/opencl/kernels/mxm_compute_spgemm_part.cl`, the same `SLM fence`/barrier counter accounts for the bulk of `669,345,562` (`0.40×` of `1,683,202,484` barriers), on top of real `__local` atomics (`L624` `consumedwork`, `L640` `chunk_pointer_position`, `L654–664`, `L952/956`) and global atomics (`L414` `output_row_count`, `L465/729–733` `output_row_chunk_count`, `L673` `chunk_pointer_alloc`).

---

## 2. Why `sort_radix.cl` Needs 6 Barriers/Pass & Why `L668` (`SPLA_DEFINE_BLOCK_SCAN_SUBGROUP`) Takes 21.7%

- **Why `L668` gets 21.7% (`52,437,644` Estimated GPU Cycles):**
  - In `spla/src/opencl/kernels/prefix_sum.cl` (`L305–306`), `SPLA_DEFINE_BLOCK_SCAN_SUBGROUP` expands `SPLA_DEFINE_BLOCK_SCAN_SCALAR` (`spla_block_scan_sum_uint_scalar`) on the same preprocessed macro line (`L668`).
  - Inside `spla_sac_radix_sort`, `spla_block_scan_sum_uint_scalar` is called 8 times (once per 4-bit pass), executing `sub_group_shuffle_up` + `barrier(CLK_LOCAL_MEM_FENCE)` (`L233`) + 8-subgroup SLM prefix loop (`L236–241`).
- **Why 6 barriers per pass (`5` on pass 0, `6` on passes 1..7) in `spla/src/opencl/kernels/sort_radix.cl`:**
  1. `L68` (passes 1..7): wait for previous pass's `digit_counters` reads before resetting.
  2. `L91`: wait for per-thread `digit_counters` writes before raking upsweep.
  3. `prefix_sum.cl:233`: wait for 8 subgroup aggregates in `spla_block_scan_sum_uint_scalar`.
  4. `L115`: wait for raking downsweep of `digit_counters` before reading digit offsets.
  5. `L121`: wait before writing `exchange` keys/values (because `digit_counters` and `exchange` share a `union`).
  6. `L129`: wait for `exchange` scatter before reading sorted keys/values.

---

## 3. `CL_MXM_MAX_CHUNKS` & `merge_max_chunks` SLM at `MAX_CHUNKS = 24, 32`

- **`coPapersDBLP` chunk distribution (estimated at `NNZ_PER_BLOCK = 256` before intra-block dedup):**
  - `0` chunks: `6,083`
  - `1` chunk: `225,217`
  - `2..8` chunks: `212,677`
  - `9..16` chunks: `44,637` (`heavy_direct_under_16 = 0`)
  - `17..32` chunks: **`34,125` rows (`65.8%` of all rows > 16 chunks)**
  - `33..64` chunks: `12,883`
  - `65..128` chunks: `4,028`
  - `129..256` chunks: `832`
  - `>256` chunks: `4` (`max_chunks = 268`)
  - After intra-block dedup in `compute_spgemm_part`, `19,134` rows (`GWS = 2,449,152 / 128`) actually reach `merge_generalized`.
- **`merge_max_chunks` SLM in `spla/src/opencl/cl_mxm_merge_max_chunks.hpp` (`L97–259`):**
  - `mmc_path_encoding_bits` uses `4` bits/chunk (`path_options = 8`), so `MAX_CHUNKS = 16` fits in `64` bits (`ulong`), with `common = 752 B` (4B) / `816 B` (8B) and total actual SLM `~7,168 B` (`<= 8,192 B`, 99.8% occupancy).
  - `MAX_CHUNKS = 24` (`96` bits) and `32` (`128` bits) **cannot** fit in 64-bit `MmcPath` with `path_options = 8`; widening `MmcPath` to 128 bits doubles `path_input` + `paths` (`~8 KB` at `24`, `~16 KB` at `32`), pushing total SLM to **`~10–11 KB`** (`24`) and **`~18+ KB`** (`32`) — exceeding `8,192 B` and dropping occupancy.
  - *(Alternative: `path_options = 4` (`3` bits/chunk) fits `MAX_CHUNKS = 21` in 64-bit `MmcPath` with `length = 1`, keeping SLM `<= 8,192 B`.)*

---

## 4. `compute_spgemm_part` SLM Layout (~11.5 KB) & Feasibility of `<= 8,192 B`

From `compute_spgemm_part_local_memory_bytes` in `spla/src/opencl/cl_mxm_compute_spgemm_part.hpp` (`L221–293`, `threads = 128`, `nnz_per_block = 256`, `4B` int):

| Buffer | Bytes | Lifetime / Notes |
| --- | ---: | --- |
| `scalar` | `112` | Control fields |
| `flattened_a` | `3,680` | `272 * 6 + 256 * 8`; live across combine/work_dist/sac phases |
| `comb` | `1,540` | `max(129 * 4 + 128 * 8, 272 * 4)`; live during combine/emit |
| `temp` (`union`) | `5,440` | Already a `union` of `temp_setup` (`5,440 B`), `temp_work_dist` (`3,812 B`), `temp_sac` (`~4,352 B`), `temp_emit` (`548 B`) |
| `work_sum` | `1,028` | `(256 + 1) * 4` |
| **Total** | **`~11,800` (`~11.5 KB`)** | — |

Because `temp` is already a `union` and `flattened_a + temp_setup` alone is `9,120 B > 8,192 B`, `compute_spgemm_part` **cannot** fit `<= 8,192 B` via further unioning without halving `NNZ_PER_BLOCK` (from `256` to `128`).
