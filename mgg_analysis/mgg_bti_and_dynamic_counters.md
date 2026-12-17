# `merge_generalized`: BTI Audit (`/tmp/igc_mgg_g`) & Dynamic Counters (`coPapersDBLP/plus_times`)

## Part 1. Dynamic Counters on `coPapersDBLP/plus_times`

Collected via 64-bit register counters per WG (`lid == 0` for WG counters, SLM tree reduction in `scratch.reduce.flags` at WG exit for `bsearch`, 6× `atom_add` once at WG end), run via `./bench/mxm_spla ~/marix/coPapersDBLP/coPapersDBLP.mtx plus_times 0 1` (`N=540486`, `nnz(A)=15245729`, `nnz(R)=139827598`, `checksum=765599186`):

| Metric | Total | Per WG (`19,134` WGs) | Notes |
| --- | ---: | ---: | --- |
| `blocks` (WGs) | `19,134` | `1` | `GWS = 2,449,152`, `LWS = 128` |
| `total_input_elems` | `131,528,580` | `6,874.1` | Sum of `common.element_count[ci]` across all input chunks |
| `total_tiles` | `358,082` | `18.71` | Main merge loop iterations (`367.3` input elems/tile out of `512`) |
| `total_sampling_rounds` | `172,693` | `9.03` | `19,134` initial + `153,559` resamplings |
| `total_sampling_fallback` | `77,641` | `4.06` | **45.0%** of sampling rounds hit `previous_min == current_min_column` halving |
| `total_bsearch_calls` | `1,252,773,411` | `65,473.7` | **1.25B** calls to `spla_mgg_binary_search` |
| `total_bsearch_iters` | `6,975,558,141` | `364,563.5` | **6.98B** binary-search loop iterations (`5.57` iters/call avg) |

## Part 2. BTI Audit in `/tmp/igc_mgg_g` (`merge_generalized`)

Analyzed `/tmp/igc_mgg_g/OCL_asm9ca5c9357d210ac5_1_simd16_entry_0008.asm` with `-g` (`/tmp/igc_mgg_g/OCL_asm9ca5c9357d210ac5_1_simd16_entry_0008.isaasm` + `/tmp/igc_mgg/OCL_asm4371dd4bfddf7e8c.cl`).

### 2.1 SLM (`BTI == 0xFE`, non-A64) Memory `send` Instructions

| Count | Instruction Description |
| ---: | --- |
| 81 | `untyped surface read with x` |
| 68 | `untyped surface write with x` |
| 45 | `byte gathering read 32b` |
| 33 | `byte scattering write 32b` |
| 10 | `byte gathering read 16b` |
| 5 | `byte scattering write 16b` |
| 4 | `untyped surface read with xyzw` |
| 4 | `untyped surface write with xyzw` |
| 3 | `oword block read x1` |
| 1 | `untyped surface read with xy` |

**Total SLM `send` instructions:** `254`

### 2.2 Global (`BTI != 0xFE` or `a64`) Memory `send` Instructions

| Count | BTI | Instruction Description |
| ---: | --- | --- |
| 18 | `0xFF` | `a64 byte gathering read 32b` |
| 5 | `0x04` | `byte gathering read 32b` |
| 4 | `0x04` | `byte scattering write 32b` |
| 4 | `0x0F` | `byte scattering write 32b` |
| 4 | `0x04` | `untyped surface read with x` |
| 4 | `0x08` | `untyped surface read with x` |
| 3 | `0xFF` | `untyped a64 atomic int32 logical OR` |
| 2 | `0x04` | `oword aligned block read x1` |
| 2 | `0x0D` | `byte scattering write 32b` |
| 2 | `0x0E` | `untyped surface write with x` |
| 2 | `0xFF` | `untyped a64 atomic int32 integer add` |
| 2 | `0x0C` | `byte scattering write 32b` |
| 2 | `0x04` | `untyped surface write with x` |
| 1 | `0xFF` | `a64 dword gathering read` |
| 1 | `0x0C` | `byte gathering read 32b` |
| 1 | `0x01` | `byte gathering read 32b` |
| 1 | `0x0D` | `byte gathering read 32b` |
| 1 | `0x03` | `byte gathering read 32b` |
| 1 | `0x02` | `byte gathering read 32b` |
| 1 | `0xFF` | `a64 qword gathering read` |
| 1 | `0x0E` | `untyped surface read with x` |
| 1 | `0x0F` | `byte gathering read 32b` |
| 1 | `0x0F` | `untyped surface read with x` |
| 1 | `0x0F` | `oword aligned block read x1` |
| 1 | `0xFF` | `a64 dword scattering write` |
| 1 | `0x04` | `untyped surface write with xyzw` |
| 1 | `0x09` | `untyped surface write with xy` |
| 1 | `0x03` | `byte scattering write 32b` |
| 1 | `0x0F` | `untyped surface write with x` |

**Total Global `send` instructions:** `70`

### 2.3 All Global Reads/Writes Mapped to `.cl` Lines (`-g`)

**Verification:** 0 global reads/writes occur inside `sort_and_combine_device` or `work_distribution`. All 18 `a64 byte gathering read 32b` (`BTI=0xFF`) map to chunk-index accesses (`indices[0]`, `indices[count - 1u]`, `spla_mgg_binary_search`, `spla_mgg_sample`, and `keys[i] = indices[start + work_element[i]]`).

| `.asm` Line | BTI | vISA ID | `.cl` `LOC` | `send` Description | OpenCL Source |
| ---: | --- | --- | ---: | --- | --- |
| 2831 | `0xFF` | `$29` | 2781 | `a64 dword gathering read` | `common.run_flag    = *run_flag;` |
| 2840 | `0x0C` | `$33` | 2782 | `byte gathering read 32b` | `common.restart     = restart_completion[block + restart_offset];` |
| 2843 | `0x01` | `$22` | 2779 | `byte gathering read 32b` | `common.row         = shared_rows[block];` |
| 2857 | `0x0D` | `$17` | 2778 | `byte gathering read 32b` | `const uint handled = shared_rows_handled[block + restart_offset];` |
| 2892 | `0x03` | `$53` | 2783 | `byte gathering read 32b` | `common.sum_out     = common.restart > MGG_RESTART_FIRST_ITERATION ? (int) output_row_count[common.row] : 0;` |
| 2982 | `0x02` | `$92` | 2796 | `byte gathering read 32b` | `ulong     head         = output_row_list_heads[common.row];` |
| 3057 | `0x04` | `$131` | 1205 | `oword aligned block read x1` | `return *spla_chunk_const_num_field(header);` |
| 3101 | `0x04` | `$148` | 1209 | `byte gathering read 32b` | `return *spla_chunk_const_last_count_field(header);` |
| 3125 | `0x04` | `$159` | 1213 | `byte gathering read 32b` | `return *spla_chunk_const_first_count_field(header);` |
| 3148 | `0x04` | `$171` | 1225 | `byte scattering write 32b` | `*spla_chunk_first_count_field(header) \|= CHUNK_CONSUMED_FLAG;` |
| 3170 | `0x04` | `$187` | 1398 | `oword aligned block read x1` | `return *spla_direct_const_indices_offset_field(header);` |
| 3174 | `0x04` | `$199` | 1225 | `byte gathering read 32b` | `*spla_chunk_first_count_field(header) \|= CHUNK_CONSUMED_FLAG;` |
| 3188 | `0x04` | `$193` | 1406 | `byte gathering read 32b` | `return *spla_direct_const_multiplier_field(header);` |
| 3213 | `0x04` | `$202` | 1225 | `byte scattering write 32b` | `*spla_chunk_first_count_field(header) \|= CHUNK_CONSUMED_FLAG;` |
| 3233 | `0x04` | `$225` | 1209 | `byte gathering read 32b` | `return *spla_chunk_const_last_count_field(header);` |
| 3259 | `0x04` | `$248` | 1221 | `byte scattering write 32b` | `*spla_chunk_last_count_field(header) \|= CHUNK_CONSUMED_FLAG;` |
| 3304 | `0xFF` | `$268` | 0 | `a64 qword gathering read` | `<LOC 0>` |
| 3373 | `0xFF` | `$301` | 2872 | `a64 byte gathering read 32b` | `const MGG_INDEX_TYPE chunk_min = (MGG_INDEX_TYPE) indices[0];` |
| 3378 | `0xFF` | `$309` | 2873 | `a64 byte gathering read 32b` | `const MGG_INDEX_TYPE chunk_max = (MGG_INDEX_TYPE) indices[count - 1u];` |
| 3474 | `0xFF` | `$355` | 2804 | `untyped a64 atomic int32 logical OR` | `atomic_or(run_flag, CHUNK_FAIL_CHUNKS);` |
| 3592 | `0x0D` | `$397` | 2898 | `byte scattering write 32b` | `shared_rows_handled[block + restart_offset] = 1u;` |
| 4059 | `0x0E` | `$755` | 2951 | `untyped surface read with x` | `common.sample_offsets[lid] = restart_sample_offsets[block * MGG_THREADS + lid];` |
| 4088 | `0x0F` | `$767` | 2954 | `byte gathering read 32b` | `common.current_min_column = (MGG_INDEX_TYPE) restart_chunk_elements_consumed_and_path[helper + MGG_MIN_COLUMN_OFFSET];` |
| 4241 | `0xFF` | `$865` | 2661 | `a64 byte gathering read 32b` | `if ((MGG_INDEX_TYPE) target < (MGG_INDEX_TYPE) values[0]) {` |
| 4263 | `0xFF` | `$881` | 2664 | `a64 byte gathering read 32b` | `if ((MGG_INDEX_TYPE) target > (MGG_INDEX_TYPE) values[count - 1u]) {` |
| 4290 | `0xFF` | `$901` | 2672 | `a64 byte gathering read 32b` | `if ((MGG_INDEX_TYPE) target < (MGG_INDEX_TYPE) values[middle]) {` |
| 4344 | `0xFF` | `$943` | 2678 | `a64 byte gathering read 32b` | `while (skip < count && (MGG_INDEX_TYPE) values[skip] == (MGG_INDEX_TYPE) target) {` |
| 4473 | `0x0E` | `$1003` | 2942 | `untyped surface write with x` | `restart_sample_offsets[block * MGG_THREADS + lid] = offset;` |
| 4496 | `0x0F` | `$1014` | 2947 | `byte scattering write 32b` | `restart_chunk_elements_consumed_and_path[helper + MGG_MAX_COLUMN_OFFSET] =` |
| 4527 | `0x0F` | `$1027` | 2961 | `untyped surface read with x` | `(MGG_INDEX_TYPE) restart_chunk_elements_consumed_and_path[block * path_stride + wip];` |
| 4578 | `0x0F` | `$1049` | 2968 | `oword aligned block read x1` | `common.global_path     = (MGG_INDEX_TYPE) restart_chunk_elements_consumed_and_path[helper + MGG_GLOBAL_PATH_OFFSET];` |
| 4834 | `0x0F` | `$1154` | 2993 | `byte scattering write 32b` | `restart_chunk_elements_consumed_and_path[helper + MGG_GLOBAL_PATH_OFFSET] = (uint) common.global_path;` |
| 4998 | `0xFF` | `$1252` | 2661 | `a64 byte gathering read 32b` | `if ((MGG_INDEX_TYPE) target < (MGG_INDEX_TYPE) values[0]) {` |
| 5020 | `0xFF` | `$1268` | 2664 | `a64 byte gathering read 32b` | `if ((MGG_INDEX_TYPE) target > (MGG_INDEX_TYPE) values[count - 1u]) {` |
| 5047 | `0xFF` | `$1288` | 2672 | `a64 byte gathering read 32b` | `if ((MGG_INDEX_TYPE) target < (MGG_INDEX_TYPE) values[middle]) {` |
| 5101 | `0xFF` | `$1330` | 2678 | `a64 byte gathering read 32b` | `while (skip < count && (MGG_INDEX_TYPE) values[skip] == (MGG_INDEX_TYPE) target) {` |
| 5237 | `0x0E` | `$1392` | 3014 | `untyped surface write with x` | `restart_sample_offsets[block * MGG_THREADS + lid_s] = offset;` |
| 5747 | `0xFF` | `$1671` | 2661 | `a64 byte gathering read 32b` | `if ((MGG_INDEX_TYPE) target < (MGG_INDEX_TYPE) values[0]) {` |
| 5790 | `0xFF` | `$1687` | 2664 | `a64 byte gathering read 32b` | `if ((MGG_INDEX_TYPE) target > (MGG_INDEX_TYPE) values[count - 1u]) {` |
| 5817 | `0xFF` | `$1707` | 2672 | `a64 byte gathering read 32b` | `if ((MGG_INDEX_TYPE) target < (MGG_INDEX_TYPE) values[middle]) {` |
| 5871 | `0xFF` | `$1749` | 2678 | `a64 byte gathering read 32b` | `while (skip < count && (MGG_INDEX_TYPE) values[skip] == (MGG_INDEX_TYPE) target) {` |
| 6816 | `0xFF` | `$2365` | 3100 | `a64 byte gathering read 32b` | `keys[i] = (SacKey) indices[start + (uint) work_element[i]];` |
| 6832 | `0x04` | `$2379` | 2741 | `untyped surface read with x` | `return values[element];` |
| 6853 | `0x08` | `$2390` | 2731 | `untyped surface read with x` | `return (MGG_VALUE_TYPE) MGG_MUL(multiplier, values[element]);` |
| 6988 | `0xFF` | `$2461` | 3100 | `a64 byte gathering read 32b` | `keys[i] = (SacKey) indices[start + (uint) work_element[i]];` |
| 7004 | `0x04` | `$2475` | 2741 | `untyped surface read with x` | `return values[element];` |
| 7025 | `0x08` | `$2486` | 2731 | `untyped surface read with x` | `return (MGG_VALUE_TYPE) MGG_MUL(multiplier, values[element]);` |
| 7160 | `0xFF` | `$2557` | 3100 | `a64 byte gathering read 32b` | `keys[i] = (SacKey) indices[start + (uint) work_element[i]];` |
| 7176 | `0x04` | `$2571` | 2741 | `untyped surface read with x` | `return values[element];` |
| 7197 | `0x08` | `$2582` | 2731 | `untyped surface read with x` | `return (MGG_VALUE_TYPE) MGG_MUL(multiplier, values[element]);` |
| 7332 | `0xFF` | `$2653` | 3100 | `a64 byte gathering read 32b` | `keys[i] = (SacKey) indices[start + (uint) work_element[i]];` |
| 7348 | `0x04` | `$2667` | 2741 | `untyped surface read with x` | `return values[element];` |
| 7369 | `0x08` | `$2678` | 2731 | `untyped surface read with x` | `return (MGG_VALUE_TYPE) MGG_MUL(multiplier, values[element]);` |
| 8557 | `0xFF` | `$3516` | 1437 | `untyped a64 atomic int32 integer add` | `const uint base      = atomic_add(chunk_alloc, size);` |
| 8592 | `0xFF` | `$3544` | 3133 | `untyped a64 atomic int32 integer add` | `const uint position = atomic_add(chunk_pointer_alloc, 1u);` |
| 8619 | `0xFF` | `$3560` | 3137 | `untyped a64 atomic int32 logical OR` | `atomic_or(run_flag, CHUNK_FAIL_POINTERS);` |
| 8635 | `0xFF` | `$3568` | 3139 | `a64 dword scattering write` | `*chunk_pointer_pos = chunk_pointer_capacity;` |
| 8654 | `0x0C` | `$3577` | 3141 | `byte scattering write 32b` | `restart_completion[block + restart_offset] = common.restart;` |
| 8760 | `0x04` | `$3600` | 1192 | `byte scattering write 32b` | `*spla_chunk_firstrow_field(header)    = firstrow;` |
| 8795 | `0x04` | `$3611` | 1196 | `untyped surface write with xyzw` | `*spla_chunk_sort_key_field(header)    = sort_key;` |
| 8798 | `0x09` | `$3618` | 3150 | `untyped surface write with xy` | `chunks_pointers[position] =` |
| 8804 | `0x03` | `$3653` | 3154 | `byte scattering write 32b` | `output_row_count[common.row] = (uint) common.sum_out;` |
| 8837 | `0xFF` | `$3664` | 3130 | `untyped a64 atomic int32 logical OR` | `atomic_or(run_flag, CHUNK_FAIL_POOL);` |
| 8844 | `0x0C` | `$3671` | 3131 | `byte scattering write 32b` | `restart_completion[block + restart_offset] = common.restart;` |
| 9210 | `0x04` | `$3870` | 3181 | `untyped surface write with x` | `values[written + lid_out]  = scratch.out.data[LM_ADDR(lid_out)];` |
| 9214 | `0x04` | `$3874` | 3182 | `untyped surface write with x` | `indices[written + lid_out] = (MGG_INDEX_TYPE) scratch.out.index[LM_ADDR(lid_out)];` |
| 9287 | `0x0F` | `$3903` | 3188 | `untyped surface write with x` | `restart_chunk_elements_consumed_and_path[block * path_stride + wip] =` |
| 9327 | `0x0F` | `$3923` | 3194 | `byte scattering write 32b` | `restart_chunk_elements_consumed_and_path[helper + MGG_GLOBAL_PATH_OFFSET] = (uint) common.global_path;` |
| 9336 | `0x0F` | `$3927` | 3195 | `byte scattering write 32b` | `restart_chunk_elements_consumed_and_path[helper + MGG_ELEMENTS_HANDLED_OFFSET] = (uint) common.elements_handled;` |
| 9560 | `0x0D` | `$4011` | 3216 | `byte scattering write 32b` | `shared_rows_handled[block + restart_offset] = 1u;` |
