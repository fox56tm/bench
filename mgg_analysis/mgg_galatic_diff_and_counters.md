# `merge_generalized`: GALATIC Line-by-Line Comparison & Clarifying Counters (`coPapersDBLP/plus_times`)

---

## Part 1. Line-by-Line Comparison: `spla` (`mxm_merge_generalized.cl`) vs `GALATIC` (`acSpGEMM_MergeGeneralized.cuh`)

`spla/src/opencl/kernels/mxm_merge_generalized.cl` is a **1-to-1 literal port** of `GALATIC/include/device/acSpGEMM_MergeGeneralized.cuh` for `binarySearch`, `getSample`, and the resampling / halving / `globalPath` loop.

### 1.1 `spla_mgg_binary_search` vs `GALATIC::binarySearch`

| Aspect | `GALATIC` (`acSpGEMM_MergeGeneralized.cuh:50-88`) | `spla` (`mxm_merge_generalized.cl:202-232`) | Match? |
| --- | --- | --- | --- |
| Empty / bounds fast paths | `count == 0 -> 0`; `target < start[0] -> 0`; `target > start[count-1] -> count` | `count == 0u -> 0u`; `target < values[0] -> 0u`; `target > values[count-1u] -> count` | **Identical** |
| Midpoint & loop | `while (lower_bound <= upper_bound)`, `tmp_loc = (lower_bound + upper_bound) >> 1` | `while (lower <= upper)`, `middle = (lower + upper) >> 1u` | **Identical** |
| Duplicate skip on hit | `while (tmp_loc < count && start[tmp_loc] == target) ++tmp_loc; return tmp_loc;` | `while (skip < count && values[skip] == target) ++skip; return skip;` | **Identical** |
| Not found return | `return lower_bound;` | `return lower;` | **Identical** |

### 1.2 `spla_mgg_get_sample` vs `GALATIC::getSample`

| Aspect | `GALATIC` (`acSpGEMM_MergeGeneralized.cuh:92-96`) | `spla` (`mxm_merge_generalized.cl:194-200`) | Match? |
| --- | --- | --- | --- |
| `alpha` | `float alpha = static_cast<float>(sample_point + 1) / num_samples;` | `const float alpha = (float) (sample_point + 1u) / (float) threads;` | **Identical** |
| Interpolation | `return (1 - alpha) * lower + alpha * upper;` | `return (MGG_INDEX_TYPE) ((1.0f - alpha) * (float) lower + alpha * (float) upper);` | **Identical** |
| `num_samples` (`THREADS`) | `THREADS` (typically `256` in GALATIC) | `MGG_THREADS = 128u` in `spla` | **Same formula**, `2×` coarser step (`1/128` vs `1/256`) |

### 1.3 Resampling Entry, `globalPath` Selection, and Halving

| Aspect | `GALATIC` (`acSpGEMM_MergeGeneralized.cuh:440-536, 686-700`) | `spla` (`mxm_merge_generalized.cl:524-615, 746-757`) | Match? |
| --- | --- | --- | --- |
| `last_path` check | `sample_offsets[THREADS-1] - elementsHandled <= ELEMENTS_PER_THREAD * THREADS` -> `threadIdx.x == THREADS - 1` sets `last_path = true` | `common.sample_offsets[MGG_THREADS-1u] - common.elements_handled <= MGG_TILE` -> `lid_s == MGG_THREADS - 1u` sets `last_path = 1u` | **Identical** (note: `MGG_TILE = 512`) |
| `path_boundary` check | `tid >= globalPath && tid < THREADS - 1 && off[tid] - handled <= TILE && off[tid+1] - handled > TILE && off[tid] - handled != 0` | `lid_s >= global_path && lid_s < MGG_THREADS - 1u && off[lid_s] - handled <= MGG_TILE && off[lid_s+1u] - handled > MGG_TILE && off[lid_s] - handled != 0u` | **Identical** |
| Entry to resampling | `sampling_required = __syncthreads_and(!path_boundary && !last_path); if (sampling_required) continue;` | `sampling_required = spla_mgg_block_and(&scratch, !(path_boundary != 0u \|\| last_path != 0u), lid_s); if (sampling_required != 0u) continue;` | **Identical** |
| `globalPath` update | `smem.globalPath = threadIdx.x + 1;` | `common.global_path = lid_s + 1u;` | **Identical** |
| Save `previous_min` | `uint32_t minColumnIdRow = smem.currentMinColumnIdRow;` | `const MGG_INDEX_TYPE previous_min = common.current_min_column;` | **Identical** |
| Update `currentMin` | `if (globalPath > 0 && globalPath != -1) currentMin = getSample(currentMin, currentMax, THREADS, globalPath - 1);` | `if (common.global_path > 0u && common.global_path != ~0) common.current_min_column = spla_mgg_get_sample(..., common.global_path - 1u);` | **Identical** |
| Halving condition & update | `if (minColumnIdRow == currentMin && globalPath != -1) currentMax = (currentMin + currentMax) >> 1;` | `if (previous_min == common.current_min_column && common.global_path != ~0) common.current_max_column = (common.current_min_column + common.current_max_column) >> 1u;` | **Identical** |
| Reset `globalPath` | `smem.globalPath = 0;` | `common.global_path = 0u;` | **Identical** |
| Post-tile resampling (`completed && currentMax != maxColumn`) | `globalPath = -1; currentMin = currentMax + 1; currentMax = maxColumn; sampling_required = true;` | `common.global_path = ~0; common.current_min_column = common.current_max_column + 1u; common.current_max_column = common.max_column; sampling_required = 1u;` | **Identical** |

**Key algorithmic takeaway:** There is **no porting bug** vs GALATIC. The high resampling/halving rate in `spla` comes from the exact GALATIC algorithm interacting with `MGG_TILE = 512` (`128` threads × `4` elements/thread) and `coPapersDBLP` row structure:
- Whenever `sample_offsets[0] - elements_handled > 512` (the very first sample already covers > 512 elements), `path_boundary` is false for all threads, `global_path` stays `0`, `previous_min == current_min_column` is trivially true, and the kernel falls back to `current_max_column = (min + max) >> 1u` (`halving`).
- Also whenever `global_path == 1` and `current_max - current_min < 128`, `getSample(..., 0)` rounds down to `current_min`, also triggering `halving`.

---

## Part 2. Three Clarifying Counters on `coPapersDBLP/plus_times`

Collected via `./bench/mxm_spla ~/marix/coPapersDBLP/coPapersDBLP.mtx plus_times 0 1` (`19,134` WGs, `N = 540,486`, `nnz(A) = 15,245,729`, `nnz(R) = 139,827,598`, `checksum = 765599186`).

### 2.1 `num_chunks` Distribution Across the `19,134` WGs

| Stat | `num_chunks` |
| --- | ---: |
| `min` | `16` |
| **`avg`** | **`35.5830`** |
| **`median`** | **`25`** |
| `p90` | `66` |
| `p99` | `155` |
| **`max`** | **`245`** |

**Cross-check against `total_bsearch_calls`:**
- `19,134 × 128 × 35.5830 = 87,148,287.6` → matches measured `calls_init = 87,148,288` **exact to the integer**.
- `calls_init + calls_resamp + calls_tile = 87,148,288 + 1,147,650,176 + 17,974,947 = 1,252,773,411` → matches previous run's `total_bsearch_calls = 1,252,773,411` **exact to the integer**, confirming zero reduction bugs.
- Note on why `calls_resamp = 1,147,650,176` is slightly below `153,559 × 128 × 35.5830` (`~699M` if uniform): WGs with **larger** `num_chunks` (tail up to `245`) execute more resampling rounds per WG (`1,147,650,176 / (153,559 × 128) = 58.39` weighted-average `num_chunks` per resampling round).

### 2.2 `total_bsearch_calls` Breakdown by Call Site

| Call Site | Location in `mxm_merge_generalized.cl` | Calls | Share of `1,252,773,411` |
| --- | --- | ---: | ---: |
| Initial sampling | `L486` (pre-loop) | `87,148,288` | **6.96%** |
| **Resampling** | `L558` (inside `if (sampling_required != 0u)`) | **`1,147,650,176`** | **91.61%** |
| Per-tile path | `L609` (after `global_path` chosen) | `17,974,947` | **1.43%** |
| **Total** | — | **`1,252,773,411`** | **100.00%** |

### 2.3 In-Tile Consecutive Resampling / Halving vs Post-Tile Resampling

| Category | Count | Share | Meaning |
| --- | ---: | ---: | --- |
| **`resamp_in_tile`** | **`131,114`** | **85.38%** of resamplings | Consecutive resamplings inside a tile (`L580 continue;`) **without** calling `sort_and_combine_device` |
| `resamp_after_tile` | `22,445` | **14.62%** of resamplings | Resampling triggered after completing a sub-interval tile (`L755`) |
| **Total resampling rounds** | **`153,559`** | **100.00%** | `19,134` initial + `153,559` resampling = `172,693` total sampling rounds |
| **`halving_in_tile`** | **`77,641`** | **100.00%** of halvings | **All** halving rounds (`current_max_column = (min + max) >> 1u`) occur consecutively inside a tile without `sort_and_combine_device` |
| `halving_after_tile` | `0` | **0.00%** | — |
