# IGC Atomic & Send Instruction Dump Analysis (`merge_generalized` & `compute_spgemm_part`)

## 1. Summary

- `work_distribution` and `sort_and_combine_device`: **0** atomic instructions (neither SLM nor global).
- `merge_generalized`: **5** atomic instructions in `.isaasm` — **all 5 are global `svm_atomic` (scalar `1|M0`)**, **0 SLM atomics**, **49 `synchronized SLM fence`** instructions.
- `compute_spgemm_part`: **50** atomic instructions in `.isaasm` (**12 SLM `dword_atomic`**, **40 global `svm_atomic`**), **53 `synchronized SLM fence`** instructions.
- The `94.8M` (`merge_generalized`) and `669.3M` (`compute_spgemm_part`) `GPU Atomics` in VTune (`0.36x`–`0.40x` of `GPU Barriers`) are dominated by `synchronized SLM fence` / barrier-gateway OA counter artifacts rather than ~5,000 real `atomic_*` instructions per WG.

## 2. `merge_generalized` Atomics Mapped with `-g`

- `.isaasm`: `/tmp/igc_mgg_g/OCL_asm9ca5c9357d210ac5_1_simd16_entry_0008.isaasm`
- `.cl`: `/tmp/igc_mgg/OCL_asm4371dd4bfddf7e8c.cl`

| `.isaasm` Line | Scope | `.cl` `LOC` | vISA Instruction | OpenCL Source |
| ---: | --- | ---: | --- | --- |
| 2527 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 2804 | `svm_atomic.or (M1_NM, 1) V0269.0 %null.0 V0271.0 %null.0` | `atomic_or(run_flag, CHUNK_FAIL_CHUNKS);` |
| 5925 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1437 | `svm_atomic.add (M1_NM, 1) V1713.0 V1718.0 V1716.0 %null.0` | `const uint base      = atomic_add(chunk_alloc, size);` |
| 5954 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3133 | `svm_atomic.add (M1_NM, 1) V1729.0 V1734.0 V1732.0 %null.0` | `const uint position = atomic_add(chunk_pointer_alloc, 1u);` |
| 5971 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3137 | `svm_atomic.or (M1_NM, 1) V1740.0 %null.0 V1742.0 %null.0` | `atomic_or(run_flag, CHUNK_FAIL_POINTERS);` |
| 6079 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3130 | `svm_atomic.or (M1_NM, 1) V1800.0 %null.0 V1802.0 %null.0` | `atomic_or(run_flag, CHUNK_FAIL_POOL);` |

### Raw `.asm` atomic lines (`merge_generalized`)
```
3474:(W&f0.0.any16h) send.dc1 (1|M0)   null    r8      r12     0x40            0x040482FF           {@1,$4} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $355
8557:(W&f0.0.any16h) send.dc1 (1|M0)   r7      r8      r14     0x40            0x0414A7FF           {@2,$0} // wr:2+1, rd:1; untyped a64 atomic int32 integer add // $3516
8592:(W&f0.0.any16h) send.dc1 (1|M0)   r5      r4      r8      0x40            0x0414A7FF           {@2,$8} // wr:2+1, rd:1; untyped a64 atomic int32 integer add // $3544
8619:(W&f0.0.any16h) send.dc1 (1|M0)   null    r8      r12     0x40            0x040482FF           {@1,$9} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $3560
8837:(W&f0.0.any16h) send.dc1 (1|M0)   null    r12     r8      0x40            0x040482FF           {@2,$8} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $3664
```

### `send.` instruction histogram (`/tmp/igc_mgg/OCL_asm4371dd4bfddf7e8c_1_simd16_entry_0008.asm`)
```
91 untyped surface read with x
     73 untyped surface write with x
     56 byte gathering read 32b
     49 synchronized SLM fence
     48 signal barrier
     46 byte scattering write 32b
     18 a64 byte gathering read 32b
     10 byte gathering read 16b
      5 untyped surface write with xyzw
      5 byte scattering write 16b
      4 untyped surface read with xyzw
      3 untyped a64 atomic int32 logical OR
      3 oword block read x1
      3 oword aligned block read x1
      2 untyped a64 atomic int32 integer add
      1 untyped surface write with xy
      1 untyped surface read with xy
      1 synchronized global fence flushing
      1 end of thread
      1 a64 qword gathering read
      1 a64 dword scattering write
      1 a64 dword gathering read
```

## 3. `compute_spgemm_part` Atomics Mapped with `-g`

- `.isaasm`: `/tmp/igc_csp_g/OCL_asm1388dae2a5d1554e_simd16_entry_0008.isaasm`
- `.cl`: `/tmp/igc_csp/OCL_asm692a9a7070d0a370.cl`

| `.isaasm` Line | Scope | `.cl` `LOC` | vISA Instruction | OpenCL Source |
| ---: | --- | ---: | --- | --- |
| 2913 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3419 | `svm_atomic.or (M1_NM, 1) V0092.0 %null.0 V0095.0 %null.0` | `global_run_flag |= atomic_or(run_flags, status_mask) | status_mask;` |
| 3194 | SLM (`%slm`, BTI `0xFE`) | 3507 | `dword_atomic.add (M1_NM, 1) %slm V0220.0 V0219.0 %null.0 %null.0` | `atomic_add(&common.consumedwork, b_length);` |
| 3248 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1410 | `svm_atomic.add (M1_NM, 1) V0235.0 V0240.0 V0238.0 %null.0` | `const uint base   = atomic_add(chunk_alloc, size);` |
| 3276 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3519 | `svm_atomic.or (M1_NM, 1) V0250.0 %null.0 V0252.0 %null.0` | `atomic_or(run_flags, CHUNK_FAIL_POOL);` |
| 3295 | SLM (`%slm`, BTI `0xFE`) | 3523 | `dword_atomic.add (M1_NM, 1) %slm V0259.0 V0258.0 %null.0 V0257.0` | `direct_slots[i]   = atomic_add(&common.chunk_pointer_position, 1u);` |
| 3392 | SLM (`%slm`, BTI `0xFE`) | 3507 | `dword_atomic.add (M1_NM, 1) %slm V0297.0 V0296.0 %null.0 %null.0` | `atomic_add(&common.consumedwork, b_length);` |
| 3448 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1410 | `svm_atomic.add (M1_NM, 1) V0312.0 V0316.0 V0314.0 %null.0` | `const uint base   = atomic_add(chunk_alloc, size);` |
| 3472 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3519 | `svm_atomic.or (M1_NM, 1) V0325.0 %null.0 V0327.0 %null.0` | `atomic_or(run_flags, CHUNK_FAIL_POOL);` |
| 3491 | SLM (`%slm`, BTI `0xFE`) | 3523 | `dword_atomic.add (M1_NM, 1) %slm V0334.0 V0333.0 %null.0 V0332.0` | `direct_slots[i]   = atomic_add(&common.chunk_pointer_position, 1u);` |
| 3537 | SLM (`%slm`, BTI `0xFE`) | 3544 | `dword_atomic.add (M1_NM, 1) %slm V0354.0 V0353.0 %null.0 %null.0` | `atomic_add(&common.direct_chunk_rows, local_direct_rows);` |
| 3552 | SLM (`%slm`, BTI `0xFE`) | 3547 | `dword_atomic.or (M1_NM, 1) %slm V0362.0 V0361.0 %null.0 %null.0` | `atomic_or(&common.direct_alloc_failed, 1u);` |
| 3592 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3556 | `svm_atomic.add (M1_NM, 1) V0370.0 V0375.0 V0373.0 %null.0` | `common.pointer_base           = atomic_add(chunk_pointer_alloc, num_chunks);` |
| 3625 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3559 | `svm_atomic.or (M1_NM, 1) V0396.0 %null.0 V0398.0 %null.0` | `atomic_or(run_flags, CHUNK_FAIL_POINTERS);` |
| 3649 | SLM (`%slm`, BTI `0xFE`) | 3563 | `dword_atomic.or (M1_NM, 1) %slm V0415.0 V0414.0 %null.0 %null.0` | `atomic_or(&common.direct_alloc_failed, 1u);` |
| 3783 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1252 | `svm_atomic.xchg.64 (M1, 8) V0474.0 V0481.0 V0478.0 %null.0` | `const ulong next = atom_xchg(head, encoded);` |
| 3784 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1252 | `svm_atomic.xchg.64 (M3, 8) V0474.64 V0481.64 V0478.64 %null.0` | `const ulong next = atom_xchg(head, encoded);` |
| 3824 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1263 | `svm_atomic.add (M1_NM, 1) V0495.0 V0500.0 V0498.0 %null.0` | `const uint position = atomic_add(shared_rows_alloc, 1u);` |
| 3846 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3612 | `svm_atomic.add (M1, 8) V0516.0 %null.0 V0520.0 %null.0` | `atomic_add(output_row_chunk_count + row, 1u);` |
| 3847 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3612 | `svm_atomic.add (M3, 8) V0516.64 %null.0 V0520.32 %null.0` | `atomic_add(output_row_chunk_count + row, 1u);` |
| 3855 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3616 | `svm_atomic.or (M1, 8) V0516.0 %null.0 V0523.0 %null.0` | `atomic_or(output_row_chunk_count + row, CSP_GENERALIZED_CASE);` |
| 3856 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3616 | `svm_atomic.or (M3, 8) V0516.64 %null.0 V0523.32 %null.0` | `atomic_or(output_row_chunk_count + row, CSP_GENERALIZED_CASE);` |
| 3862 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3614 | `svm_atomic.or (M1, 8) V0516.0 %null.0 V0525.0 %null.0` | `atomic_or(output_row_chunk_count + row, CSP_MAX_CHUNKS_CASE);` |
| 3863 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3614 | `svm_atomic.or (M3, 8) V0516.64 %null.0 V0525.32 %null.0` | `atomic_or(output_row_chunk_count + row, CSP_MAX_CHUNKS_CASE);` |
| 3985 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1252 | `svm_atomic.xchg.64 (M1, 8) V0578.0 V0585.0 V0582.0 %null.0` | `const ulong next = atom_xchg(head, encoded);` |
| 3986 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1252 | `svm_atomic.xchg.64 (M3, 8) V0578.64 V0585.64 V0582.64 %null.0` | `const ulong next = atom_xchg(head, encoded);` |
| 4026 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1263 | `svm_atomic.add (M1_NM, 1) V0599.0 V0603.0 V0601.0 %null.0` | `const uint position = atomic_add(shared_rows_alloc, 1u);` |
| 4048 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3612 | `svm_atomic.add (M1, 8) V0618.0 %null.0 V0622.0 %null.0` | `atomic_add(output_row_chunk_count + row, 1u);` |
| 4049 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3612 | `svm_atomic.add (M3, 8) V0618.64 %null.0 V0622.32 %null.0` | `atomic_add(output_row_chunk_count + row, 1u);` |
| 4057 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3616 | `svm_atomic.or (M1, 8) V0618.0 %null.0 V0625.0 %null.0` | `atomic_or(output_row_chunk_count + row, CSP_GENERALIZED_CASE);` |
| 4058 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3616 | `svm_atomic.or (M3, 8) V0618.64 %null.0 V0625.32 %null.0` | `atomic_or(output_row_chunk_count + row, CSP_GENERALIZED_CASE);` |
| 4064 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3614 | `svm_atomic.or (M1, 8) V0618.0 %null.0 V0627.0 %null.0` | `atomic_or(output_row_chunk_count + row, CSP_MAX_CHUNKS_CASE);` |
| 4065 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3614 | `svm_atomic.or (M3, 8) V0618.64 %null.0 V0627.32 %null.0` | `atomic_or(output_row_chunk_count + row, CSP_MAX_CHUNKS_CASE);` |
| 5457 | SLM (`%slm`, BTI `0xFE`) | 3124 | `dword_atomic.min (M1_NM, 1) %slm V1193.0 V1187.0 %null.0 %null.0` | `atomic_min(value, candidate);` |
| 5468 | SLM (`%slm`, BTI `0xFE`) | 3132 | `dword_atomic.max (M1_NM, 1) %slm V1203.0 V1197.0 %null.0 %null.0` | `atomic_max(value, candidate);` |
| 5479 | SLM (`%slm`, BTI `0xFE`) | 3124 | `dword_atomic.min (M1_NM, 1) %slm V1213.0 V1207.0 %null.0 %null.0` | `atomic_min(value, candidate);` |
| 5490 | SLM (`%slm`, BTI `0xFE`) | 3132 | `dword_atomic.max (M1_NM, 1) %slm V1223.0 V1217.0 %null.0 %null.0` | `atomic_max(value, candidate);` |
| 6688 | SLM (`%slm`, BTI `0xFE`) | 3835 | `dword_atomic.or (M1_NM, 1) %slm V1690.0 V1689.0 %null.0 %null.0` | `atomic_or(&common.split_mode, 1u);` |
| 7576 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1354 | `svm_atomic.add (M1_NM, 1) V1968.0 V1972.0 V1970.0 %null.0` | `const uint base      = atomic_add(chunk_alloc, size);` |
| 7609 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1391 | `svm_atomic.add (M1_NM, 1) V1988.0 V1992.0 V1990.0 %null.0` | `const uint position = atomic_add(chunk_pointer_alloc, 1u);` |
| 7621 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1393 | `svm_atomic.or (M1_NM, 1) V1995.0 %null.0 V1997.0 %null.0` | `atomic_or(status, CHUNK_FAIL_POINTERS);` |
| 7656 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1387 | `svm_atomic.or (M1_NM, 1) V2006.0 %null.0 V2008.0 %null.0` | `atomic_or(status, CHUNK_FAIL_POOL);` |
| 8153 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3297 | `svm_atomic.add (M1, 8) V2209.0 %null.0 V2182.0 %null.0` | `atomic_add(output_row_count + row, rcount);` |
| 8154 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3297 | `svm_atomic.add (M3, 8) V2209.64 %null.0 V2182.32 %null.0` | `atomic_add(output_row_count + row, rcount);` |
| 8311 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1252 | `svm_atomic.xchg.64 (M1, 8) V2280.0 V2287.0 V2284.0 %null.0` | `const ulong next = atom_xchg(head, encoded);` |
| 8312 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1252 | `svm_atomic.xchg.64 (M3, 8) V2280.64 V2287.64 V2284.64 %null.0` | `const ulong next = atom_xchg(head, encoded);` |
| 8345 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1256 | `svm_atomic.cmpxchg.64 (M1, 8) V2280.0 V2304.0 V2301.0 V2298.0` | `cas_succeeded = atom_cmpxchg(head, encoded, encoded | 1ul) == encoded ? 1 : 0;` |
| 8346 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1256 | `svm_atomic.cmpxchg.64 (M3, 8) V2280.64 V2304.64 V2301.64 V2298.64` | `cas_succeeded = atom_cmpxchg(head, encoded, encoded | 1ul) == encoded ? 1 : 0;` |
| 8415 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 1263 | `svm_atomic.add (M1_NM, 1) V2327.0 V2331.0 V2329.0 %null.0` | `const uint position = atomic_add(shared_rows_alloc, 1u);` |
| 8435 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3348 | `svm_atomic.add (M1, 8) V2344.0 %null.0 V2348.0 %null.0` | `atomic_add(output_row_chunk_count + row, 1u);` |
| 8436 | GLOBAL (`svm_atomic`, BTI `0xFF`) | 3348 | `svm_atomic.add (M3, 8) V2344.64 %null.0 V2348.32 %null.0` | `atomic_add(output_row_chunk_count + row, 1u);` |

### Raw `.asm` atomic lines (`compute_spgemm_part`)
```
4009:(W&f0.0.any16h) send.dc1 (1|M0)   null    r16     r14     0x40            0x040482FF           {@2,$2} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $40
4455:(W&f0.0.any16h) send.dc1 (1|M0)   null    r24     r7      0x40            0x020097FE           {@1,$11} // wr:1+1, rd:0; untyped atomic int32 integer add // $306
4543:(W&f0.0.any16h) send.dc1 (1|M0)   r7      r24     r16     0x40            0x0414A7FF           {@2,$7} // wr:2+1, rd:1; untyped a64 atomic int32 integer add // $357
4593:(W&f0.0.any16h) send.dc1 (1|M0)   null    r20     r16     0x40            0x040482FF           {@2,$9} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $383
4620:(W&f0.0.any16h) send.dc1 (1|M0)   r7      r9      r7      0x40            0x0210B7FE           {@2,$10} // wr:1+1, rd:1; untyped atomic int32 integer add // $401
4769:(W&f0.0.any16h) send.dc1 (1|M0)   null    r9      r7      0x40            0x020097FE           {@1,$13} // wr:1+1, rd:0; untyped atomic int32 integer add // $491
4855:(W&f0.0.any16h) send.dc1 (1|M0)   r7      r24     r16     0x40            0x0414A7FF           {@2,$9} // wr:2+1, rd:1; untyped a64 atomic int32 integer add // $544
4894:(W&f0.0.any16h) send.dc1 (1|M0)   null    r20     r16     0x40            0x040482FF           {@2,$10} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $567
4921:(W&f0.0.any16h) send.dc1 (1|M0)   r7      r9      r7      0x40            0x0210B7FE           {@2,$11} // wr:1+1, rd:1; untyped atomic int32 integer add // $585
4997:(W&f0.0.any16h) send.dc1 (1|M0)   null    r9      r7      0x40            0x020097FE           {@1,$5} // wr:1+1, rd:0; untyped atomic int32 integer add // $627
5020:(W&f0.0.any16h) send.dc1 (1|M0)   null    r9      r7      0x40            0x020092FE           {@2,$8} // wr:1+1, rd:0; untyped atomic int32 logical OR // $640
5112:(W&f1.0.any16h) send.dc1 (1|M0)   r7      r18     r14     0x40            0x0414A7FF           {@3,$13} // wr:2+1, rd:1; untyped a64 atomic int32 integer add // $676
5164:(W&f0.0.any16h) send.dc1 (1|M0)   null    r18     r16     0x40            0x040482FF           {@1,$9} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $708
5202:(W&f0.0.any16h) send.dc1 (1|M0)   null    r9      r7      0x40            0x020092FE           {@2,$12} // wr:1+1, rd:0; untyped atomic int32 logical OR // $730
5395:        send.dc1 (8|M0)          r13      r22     r18     0x80            0x0424B4FF           {@1,$3} // wr:2+2, rd:2; untyped a64 atomic int64 store // $860
5396:        send.dc1 (8|M8)          r15      r24     r20     0x80            0x0424B4FF           {@2,$7} // wr:2+2, rd:2; untyped a64 atomic int64 store // $861
5451:(W&f0.0.any16h) send.dc1 (1|M0)   r7      r18     r14     0x40            0x0414A7FF           {@2,$0} // wr:2+1, rd:1; untyped a64 atomic int32 integer add // $900
5483:        send.dc1 (8|M0)          null     r13     r18     0x40            0x040487FF           {@1,$13} // wr:2+1, rd:0; untyped a64 atomic int32 integer add // $921
5484:        send.dc1 (8|M8)          null     r15     r19     0x40            0x040487FF           {@2,$10} // wr:2+1, rd:0; untyped a64 atomic int32 integer add // $922
5495:        send.dc1 (8|M0)          null     r13     r18     0x40            0x040482FF           {@1,$9} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $929
5496:        send.dc1 (8|M8)          null     r15     r19     0x40            0x040482FF           {$11} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $930
5506:        send.dc1 (8|M0)          null     r13     r18     0x40            0x040482FF           {@1,$5} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $935
5507:        send.dc1 (8|M8)          null     r15     r19     0x40            0x040482FF           {$8} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $936
5673:        send.dc1 (8|M0)          r13      r22     r18     0x80            0x0424B4FF           {@1,$9} // wr:2+2, rd:2; untyped a64 atomic int64 store // $1055
5674:        send.dc1 (8|M8)          r15      r24     r20     0x80            0x0424B4FF           {@2,$11} // wr:2+2, rd:2; untyped a64 atomic int64 store // $1056
5729:(W&f0.0.any16h) send.dc1 (1|M0)   r7      r18     r14     0x40            0x0414A7FF           {@2,$8} // wr:2+1, rd:1; untyped a64 atomic int32 integer add // $1095
5761:        send.dc1 (8|M0)          null     r13     r18     0x40            0x040487FF           {@1,$13} // wr:2+1, rd:0; untyped a64 atomic int32 integer add // $1116
5762:        send.dc1 (8|M8)          null     r15     r19     0x40            0x040487FF           {@2,$12} // wr:2+1, rd:0; untyped a64 atomic int32 integer add // $1117
5773:        send.dc1 (8|M0)          null     r13     r18     0x40            0x040482FF           {@1,$1} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $1124
5774:        send.dc1 (8|M8)          null     r15     r19     0x40            0x040482FF           {$14} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $1125
5784:        send.dc1 (8|M0)          null     r13     r18     0x40            0x040482FF           {@1,$2} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $1130
5785:        send.dc1 (8|M8)          null     r15     r19     0x40            0x040482FF           {$4} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $1131
7978:(W&f0.0.any16h) send.dc1 (1|M0)   null    r12     r7      0x40            0x02009DFE           {@7,$0} // wr:1+1, rd:0; untyped atomic int32 unsigned-integer min // $2447
7988:(W&f0.0.any16h) send.dc1 (1|M0)   null    r12     r7      0x40            0x02009CFE           {@2,$9} // wr:1+1, rd:0; untyped atomic int32 unsigned-integer max // $2458
7998:(W&f0.0.any16h) send.dc1 (1|M0)   null    r12     r7      0x40            0x02009DFE           {@2,$1} // wr:1+1, rd:0; untyped atomic int32 unsigned-integer min // $2469
8008:(W&f0.0.any16h) send.dc1 (1|M0)   null    r12     r7      0x40            0x02009CFE           {@2,$14} // wr:1+1, rd:0; untyped atomic int32 unsigned-integer max // $2480
9866:(W&f0.0.any16h) send.dc1 (1|M0)   null    r12     r7      0x40            0x020092FE           {@2,$6} // wr:1+1, rd:0; untyped atomic int32 logical OR // $3617
11337:(W&f0.0.any16h) send.dc1 (1|M0)   r15     r16     r18     0x40            0x0414A7FF           {@2,$10} // wr:2+1, rd:1; untyped a64 atomic int32 integer add // $4414
11376:(W&f0.0.any16h) send.dc1 (1|M0)   r13     r14     r18     0x40            0x0414A7FF           {@2,$7} // wr:2+1, rd:1; untyped a64 atomic int32 integer add // $4446
11399:(W&f0.0.any16h) send.dc1 (1|M0)   null    r16     r18     0x40            0x040482FF           {@1,$5} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $4457
11473:(W&f0.0.any16h) send.dc1 (1|M0)   null    r14     r16     0x40            0x040482FF           {@1,$3} // wr:2+1, rd:0; untyped a64 atomic int32 logical OR // $4488
12358:        send.dc1 (8|M0)          null     r13     r22     0x40            0x040487FF           {@2,$1} // wr:2+1, rd:0; untyped a64 atomic int32 integer add // $4944
12359:        send.dc1 (8|M8)          null     r15     r23     0x40            0x040487FF           {@1,$11} // wr:2+1, rd:0; untyped a64 atomic int32 integer add // $4945
12720:        send.dc1 (8|M0)          r17      r13     r21     0x80            0x0424B4FF           {@1,$5} // wr:2+2, rd:2; untyped a64 atomic int64 store // $5089
12721:        send.dc1 (8|M8)          r19      r15     r23     0x80            0x0424B4FF           {@2,$2} // wr:2+2, rd:2; untyped a64 atomic int64 store // $5090
12772:        send.dc1 (8|M0)          r22      r13     r18     0x100            0x0424BEFF           {@2,$4} // wr:2+4, rd:2; untyped a64 atomic int64 integer compare and swap // $5121
12783:        send.dc1 (8|M8)          r24      r15     r18     0x100            0x0424BEFF           {@2,$15} // wr:2+4, rd:2; untyped a64 atomic int64 integer compare and swap // $5122
12904:(W&f0.0.any16h) send.dc1 (1|M0)   r12     r12     r16     0x40            0x0414A7FF           {@2,$14} // wr:2+1, rd:1; untyped a64 atomic int32 integer add // $5186
12932:        send.dc1 (8|M0)          null     r13     r18     0x40            0x040487FF           {@1,$7} // wr:2+1, rd:0; untyped a64 atomic int32 integer add // $5205
12933:        send.dc1 (8|M8)          null     r15     r19     0x40            0x040487FF           {@2,$10} // wr:2+1, rd:0; untyped a64 atomic int32 integer add // $5206
```

### `send.` instruction histogram (`/tmp/igc_csp/OCL_asm692a9a7070d0a370_simd16_entry_0008.asm`)
```
120 untyped surface write with x
    103 byte gathering read 32b
     98 untyped surface read with x
     54 byte scattering write 32b
     53 synchronized SLM fence
     52 signal barrier
     16 untyped a64 atomic int32 integer add
     14 untyped a64 atomic int32 logical OR
      9 untyped surface write with xy
      8 untyped surface read with xy
      6 untyped surface write with xyzw
      6 untyped a64 atomic int64 store
      6 byte gathering read 16b
      5 untyped atomic int32 integer add
      4 synchronized global fence flushing
      3 untyped atomic int32 logical OR
      3 oword block read x1
      3 byte scattering write 16b
      2 untyped surface read with xyzw
      2 untyped surface read with xyz
      2 untyped atomic int32 unsigned-integer min
      2 untyped atomic int32 unsigned-integer max
      2 untyped a64 atomic int64 integer compare and swap
      2 a64 dword scattering write
      1 end of thread
      1 a64 dword gathering read
      1 5964:(W&f0.0.any16h) send.dc0 (16|M0)   r13    r62     null    0x0            0x024C2000           {@7,$5} // wr:1h+0, rd:4; hword scratch block read x4 //  scratch space fill:  from offset[0x32]; ; $1311
      1 5789:        send.dc0 (16|M0)         null     r62     r2      0x80            0x020F1002           {@3,$9} // wr:1h+2, rd:0; hword scratch block write x2 //  scratch space spill:  from offset[2x32]; ; $1204
      1 5785:        send.dc0 (16|M0)         null     r62     r2      0x80            0x020F1000           {@1,$0} // wr:1h+2, rd:0; hword scratch block write x2 //  scratch space spill:  from offset[0x32]; ; $1203
```
