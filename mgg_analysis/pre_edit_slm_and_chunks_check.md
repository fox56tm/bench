# Pre-Edit Checks: `sort_radix` SLM & `coPapersDBLP` `merge_generalized` `num_chunks`

## 1. Exact `digit_counters` Size & Non-Union SLM Sizes (`threads = 128`, `slots = 544`)

From `spla/src/opencl/kernels/sort_radix.cl` (`L42–55`):
- **`digit_counters` (`ushort[9][128][2]`):** `9 * 128 * 2 * 2 = 4,608 B` (aliased with `raking_grid`: `128 * 9 * 4 = 4,608 B`).
- **`scan_storage` (`uint[LM_SIZE(129)]`):** `137 * 4 = 548 B`.
- **Total `radix` struct:** `5,156 B`.
- **`exchange` struct (`keys[544] + payloads[544]`):** `4,352 B` (4B value) / `6,528 B` (8B value).
- **Combined `SacRadixSortScratch` if `radix` and `exchange` are separated out of the `union`:** `9,508 B` (4B, `+4,352 B`) / `11,684 B` (8B, `+5,156 B`).

Resulting total kernel SLM (`union` → `struct` for `radix + exchange`):

| Kernel (SLM limit) | 4B Value (`plus_times`) | 8B Value (`pair_plus`) |
| --- | --- | --- |
| `merge_max_chunks` (`<= 8,192 B`) | `7,280 B` → **`10,260 B` (EXCEEDS)** | `7,344 B` → **`12,500 B` (EXCEEDS)** |
| `compute_spgemm_part` (`<= 16,384 B`) | `11,800 B` → **`15,868 B` (FITS)** | `12,888 B` → **`18,044 B` (EXCEEDS)** |
| `merge_generalized` (`<= 32,768 B`) | `15,964 B` → **`20,316 B` (FITS)** | `18,360 B` → **`23,516 B` (FITS)** |

*(Note: `merge_generalized` and `compute_spgemm_part` on 4B fit their respective `<= 32 KB` / `<= 16 KB` limits, while `merge_max_chunks` and 8B `compute_spgemm_part` exceed them.)*

---

## 2. Actual `num_chunks` Distribution for the `19,134` Rows Reaching `merge_generalized` on `coPapersDBLP`

Measured directly from `split.output_row_chunk_count` after `compute_spgemm_part` (`max_c = 245`, `0` heavy DirectChunks `< 16`):

| `num_chunks` Bucket | Rows | Share of `19,134` |
| --- | ---: | ---: |
| `16` *(currently routed to `merge_generalized` via `< MAX_MERGE_CHUNKS`)* | `1,407` | `7.4%` |
| **`17..21`** | **`5,410`** | **`28.3%`** |
| **`16..21` combined** | **`6,817`** | **`35.6%`** |
| `22..24` | `2,227` | `11.6%` |
| `25..32` | `3,469` | `18.1%` |
| `33..64` | `4,649` | `24.3%` |
| `65..128` | `1,536` | `8.0%` |
| `> 128` | `436` | `2.3%` |

*(Raising `MAX_CHUNKS` to `21` with `<=` routing moves `6,817` rows — **35.6%** of `merge_generalized` rows — into `merge_max_chunks`.)*
