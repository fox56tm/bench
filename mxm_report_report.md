# OpenCL `mxm` Profiling Report (`spla`)

## Overview

| Run | Wall-Clock / iter (ms) | GPU Kernels (ms) | % Wall | Transfers (ms) | % Wall | Top Kernel |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| amazon-2008/lor_land | 370.741 | 2599.525 | 70.1% | 2.923 | 0.1% | `spla_mxm_compute_spgemm_part_kernel` (91.1%) |
| amazon-2008/min_plus | 376.348 | 2649.550 | 70.4% | 2.857 | 0.1% | `spla_mxm_compute_spgemm_part_kernel` (91.3%) |
| amazon-2008/pair_min | 466.988 | 3015.756 | 64.6% | 3.024 | 0.1% | `spla_mxm_compute_spgemm_part_kernel` (86.4%) |
| amazon-2008/pair_plus | 458.837 | 2940.601 | 64.1% | 3.054 | 0.1% | `spla_mxm_compute_spgemm_part_kernel` (86.2%) |
| amazon-2008/plus_times | 376.216 | 2652.967 | 70.5% | 2.816 | 0.1% | `spla_mxm_compute_spgemm_part_kernel` (91.1%) |
| amazon0302/lor_land | 59.498 | 353.738 | 59.5% | 1.862 | 0.3% | `spla_mxm_compute_spgemm_part_kernel` (90.6%) |
| amazon0302/min_plus | 59.379 | 352.868 | 59.4% | 1.918 | 0.3% | `spla_mxm_compute_spgemm_part_kernel` (90.5%) |
| amazon0302/pair_min | 75.946 | 412.851 | 54.4% | 1.746 | 0.2% | `spla_mxm_compute_spgemm_part_kernel` (87.6%) |
| amazon0302/pair_plus | 74.600 | 398.624 | 53.4% | 1.738 | 0.2% | `spla_mxm_compute_spgemm_part_kernel` (87.3%) |
| amazon0302/plus_times | 59.436 | 351.963 | 59.2% | 1.888 | 0.3% | `spla_mxm_compute_spgemm_part_kernel` (90.6%) |
| belgium_osm/lor_land | 44.711 | 233.176 | 52.2% | 4.650 | 1.0% | `spla_mxm_compute_spgemm_part_kernel` (89.5%) |
| belgium_osm/min_plus | 44.676 | 232.845 | 52.1% | 4.780 | 1.1% | `spla_mxm_compute_spgemm_part_kernel` (89.5%) |
| belgium_osm/pair_min | 56.326 | 259.224 | 46.0% | 5.033 | 0.9% | `spla_mxm_compute_spgemm_part_kernel` (90.0%) |
| belgium_osm/pair_plus | 55.457 | 251.273 | 45.3% | 4.718 | 0.9% | `spla_mxm_compute_spgemm_part_kernel` (89.7%) |
| belgium_osm/plus_times | 44.306 | 230.541 | 52.0% | 4.578 | 1.0% | `spla_mxm_compute_spgemm_part_kernel` (89.4%) |
| cit-Patents/lor_land | 885.826 | 6320.606 | 71.4% | 13.805 | 0.2% | `spla_mxm_compute_spgemm_part_kernel` (88.4%) |
| cit-Patents/min_plus | 883.894 | 6315.684 | 71.5% | 13.946 | 0.2% | `spla_mxm_compute_spgemm_part_kernel` (88.4%) |
| cit-Patents/pair_min | 1117.008 | 7431.786 | 66.5% | 13.781 | 0.1% | `spla_mxm_compute_spgemm_part_kernel` (82.8%) |
| cit-Patents/pair_plus | 1103.920 | 7279.482 | 65.9% | 14.162 | 0.1% | `spla_mxm_compute_spgemm_part_kernel` (82.6%) |
| cit-Patents/plus_times | 886.072 | 6317.940 | 71.3% | 13.929 | 0.2% | `spla_mxm_compute_spgemm_part_kernel` (88.4%) |
| coAuthorsCiteseer/lor_land | 54.312 | 318.924 | 58.7% | 1.666 | 0.3% | `spla_mxm_compute_spgemm_part_kernel` (91.1%) |
| coAuthorsCiteseer/min_plus | 53.979 | 317.976 | 58.9% | 1.638 | 0.3% | `spla_mxm_compute_spgemm_part_kernel` (91.1%) |
| coAuthorsCiteseer/pair_min | 68.582 | 364.149 | 53.1% | 1.573 | 0.2% | `spla_mxm_compute_spgemm_part_kernel` (87.7%) |
| coAuthorsCiteseer/pair_plus | 67.571 | 355.064 | 52.5% | 1.612 | 0.2% | `spla_mxm_compute_spgemm_part_kernel` (87.6%) |
| coAuthorsCiteseer/plus_times | 54.175 | 318.881 | 58.9% | 1.658 | 0.3% | `spla_mxm_compute_spgemm_part_kernel` (91.1%) |
| coPapersDBLP/lor_land | 5233.287 | 43134.122 | 82.4% | 1.979 | 0.0% | `spla_mxm_compute_spgemm_part_kernel` (68.2%) |
| coPapersDBLP/min_plus | 5206.041 | 42921.153 | 82.4% | 1.908 | 0.0% | `spla_mxm_compute_spgemm_part_kernel` (68.4%) |
| coPapersDBLP/pair_min | 6185.921 | 51631.775 | 83.5% | 2.040 | 0.0% | `spla_mxm_compute_spgemm_part_kernel` (63.0%) |
| coPapersDBLP/pair_plus | 6041.943 | 50257.950 | 83.2% | 2.011 | 0.0% | `spla_mxm_compute_spgemm_part_kernel` (62.8%) |
| coPapersDBLP/plus_times | 5216.686 | 43010.853 | 82.4% | 2.006 | 0.0% | `spla_mxm_compute_spgemm_part_kernel` (68.5%) |
| roadNet-CA/lor_land | 63.679 | 387.998 | 60.9% | 7.166 | 1.1% | `spla_mxm_compute_spgemm_part_kernel` (90.0%) |
| roadNet-CA/min_plus | 63.618 | 387.091 | 60.8% | 7.440 | 1.2% | `spla_mxm_compute_spgemm_part_kernel` (89.9%) |
| roadNet-CA/pair_min | 78.462 | 431.905 | 55.0% | 7.284 | 0.9% | `spla_mxm_compute_spgemm_part_kernel` (90.0%) |
| roadNet-CA/pair_plus | 76.816 | 417.771 | 54.4% | 6.960 | 0.9% | `spla_mxm_compute_spgemm_part_kernel` (89.7%) |
| roadNet-CA/plus_times | 63.483 | 384.789 | 60.6% | 7.223 | 1.1% | `spla_mxm_compute_spgemm_part_kernel` (89.9%) |

## amazon-2008/lor_land

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 390 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 3707.415 ms / **370.741 ms**
- **Total GPU kernels time:** 2599.525 ms (**70.12%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 2.923 ms (**0.08%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 5900.398 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 2367.164 | 91.06% | 236716.36 | 236284.27 | 238313.29 | 236064.27 | 238528.75 | 860.87 | 506.68 | 2579200 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 115.027 | 4.42% | 11502.72 | 11286.09 | 12499.56 | 11240.47 | 13403.12 | 669.54 | 129.03 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 4 | 42.579 | 1.64% | 10644.66 | 10640.81 | 10662.05 | 10631.56 | 10665.47 | 14.62 | 59.55 | 263424 | 256 |
| `spla_mxm_merge_simple_kernel` | 4 | 42.432 | 1.63% | 10608.07 | 10600.89 | 10629.11 | 10596.67 | 10633.85 | 17.34 | 56.57 | 263168 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 10.656 | 0.41% | 10656.15 | 10656.15 | 10656.15 | 10656.15 | 10656.15 | 0.00 | 57.97 | 263680 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 10.596 | 0.41% | 10595.99 | 10595.99 | 10595.99 | 10595.99 | 10595.99 | 0.00 | 58.21 | 262656 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 3.805 | 0.15% | 380.53 | 380.26 | 383.80 | 377.34 | 385.62 | 2.20 | 10735.75 | 367872 | 256 |
| `determine_block_starts` | 10 | 2.656 | 0.10% | 265.65 | 265.49 | 268.18 | 262.97 | 268.23 | 1.71 | 98.00 | 735360 | 64 |
| `prefix_sum_propagate` | 10 | 1.072 | 0.04% | 107.23 | 106.90 | 109.71 | 105.00 | 110.42 | 1.66 | 11082.00 | 735232 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.606 | 0.02% | 60.59 | 60.39 | 62.71 | 58.80 | 63.44 | 1.29 | 116.02 | 640 | 128 |
| `assign_combine_blocks_propagate` | 10 | 0.528 | 0.02% | 52.81 | 52.81 | 55.76 | 49.27 | 56.25 | 1.96 | 135.27 | 1280 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.524 | 0.02% | 52.42 | 51.90 | 56.83 | 47.45 | 59.27 | 3.01 | 101.78 | 1280 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.460 | 0.02% | 46.04 | 45.94 | 47.63 | 44.90 | 48.54 | 1.02 | 90.12 | 128 | 128 |
| `assign_combine_blocks_prescan` | 10 | 0.402 | 0.02% | 40.16 | 39.90 | 42.01 | 37.97 | 42.03 | 1.21 | 55.68 | 640 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.361 | 0.01% | 18.03 | 18.02 | 19.93 | 16.04 | 21.56 | 1.73 | 151.25 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.292 | 0.01% | 29.17 | 28.98 | 30.53 | 27.86 | 31.35 | 0.88 | 169.46 | 768 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.158 | 0.01% | 15.82 | 15.81 | 16.44 | 14.89 | 16.51 | 0.49 | 175.97 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.091 | 0.00% | 9.11 | 9.11 | 9.80 | 8.38 | 10.10 | 0.49 | 11117.68 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.079 | 0.00% | 7.87 | 7.81 | 8.53 | 7.39 | 8.91 | 0.41 | 11106.45 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.036 | 0.00% | 3.62 | 3.57 | 4.27 | 3.33 | 4.69 | 0.40 | 11097.11 | 1024 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.015 | 0.37 | 0.05 |
| D2D | 60 | 84.1516 | 2.909 | 48.48 | 30.34 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (91.1%), `spla_mxm_chunks_to_csr_kernel` (4.4%), `spla_mxm_merge_simple_kernel` (1.6%) account for **97.1%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=367872, LWS=256) avg delay 10735.7 us vs exec 380.5 us.
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=735360, LWS=64) avg delay 98.0 us vs exec 265.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=735232, LWS=256) avg delay 11082.0 us vs exec 107.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=640, LWS=128) avg delay 116.0 us vs exec 60.6 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1280, LWS=256) avg delay 135.3 us vs exec 52.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1280, LWS=256) avg delay 101.8 us vs exec 52.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 90.1 us vs exec 46.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=640, LWS=128) avg delay 55.7 us vs exec 40.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 151.2 us vs exec 18.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=768, LWS=256) avg delay 169.5 us vs exec 29.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=768, LWS=256) avg delay 176.0 us vs exec 15.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=768, LWS=256) avg delay 11117.7 us vs exec 9.1 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 11106.5 us vs exec 7.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1024, LWS=256) avg delay 11097.1 us vs exec 3.6 us.

## amazon-2008/min_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 390 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 3763.483 ms / **376.348 ms**
- **Total GPU kernels time:** 2649.550 ms (**70.40%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 2.857 ms (**0.08%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 6011.555 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 2420.290 | 91.35% | 242028.99 | 237112.89 | 259479.37 | 235612.86 | 263625.21 | 9498.55 | 604.21 | 2579200 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 112.927 | 4.26% | 11292.71 | 11254.06 | 11499.78 | 11219.79 | 11647.08 | 127.45 | 135.22 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 5 | 52.621 | 1.99% | 10524.16 | 10528.91 | 10531.96 | 10506.82 | 10532.66 | 10.26 | 59.70 | 263424 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 21.060 | 0.79% | 10529.92 | 10529.92 | 10533.51 | 10525.94 | 10533.91 | 5.63 | 57.67 | 263680 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 10.610 | 0.40% | 10610.42 | 10610.42 | 10610.42 | 10610.42 | 10610.42 | 0.00 | 57.30 | 262912 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 10.528 | 0.40% | 10527.86 | 10527.86 | 10527.86 | 10527.86 | 10527.86 | 0.00 | 58.11 | 263936 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 10.506 | 0.40% | 10506.30 | 10506.30 | 10506.30 | 10506.30 | 10506.30 | 0.00 | 60.09 | 263168 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 3.818 | 0.14% | 381.79 | 379.17 | 391.36 | 378.18 | 395.16 | 5.34 | 10627.90 | 367872 | 256 |
| `determine_block_starts` | 10 | 2.631 | 0.10% | 263.10 | 262.29 | 268.62 | 259.95 | 272.13 | 3.43 | 195.23 | 735360 | 64 |
| `prefix_sum_propagate` | 10 | 1.057 | 0.04% | 105.73 | 105.81 | 109.12 | 102.29 | 109.84 | 2.47 | 10963.02 | 735232 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.595 | 0.02% | 59.48 | 59.09 | 63.18 | 57.08 | 64.84 | 2.28 | 113.89 | 640 | 128 |
| `assign_combine_blocks_propagate` | 10 | 0.528 | 0.02% | 52.81 | 52.58 | 56.26 | 49.17 | 56.35 | 2.16 | 243.68 | 1280 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.524 | 0.02% | 52.40 | 51.93 | 56.38 | 48.96 | 57.13 | 2.64 | 215.06 | 1280 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.454 | 0.02% | 45.37 | 45.18 | 47.48 | 43.23 | 48.49 | 1.36 | 89.21 | 128 | 128 |
| `assign_combine_blocks_prescan` | 10 | 0.399 | 0.02% | 39.94 | 38.72 | 46.00 | 36.98 | 49.63 | 3.62 | 58.81 | 640 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.355 | 0.01% | 17.74 | 17.47 | 20.06 | 14.79 | 20.31 | 1.74 | 205.41 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.285 | 0.01% | 28.54 | 28.62 | 29.71 | 26.77 | 30.16 | 0.91 | 164.54 | 768 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.158 | 0.01% | 15.81 | 15.75 | 16.41 | 15.10 | 16.46 | 0.46 | 176.99 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.091 | 0.00% | 9.10 | 8.96 | 10.17 | 8.38 | 10.52 | 0.68 | 10999.11 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.077 | 0.00% | 7.74 | 7.68 | 8.11 | 7.55 | 8.18 | 0.20 | 10987.67 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.035 | 0.00% | 3.53 | 3.51 | 3.67 | 3.23 | 3.70 | 0.13 | 10977.97 | 1024 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.013 | 0.34 | 0.06 |
| D2D | 60 | 84.1516 | 2.844 | 47.40 | 31.03 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (91.3%), `spla_mxm_chunks_to_csr_kernel` (4.3%), `spla_mxm_merge_simple_kernel` (2.0%) account for **97.6%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=367872, LWS=256) avg delay 10627.9 us vs exec 381.8 us.
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=735360, LWS=64) avg delay 195.2 us vs exec 263.1 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=735232, LWS=256) avg delay 10963.0 us vs exec 105.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=640, LWS=128) avg delay 113.9 us vs exec 59.5 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1280, LWS=256) avg delay 243.7 us vs exec 52.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1280, LWS=256) avg delay 215.1 us vs exec 52.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 89.2 us vs exec 45.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=640, LWS=128) avg delay 58.8 us vs exec 39.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 205.4 us vs exec 17.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=768, LWS=256) avg delay 164.5 us vs exec 28.5 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=768, LWS=256) avg delay 177.0 us vs exec 15.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=768, LWS=256) avg delay 10999.1 us vs exec 9.1 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 10987.7 us vs exec 7.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1024, LWS=256) avg delay 10978.0 us vs exec 3.5 us.

## amazon-2008/pair_min

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 390 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 4669.879 ms / **466.988 ms**
- **Total GPU kernels time:** 3015.756 ms (**64.58%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 3.024 ms (**0.06%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 7970.922 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 2605.917 | 86.41% | 260591.72 | 260387.21 | 261692.73 | 260098.07 | 261770.99 | 592.46 | 519.85 | 2579200 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 133.315 | 4.42% | 13331.45 | 13332.63 | 13388.27 | 13251.46 | 13393.12 | 46.38 | 126.91 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 3 | 79.594 | 2.64% | 26531.44 | 26543.49 | 26572.83 | 26474.74 | 26576.09 | 51.74 | 57.86 | 263424 | 256 |
| `spla_mxm_merge_simple_kernel` | 3 | 79.567 | 2.64% | 26522.33 | 26539.38 | 26540.17 | 26487.34 | 26540.26 | 30.30 | 59.84 | 263168 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 53.211 | 1.76% | 26605.34 | 26605.34 | 26607.85 | 26602.55 | 26608.12 | 3.94 | 57.00 | 263936 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 26.629 | 0.88% | 26628.96 | 26628.96 | 26628.96 | 26628.96 | 26628.96 | 0.00 | 63.56 | 263680 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 26.514 | 0.88% | 26513.91 | 26513.91 | 26513.91 | 26513.91 | 26513.91 | 0.00 | 56.68 | 262912 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 3.801 | 0.13% | 380.08 | 380.03 | 382.46 | 377.66 | 382.81 | 1.75 | 26667.61 | 367872 | 256 |
| `determine_block_starts` | 10 | 2.622 | 0.09% | 262.18 | 262.11 | 264.17 | 258.49 | 264.63 | 1.64 | 100.59 | 735360 | 64 |
| `prefix_sum_propagate` | 10 | 1.076 | 0.04% | 107.61 | 107.45 | 109.94 | 105.36 | 110.36 | 1.75 | 27006.90 | 735232 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.601 | 0.02% | 60.15 | 60.23 | 61.50 | 59.06 | 61.67 | 0.86 | 115.44 | 640 | 128 |
| `assign_combine_blocks_propagate` | 10 | 0.531 | 0.02% | 53.08 | 53.18 | 55.36 | 50.62 | 55.99 | 1.54 | 129.98 | 1280 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.519 | 0.02% | 51.85 | 52.40 | 54.29 | 48.02 | 54.43 | 2.22 | 95.79 | 1280 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.454 | 0.02% | 45.35 | 45.29 | 46.35 | 44.38 | 46.51 | 0.66 | 90.55 | 128 | 128 |
| `assign_combine_blocks_prescan` | 10 | 0.392 | 0.01% | 39.18 | 39.17 | 40.73 | 36.93 | 41.20 | 1.15 | 57.26 | 640 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.362 | 0.01% | 18.11 | 17.94 | 20.85 | 15.78 | 21.09 | 1.94 | 149.16 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.287 | 0.01% | 28.67 | 28.70 | 29.57 | 27.86 | 29.95 | 0.60 | 167.38 | 768 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.160 | 0.01% | 16.00 | 16.09 | 16.38 | 15.42 | 16.41 | 0.34 | 171.40 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.091 | 0.00% | 9.14 | 9.37 | 9.80 | 8.02 | 9.89 | 0.66 | 27041.71 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.077 | 0.00% | 7.69 | 7.66 | 7.94 | 7.50 | 7.97 | 0.16 | 27031.56 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.038 | 0.00% | 3.76 | 3.78 | 4.04 | 3.49 | 4.06 | 0.20 | 27021.64 | 1024 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.015 | 0.37 | 0.05 |
| D2D | 60 | 84.1516 | 3.009 | 50.16 | 29.32 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (86.4%), `spla_mxm_chunks_to_csr_kernel` (4.4%), `spla_mxm_merge_simple_kernel` (2.6%) account for **93.5%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=367872, LWS=256) avg delay 26667.6 us vs exec 380.1 us.
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=735360, LWS=64) avg delay 100.6 us vs exec 262.2 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=735232, LWS=256) avg delay 27006.9 us vs exec 107.6 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=640, LWS=128) avg delay 115.4 us vs exec 60.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1280, LWS=256) avg delay 130.0 us vs exec 53.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1280, LWS=256) avg delay 95.8 us vs exec 51.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 90.6 us vs exec 45.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=640, LWS=128) avg delay 57.3 us vs exec 39.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 149.2 us vs exec 18.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=768, LWS=256) avg delay 167.4 us vs exec 28.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=768, LWS=256) avg delay 171.4 us vs exec 16.0 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=768, LWS=256) avg delay 27041.7 us vs exec 9.1 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 27031.6 us vs exec 7.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1024, LWS=256) avg delay 27021.6 us vs exec 3.8 us.

## amazon-2008/pair_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 390 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 4588.373 ms / **458.837 ms**
- **Total GPU kernels time:** 2940.601 ms (**64.09%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 3.054 ms (**0.07%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 7799.452 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 2534.234 | 86.18% | 253423.42 | 253191.09 | 254382.01 | 253017.39 | 254949.48 | 580.39 | 522.16 | 2579200 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 132.799 | 4.52% | 13279.89 | 13276.77 | 13359.80 | 13195.57 | 13365.73 | 68.88 | 130.33 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 5 | 130.506 | 4.44% | 26101.22 | 26110.00 | 26122.62 | 26067.55 | 26124.48 | 22.91 | 60.06 | 263680 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 52.184 | 1.77% | 26091.93 | 26091.93 | 26117.05 | 26064.01 | 26119.84 | 39.48 | 57.72 | 263424 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 27.751 | 0.94% | 27751.25 | 27751.25 | 27751.25 | 27751.25 | 27751.25 | 0.00 | 56.51 | 262400 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 26.156 | 0.89% | 26156.04 | 26156.04 | 26156.04 | 26156.04 | 26156.04 | 0.00 | 58.94 | 263936 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 25.982 | 0.88% | 25982.03 | 25982.03 | 25982.03 | 25982.03 | 25982.03 | 0.00 | 58.40 | 263168 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 3.805 | 0.13% | 380.48 | 380.55 | 382.93 | 377.39 | 383.28 | 1.68 | 26382.49 | 367872 | 256 |
| `determine_block_starts` | 10 | 2.614 | 0.09% | 261.41 | 261.02 | 263.29 | 259.22 | 263.33 | 1.45 | 102.75 | 735360 | 64 |
| `prefix_sum_propagate` | 10 | 1.080 | 0.04% | 108.02 | 108.44 | 110.72 | 102.34 | 111.09 | 2.43 | 26728.06 | 735232 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.598 | 0.02% | 59.85 | 59.77 | 61.22 | 58.33 | 61.41 | 1.15 | 116.15 | 640 | 128 |
| `assign_combine_blocks_propagate` | 10 | 0.520 | 0.02% | 52.05 | 52.45 | 54.21 | 49.38 | 54.79 | 1.71 | 128.48 | 1280 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.513 | 0.02% | 51.33 | 51.38 | 54.01 | 46.98 | 54.22 | 2.15 | 97.31 | 1280 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.454 | 0.02% | 45.44 | 45.26 | 46.40 | 44.69 | 46.77 | 0.62 | 88.86 | 128 | 128 |
| `assign_combine_blocks_prescan` | 10 | 0.391 | 0.01% | 39.05 | 39.19 | 39.94 | 38.02 | 40.16 | 0.71 | 57.41 | 640 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.361 | 0.01% | 18.03 | 17.94 | 20.49 | 15.94 | 20.89 | 1.80 | 151.52 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.288 | 0.01% | 28.79 | 28.80 | 29.53 | 28.07 | 29.53 | 0.53 | 166.77 | 768 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.160 | 0.01% | 16.01 | 15.91 | 16.46 | 15.57 | 16.51 | 0.35 | 170.00 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.091 | 0.00% | 9.11 | 8.98 | 9.81 | 8.54 | 10.00 | 0.46 | 26765.14 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.078 | 0.00% | 7.78 | 7.71 | 8.27 | 7.45 | 8.64 | 0.33 | 26753.49 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.035 | 0.00% | 3.54 | 3.49 | 3.92 | 3.23 | 4.01 | 0.23 | 26742.84 | 1024 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.016 | 0.40 | 0.05 |
| D2D | 60 | 84.1516 | 3.038 | 50.64 | 29.04 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (86.2%), `spla_mxm_chunks_to_csr_kernel` (4.5%), `spla_mxm_merge_simple_kernel` (4.4%) account for **95.1%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=367872, LWS=256) avg delay 26382.5 us vs exec 380.5 us.
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=735360, LWS=64) avg delay 102.7 us vs exec 261.4 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=735232, LWS=256) avg delay 26728.1 us vs exec 108.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=640, LWS=128) avg delay 116.2 us vs exec 59.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1280, LWS=256) avg delay 128.5 us vs exec 52.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1280, LWS=256) avg delay 97.3 us vs exec 51.3 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 88.9 us vs exec 45.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=640, LWS=128) avg delay 57.4 us vs exec 39.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 151.5 us vs exec 18.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=768, LWS=256) avg delay 166.8 us vs exec 28.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=768, LWS=256) avg delay 170.0 us vs exec 16.0 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=768, LWS=256) avg delay 26765.1 us vs exec 9.1 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 26753.5 us vs exec 7.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1024, LWS=256) avg delay 26742.8 us vs exec 3.5 us.

## amazon-2008/plus_times

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 390 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 3762.163 ms / **376.216 ms**
- **Total GPU kernels time:** 2652.967 ms (**70.52%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 2.816 ms (**0.07%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 6008.718 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 2415.696 | 91.06% | 241569.58 | 242035.75 | 242942.82 | 240065.68 | 243373.64 | 1139.80 | 518.19 | 2579200 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 118.768 | 4.48% | 11876.84 | 11294.69 | 13838.56 | 10941.04 | 13853.49 | 1079.98 | 136.73 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 3 | 31.537 | 1.19% | 10512.50 | 10512.08 | 10525.63 | 10498.28 | 10527.14 | 14.43 | 57.36 | 262912 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 23.247 | 0.88% | 11623.59 | 11623.59 | 12605.34 | 10532.76 | 12714.43 | 1542.67 | 57.15 | 263936 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 21.107 | 0.80% | 10553.67 | 10553.67 | 10559.27 | 10547.45 | 10559.90 | 8.80 | 56.98 | 263424 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 21.081 | 0.79% | 10540.36 | 10540.36 | 10540.97 | 10539.69 | 10541.04 | 0.96 | 57.25 | 263680 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 10.553 | 0.40% | 10552.71 | 10552.71 | 10552.71 | 10552.71 | 10552.71 | 0.00 | 60.29 | 264192 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 3.797 | 0.14% | 379.68 | 380.13 | 381.37 | 377.19 | 381.72 | 1.50 | 10849.16 | 367872 | 256 |
| `determine_block_starts` | 10 | 2.669 | 0.10% | 266.86 | 264.69 | 275.61 | 262.50 | 276.46 | 4.79 | 99.34 | 735360 | 64 |
| `prefix_sum_propagate` | 10 | 1.050 | 0.04% | 104.99 | 105.31 | 106.74 | 102.55 | 107.14 | 1.46 | 11192.78 | 735232 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.592 | 0.02% | 59.17 | 59.56 | 60.46 | 55.10 | 61.04 | 1.54 | 113.53 | 640 | 128 |
| `assign_combine_blocks_propagate` | 10 | 0.518 | 0.02% | 51.80 | 52.29 | 54.86 | 46.67 | 55.47 | 2.97 | 131.73 | 1280 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.509 | 0.02% | 50.90 | 52.08 | 54.02 | 42.66 | 54.53 | 3.46 | 99.62 | 1280 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.452 | 0.02% | 45.19 | 45.31 | 46.53 | 42.45 | 46.93 | 1.19 | 88.44 | 128 | 128 |
| `assign_combine_blocks_prescan` | 10 | 0.390 | 0.01% | 39.01 | 39.22 | 40.39 | 35.88 | 40.42 | 1.29 | 55.15 | 640 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.364 | 0.01% | 18.22 | 18.59 | 20.55 | 14.84 | 27.08 | 2.75 | 149.11 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.283 | 0.01% | 28.34 | 28.28 | 29.18 | 26.93 | 29.32 | 0.68 | 164.23 | 768 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.154 | 0.01% | 15.39 | 15.34 | 15.91 | 14.89 | 15.94 | 0.34 | 174.40 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.086 | 0.00% | 8.60 | 8.49 | 9.44 | 7.97 | 9.53 | 0.55 | 11228.76 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.079 | 0.00% | 7.87 | 7.79 | 8.38 | 7.39 | 8.59 | 0.36 | 11217.07 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.035 | 0.00% | 3.47 | 3.44 | 3.78 | 3.18 | 3.85 | 0.21 | 11208.08 | 1024 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.014 | 0.35 | 0.05 |
| D2D | 60 | 84.1516 | 2.802 | 46.71 | 31.49 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (91.1%), `spla_mxm_chunks_to_csr_kernel` (4.5%), `spla_mxm_merge_simple_kernel` (1.2%) account for **96.7%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=367872, LWS=256) avg delay 10849.2 us vs exec 379.7 us.
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=735360, LWS=64) avg delay 99.3 us vs exec 266.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=735232, LWS=256) avg delay 11192.8 us vs exec 105.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=640, LWS=128) avg delay 113.5 us vs exec 59.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1280, LWS=256) avg delay 131.7 us vs exec 51.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1280, LWS=256) avg delay 99.6 us vs exec 50.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 88.4 us vs exec 45.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=640, LWS=128) avg delay 55.2 us vs exec 39.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 149.1 us vs exec 18.2 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.15 (StdDev=2.7 us, Avg=18.2 us).
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=768, LWS=256) avg delay 164.2 us vs exec 28.3 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=768, LWS=256) avg delay 174.4 us vs exec 15.4 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=768, LWS=256) avg delay 11228.8 us vs exec 8.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 11217.1 us vs exec 7.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1024, LWS=256) avg delay 11208.1 us vs exec 3.5 us.

## amazon0302/lor_land

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 310 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 594.975 ms / **59.498 ms**
- **Total GPU kernels time:** 353.738 ms (**59.45%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 1.862 ms (**0.31%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 768.223 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 320.494 | 90.60% | 32049.43 | 32079.56 | 32166.00 | 31885.26 | 32198.44 | 101.11 | 206.31 | 617472 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 17.814 | 5.04% | 1781.37 | 1783.64 | 1795.39 | 1746.09 | 1795.62 | 14.67 | 114.90 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 10.453 | 2.96% | 1045.34 | 1044.19 | 1054.84 | 1036.72 | 1056.72 | 6.11 | 59.67 | 24064 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 1.450 | 0.41% | 144.96 | 143.67 | 151.24 | 142.66 | 156.30 | 4.08 | 1116.23 | 131072 | 256 |
| `assign_combine_blocks_propagate` | 20 | 1.084 | 0.31% | 54.21 | 49.04 | 81.30 | 29.74 | 82.29 | 23.47 | 111.81 | 256 | 256 |
| `determine_block_starts` | 10 | 0.978 | 0.28% | 97.85 | 98.31 | 98.91 | 95.99 | 98.91 | 1.02 | 105.70 | 262144 | 64 |
| `assign_combine_blocks_propagate` | 10 | 0.877 | 0.25% | 87.74 | 90.26 | 90.97 | 78.64 | 91.04 | 4.50 | 55.44 | 128 | 128 |
| `prefix_sum_propagate` | 10 | 0.498 | 0.14% | 49.82 | 48.54 | 58.38 | 45.88 | 63.28 | 5.19 | 1239.01 | 261632 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.088 | 0.02% | 8.82 | 8.70 | 9.38 | 8.12 | 9.38 | 0.40 | 1247.82 | 256 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.012 | 0.31 | 0.06 |
| D2D | 60 | 29.9968 | 1.850 | 30.83 | 17.01 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (90.6%), `spla_mxm_chunks_to_csr_kernel` (5.0%), `spla_mxm_merge_simple_kernel` (3.0%) account for **98.6%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=131072, LWS=256) avg delay 1116.2 us vs exec 145.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 111.8 us vs exec 54.2 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.43 (StdDev=23.5 us, Avg=54.2 us).
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=262144, LWS=64) avg delay 105.7 us vs exec 97.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 55.4 us vs exec 87.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=261632, LWS=256) avg delay 1239.0 us vs exec 49.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1247.8 us vs exec 8.8 us.

## amazon0302/min_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 310 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 593.795 ms / **59.379 ms**
- **Total GPU kernels time:** 352.868 ms (**59.43%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 1.918 ms (**0.32%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 767.652 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 319.438 | 90.53% | 31943.85 | 31808.25 | 32477.75 | 31706.15 | 32865.78 | 338.05 | 250.65 | 617472 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 17.856 | 5.06% | 1785.61 | 1789.04 | 1814.88 | 1760.00 | 1820.62 | 18.65 | 113.54 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 10.330 | 2.93% | 1033.03 | 1032.01 | 1042.02 | 1025.36 | 1045.16 | 5.63 | 59.12 | 24064 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 1.439 | 0.41% | 143.86 | 143.72 | 145.48 | 142.50 | 145.57 | 1.12 | 1100.92 | 131072 | 256 |
| `determine_block_starts` | 10 | 1.247 | 0.35% | 124.73 | 99.17 | 242.15 | 96.51 | 357.60 | 81.83 | 103.55 | 262144 | 64 |
| `assign_combine_blocks_propagate` | 20 | 1.078 | 0.31% | 53.91 | 48.20 | 79.28 | 29.58 | 82.50 | 22.81 | 115.87 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.884 | 0.25% | 88.42 | 89.11 | 91.32 | 80.36 | 91.93 | 3.12 | 59.72 | 128 | 128 |
| `prefix_sum_propagate` | 10 | 0.507 | 0.14% | 50.71 | 48.07 | 61.54 | 44.69 | 64.38 | 6.81 | 1220.77 | 261632 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.088 | 0.02% | 8.78 | 8.67 | 9.64 | 8.02 | 9.69 | 0.57 | 1229.57 | 256 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.017 | 0.44 | 0.04 |
| D2D | 60 | 29.9968 | 1.900 | 31.67 | 16.55 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (90.5%), `spla_mxm_chunks_to_csr_kernel` (5.1%), `spla_mxm_merge_simple_kernel` (2.9%) account for **98.5%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=131072, LWS=256) avg delay 1100.9 us vs exec 143.9 us.
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=262144, LWS=64) avg delay 103.6 us vs exec 124.7 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `determine_block_starts` (GWS=262144) CV = 0.66 (StdDev=81.8 us, Avg=124.7 us).
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 115.9 us vs exec 53.9 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.42 (StdDev=22.8 us, Avg=53.9 us).
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 59.7 us vs exec 88.4 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=261632, LWS=256) avg delay 1220.8 us vs exec 50.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1229.6 us vs exec 8.8 us.

## amazon0302/pair_min

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 310 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 759.459 ms / **75.946 ms**
- **Total GPU kernels time:** 412.851 ms (**54.36%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 1.746 ms (**0.23%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 966.102 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 361.857 | 87.65% | 36185.72 | 36022.92 | 36956.72 | 35973.23 | 37687.29 | 528.44 | 208.61 | 617472 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 25.040 | 6.07% | 2504.00 | 2509.14 | 2520.66 | 2464.27 | 2523.75 | 17.15 | 58.81 | 24064 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 21.207 | 5.14% | 2120.74 | 2116.33 | 2143.79 | 2107.50 | 2144.43 | 14.43 | 104.75 | 24576 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 1.428 | 0.35% | 142.78 | 142.55 | 143.99 | 142.03 | 144.06 | 0.74 | 2561.08 | 131072 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.989 | 0.24% | 49.44 | 48.38 | 71.41 | 29.84 | 71.41 | 19.69 | 106.16 | 256 | 256 |
| `determine_block_starts` | 10 | 0.974 | 0.24% | 97.42 | 97.66 | 99.44 | 93.80 | 100.05 | 1.68 | 106.51 | 262144 | 64 |
| `assign_combine_blocks_propagate` | 10 | 0.813 | 0.20% | 81.30 | 81.46 | 82.69 | 79.01 | 82.76 | 1.28 | 55.00 | 128 | 128 |
| `prefix_sum_propagate` | 10 | 0.456 | 0.11% | 45.59 | 45.91 | 46.88 | 43.70 | 47.13 | 1.18 | 2682.84 | 261632 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.087 | 0.02% | 8.70 | 8.78 | 9.13 | 7.97 | 9.32 | 0.37 | 2691.51 | 256 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.012 | 0.29 | 0.07 |
| D2D | 60 | 29.9968 | 1.734 | 28.90 | 18.14 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (87.6%), `spla_mxm_merge_simple_kernel` (6.1%), `spla_mxm_chunks_to_csr_kernel` (5.1%) account for **98.9%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=131072, LWS=256) avg delay 2561.1 us vs exec 142.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 106.2 us vs exec 49.4 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.40 (StdDev=19.7 us, Avg=49.4 us).
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=262144, LWS=64) avg delay 106.5 us vs exec 97.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 55.0 us vs exec 81.3 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=261632, LWS=256) avg delay 2682.8 us vs exec 45.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 2691.5 us vs exec 8.7 us.

## amazon0302/pair_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 310 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 746.002 ms / **74.600 ms**
- **Total GPU kernels time:** 398.624 ms (**53.43%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 1.738 ms (**0.23%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 933.928 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 348.122 | 87.33% | 34812.19 | 34834.11 | 34915.75 | 34597.60 | 34950.42 | 99.13 | 204.33 | 617472 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 24.442 | 6.13% | 2444.24 | 2437.47 | 2467.24 | 2431.98 | 2470.26 | 14.35 | 58.83 | 24064 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 21.268 | 5.34% | 2126.77 | 2123.23 | 2152.98 | 2103.91 | 2159.89 | 17.59 | 110.78 | 24576 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 1.431 | 0.36% | 143.11 | 142.99 | 144.52 | 142.13 | 145.36 | 0.89 | 2505.15 | 131072 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.990 | 0.25% | 49.51 | 48.28 | 71.13 | 29.79 | 71.82 | 19.83 | 109.71 | 256 | 256 |
| `determine_block_starts` | 10 | 0.984 | 0.25% | 98.43 | 98.65 | 99.87 | 95.94 | 99.89 | 1.17 | 100.26 | 262144 | 64 |
| `assign_combine_blocks_propagate` | 10 | 0.849 | 0.21% | 84.87 | 84.40 | 86.78 | 82.29 | 86.82 | 1.66 | 58.49 | 128 | 128 |
| `prefix_sum_propagate` | 10 | 0.446 | 0.11% | 44.63 | 44.87 | 46.29 | 41.61 | 46.41 | 1.51 | 2627.41 | 261632 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.091 | 0.02% | 9.13 | 9.24 | 9.75 | 8.02 | 9.89 | 0.55 | 2635.62 | 256 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.011 | 0.28 | 0.07 |
| D2D | 60 | 29.9968 | 1.727 | 28.78 | 18.22 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (87.3%), `spla_mxm_merge_simple_kernel` (6.1%), `spla_mxm_chunks_to_csr_kernel` (5.3%) account for **98.8%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=131072, LWS=256) avg delay 2505.2 us vs exec 143.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 109.7 us vs exec 49.5 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.40 (StdDev=19.8 us, Avg=49.5 us).
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=262144, LWS=64) avg delay 100.3 us vs exec 98.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 58.5 us vs exec 84.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=261632, LWS=256) avg delay 2627.4 us vs exec 44.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 2635.6 us vs exec 9.1 us.

## amazon0302/plus_times

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 310 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 594.357 ms / **59.436 ms**
- **Total GPU kernels time:** 351.963 ms (**59.22%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 1.888 ms (**0.32%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 763.662 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 318.792 | 90.58% | 31879.23 | 31899.09 | 31935.40 | 31753.59 | 31948.85 | 61.01 | 208.86 | 617472 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 17.863 | 5.08% | 1786.26 | 1786.09 | 1801.64 | 1776.04 | 1804.95 | 9.84 | 111.40 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 10.326 | 2.93% | 1032.59 | 1032.08 | 1039.97 | 1023.91 | 1040.68 | 5.17 | 60.03 | 24064 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 1.452 | 0.41% | 145.19 | 144.48 | 150.46 | 142.03 | 154.32 | 3.42 | 1100.53 | 131072 | 256 |
| `assign_combine_blocks_propagate` | 20 | 1.095 | 0.31% | 54.75 | 51.74 | 81.49 | 31.14 | 83.07 | 23.33 | 112.59 | 256 | 256 |
| `determine_block_starts` | 10 | 0.993 | 0.28% | 99.32 | 99.24 | 100.75 | 97.71 | 100.94 | 1.00 | 105.84 | 262144 | 64 |
| `assign_combine_blocks_propagate` | 10 | 0.880 | 0.25% | 87.96 | 88.12 | 92.27 | 82.92 | 93.28 | 3.04 | 58.73 | 128 | 128 |
| `prefix_sum_propagate` | 10 | 0.468 | 0.13% | 46.84 | 46.85 | 49.28 | 44.06 | 50.05 | 1.75 | 1223.60 | 261632 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.094 | 0.03% | 9.42 | 9.37 | 9.89 | 9.06 | 9.89 | 0.29 | 1231.69 | 256 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.011 | 0.29 | 0.07 |
| D2D | 60 | 29.9968 | 1.877 | 31.28 | 16.76 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (90.6%), `spla_mxm_chunks_to_csr_kernel` (5.1%), `spla_mxm_merge_simple_kernel` (2.9%) account for **98.6%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=131072, LWS=256) avg delay 1100.5 us vs exec 145.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 112.6 us vs exec 54.8 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.43 (StdDev=23.3 us, Avg=54.8 us).
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=262144, LWS=64) avg delay 105.8 us vs exec 99.3 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 58.7 us vs exec 88.0 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=261632, LWS=256) avg delay 1223.6 us vs exec 46.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1231.7 us vs exec 9.4 us.

## belgium_osm/lor_land

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 330 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 447.111 ms / **44.711 ms**
- **Total GPU kernels time:** 233.176 ms (**52.15%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 4.650 ms (**1.04%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 619.347 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 208.684 | 89.50% | 20868.35 | 20900.81 | 20934.18 | 20676.72 | 20948.18 | 80.88 | 991.19 | 775168 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 7.356 | 3.15% | 735.65 | 735.81 | 742.96 | 729.01 | 743.38 | 4.95 | 289.40 | 720896 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 6.953 | 2.98% | 695.28 | 696.41 | 702.60 | 689.11 | 703.54 | 5.32 | 2381.35 | 24576 | 256 |
| `determine_block_starts` | 10 | 5.270 | 2.26% | 526.96 | 524.79 | 536.40 | 523.33 | 543.85 | 6.08 | 103.86 | 1441344 | 64 |
| `prefix_sum_propagate` | 10 | 2.146 | 0.92% | 214.60 | 214.40 | 215.88 | 213.80 | 215.88 | 0.81 | 1014.16 | 1441280 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 1.520 | 0.65% | 152.00 | 151.95 | 152.38 | 151.56 | 152.50 | 0.28 | 57.40 | 256 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.527 | 0.23% | 26.35 | 26.17 | 29.39 | 23.54 | 36.51 | 2.84 | 132.73 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.513 | 0.22% | 51.29 | 51.33 | 52.10 | 50.62 | 52.50 | 0.55 | 55.09 | 128 | 128 |
| `prefix_sum_prescan_unroll` | 10 | 0.089 | 0.04% | 8.90 | 8.91 | 9.06 | 8.70 | 9.06 | 0.12 | 1028.57 | 1536 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.080 | 0.03% | 8.02 | 7.99 | 8.50 | 7.55 | 8.59 | 0.36 | 1028.99 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.039 | 0.02% | 3.88 | 3.70 | 4.51 | 3.44 | 4.53 | 0.43 | 1030.88 | 2560 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.011 | 0.28 | 0.07 |
| D2D | 60 | 164.9437 | 4.638 | 77.31 | 37.29 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 16928 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (89.5%), `prefix_sum_prescan_unroll` (3.2%), `spla_mxm_chunks_to_csr_kernel` (3.0%) account for **95.6%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=720896, LWS=256) avg delay 289.4 us vs exec 735.6 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_chunks_to_csr_kernel` (GWS=24576, LWS=256) avg delay 2381.3 us vs exec 695.3 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1441280, LWS=256) avg delay 1014.2 us vs exec 214.6 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_simple_kernel` (GWS=256, LWS=256) avg delay 57.4 us vs exec 152.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 132.7 us vs exec 26.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 55.1 us vs exec 51.3 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=1536, LWS=256) avg delay 1028.6 us vs exec 8.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1029.0 us vs exec 8.0 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=2560, LWS=256) avg delay 1030.9 us vs exec 3.9 us.

## belgium_osm/min_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 330 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 446.759 ms / **44.676 ms**
- **Total GPU kernels time:** 232.845 ms (**52.12%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 4.780 ms (**1.07%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 620.047 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 208.424 | 89.51% | 20842.36 | 20828.15 | 20969.10 | 20691.09 | 20978.12 | 108.01 | 985.26 | 775168 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 7.394 | 3.18% | 739.43 | 740.55 | 743.92 | 732.24 | 744.95 | 4.13 | 290.17 | 720896 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 6.938 | 2.98% | 693.75 | 692.84 | 703.26 | 682.71 | 703.59 | 7.37 | 2417.50 | 24576 | 256 |
| `determine_block_starts` | 10 | 5.264 | 2.26% | 526.41 | 526.69 | 528.56 | 524.06 | 529.22 | 1.68 | 102.13 | 1441344 | 64 |
| `prefix_sum_propagate` | 10 | 2.095 | 0.90% | 209.55 | 209.50 | 211.81 | 207.19 | 212.60 | 1.72 | 1020.44 | 1441280 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 1.481 | 0.64% | 148.13 | 146.88 | 154.24 | 145.57 | 157.97 | 3.63 | 60.83 | 256 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.522 | 0.22% | 26.09 | 26.04 | 28.25 | 23.91 | 28.70 | 1.77 | 136.12 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.515 | 0.22% | 51.47 | 50.83 | 52.88 | 50.52 | 53.07 | 0.99 | 57.61 | 128 | 128 |
| `prefix_sum_prescan_unroll` | 10 | 0.093 | 0.04% | 9.34 | 9.24 | 9.90 | 8.80 | 9.95 | 0.43 | 1033.27 | 1536 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.078 | 0.03% | 7.79 | 7.66 | 8.30 | 7.50 | 8.44 | 0.31 | 1034.23 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.041 | 0.02% | 4.10 | 3.96 | 4.84 | 3.70 | 5.26 | 0.46 | 1036.79 | 2560 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.011 | 0.28 | 0.07 |
| D2D | 60 | 164.9437 | 4.769 | 79.48 | 36.27 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 16928 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (89.5%), `prefix_sum_prescan_unroll` (3.2%), `spla_mxm_chunks_to_csr_kernel` (3.0%) account for **95.7%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=720896, LWS=256) avg delay 290.2 us vs exec 739.4 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_chunks_to_csr_kernel` (GWS=24576, LWS=256) avg delay 2417.5 us vs exec 693.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1441280, LWS=256) avg delay 1020.4 us vs exec 209.5 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_simple_kernel` (GWS=256, LWS=256) avg delay 60.8 us vs exec 148.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 136.1 us vs exec 26.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 57.6 us vs exec 51.5 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=1536, LWS=256) avg delay 1033.3 us vs exec 9.3 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1034.2 us vs exec 7.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=2560, LWS=256) avg delay 1036.8 us vs exec 4.1 us.

## belgium_osm/pair_min

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 330 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 563.257 ms / **56.326 ms**
- **Total GPU kernels time:** 259.224 ms (**46.02%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 5.033 ms (**0.89%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 661.137 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 233.277 | 89.99% | 23327.73 | 23326.72 | 23346.97 | 23307.29 | 23349.90 | 12.99 | 969.07 | 775168 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 8.135 | 3.14% | 813.46 | 815.52 | 823.10 | 800.52 | 825.68 | 7.76 | 1316.68 | 24576 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 7.410 | 2.86% | 741.03 | 741.22 | 744.21 | 734.89 | 745.05 | 2.73 | 333.40 | 720896 | 256 |
| `determine_block_starts` | 10 | 5.248 | 2.02% | 524.80 | 524.92 | 528.50 | 521.88 | 530.00 | 2.51 | 105.36 | 1441344 | 64 |
| `prefix_sum_propagate` | 10 | 2.177 | 0.84% | 217.74 | 217.71 | 218.55 | 216.77 | 218.85 | 0.60 | 1066.05 | 1441280 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 1.745 | 0.67% | 174.55 | 174.58 | 175.47 | 173.70 | 175.47 | 0.61 | 58.76 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.514 | 0.20% | 51.40 | 51.35 | 51.94 | 50.94 | 52.08 | 0.39 | 55.59 | 128 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.513 | 0.20% | 25.67 | 25.31 | 27.78 | 24.22 | 28.07 | 1.36 | 136.97 | 256 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.091 | 0.04% | 9.08 | 8.91 | 10.00 | 8.54 | 10.05 | 0.51 | 1078.51 | 1536 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.078 | 0.03% | 7.80 | 7.66 | 8.34 | 7.50 | 8.38 | 0.31 | 1066.62 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.035 | 0.01% | 3.53 | 3.49 | 3.84 | 3.23 | 3.91 | 0.20 | 1083.32 | 2560 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.011 | 0.28 | 0.07 |
| D2D | 60 | 164.9437 | 5.021 | 83.69 | 34.44 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 16928 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (90.0%), `spla_mxm_chunks_to_csr_kernel` (3.1%), `prefix_sum_prescan_unroll` (2.9%) account for **96.0%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_chunks_to_csr_kernel` (GWS=24576, LWS=256) avg delay 1316.7 us vs exec 813.5 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=720896, LWS=256) avg delay 333.4 us vs exec 741.0 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1441280, LWS=256) avg delay 1066.0 us vs exec 217.7 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_simple_kernel` (GWS=256, LWS=256) avg delay 58.8 us vs exec 174.5 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 55.6 us vs exec 51.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 137.0 us vs exec 25.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=1536, LWS=256) avg delay 1078.5 us vs exec 9.1 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1066.6 us vs exec 7.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=2560, LWS=256) avg delay 1083.3 us vs exec 3.5 us.

## belgium_osm/pair_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 330 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 554.570 ms / **55.457 ms**
- **Total GPU kernels time:** 251.273 ms (**45.31%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 4.718 ms (**0.85%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 642.250 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 225.402 | 89.70% | 22540.21 | 22542.99 | 22560.30 | 22512.50 | 22563.23 | 17.42 | 971.51 | 775168 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 8.227 | 3.27% | 822.73 | 814.09 | 886.62 | 793.28 | 938.49 | 42.01 | 1320.63 | 24576 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 7.366 | 2.93% | 736.64 | 735.05 | 744.90 | 729.69 | 745.83 | 5.33 | 304.56 | 720896 | 256 |
| `determine_block_starts` | 10 | 5.290 | 2.11% | 529.00 | 527.89 | 535.13 | 522.92 | 535.16 | 4.44 | 98.44 | 1441344 | 64 |
| `prefix_sum_propagate` | 10 | 2.111 | 0.84% | 211.15 | 211.07 | 212.53 | 209.69 | 213.02 | 1.01 | 1031.41 | 1441280 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 1.649 | 0.66% | 164.91 | 164.95 | 165.32 | 164.43 | 165.36 | 0.35 | 58.34 | 256 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.514 | 0.20% | 25.72 | 25.62 | 27.92 | 23.64 | 27.97 | 1.73 | 135.60 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.511 | 0.20% | 51.12 | 51.12 | 51.68 | 50.68 | 51.82 | 0.36 | 55.38 | 128 | 128 |
| `prefix_sum_prescan_unroll` | 10 | 0.088 | 0.03% | 8.77 | 8.72 | 9.25 | 8.44 | 9.27 | 0.30 | 1044.39 | 1536 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.075 | 0.03% | 7.51 | 7.45 | 7.86 | 7.34 | 8.07 | 0.21 | 1032.30 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.038 | 0.02% | 3.84 | 3.75 | 4.40 | 3.54 | 4.58 | 0.31 | 1047.02 | 2560 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.010 | 0.26 | 0.07 |
| D2D | 60 | 164.9437 | 4.708 | 78.46 | 36.74 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 16928 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (89.7%), `spla_mxm_chunks_to_csr_kernel` (3.3%), `prefix_sum_prescan_unroll` (2.9%) account for **95.9%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_chunks_to_csr_kernel` (GWS=24576, LWS=256) avg delay 1320.6 us vs exec 822.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=720896, LWS=256) avg delay 304.6 us vs exec 736.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1441280, LWS=256) avg delay 1031.4 us vs exec 211.1 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_simple_kernel` (GWS=256, LWS=256) avg delay 58.3 us vs exec 164.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 135.6 us vs exec 25.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 55.4 us vs exec 51.1 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=1536, LWS=256) avg delay 1044.4 us vs exec 8.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1032.3 us vs exec 7.5 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=2560, LWS=256) avg delay 1047.0 us vs exec 3.8 us.

## belgium_osm/plus_times

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 330 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 443.063 ms / **44.306 ms**
- **Total GPU kernels time:** 230.541 ms (**52.03%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 4.578 ms (**1.03%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 613.460 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 206.183 | 89.43% | 20618.31 | 20602.42 | 20763.71 | 20533.18 | 20854.48 | 91.56 | 985.48 | 775168 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 7.371 | 3.20% | 737.07 | 737.37 | 742.72 | 731.46 | 745.21 | 3.95 | 287.86 | 720896 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 6.945 | 3.01% | 694.46 | 693.15 | 702.49 | 689.48 | 706.20 | 5.07 | 2368.41 | 24576 | 256 |
| `determine_block_starts` | 10 | 5.221 | 2.26% | 522.09 | 521.41 | 527.66 | 516.56 | 530.73 | 3.64 | 105.51 | 1441344 | 64 |
| `prefix_sum_propagate` | 10 | 2.121 | 0.92% | 212.07 | 212.45 | 213.25 | 209.69 | 213.49 | 1.12 | 1016.19 | 1441280 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 1.470 | 0.64% | 146.99 | 146.93 | 147.75 | 146.09 | 147.92 | 0.49 | 58.14 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.513 | 0.22% | 51.34 | 51.33 | 51.91 | 50.83 | 52.03 | 0.36 | 54.87 | 128 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.513 | 0.22% | 25.66 | 25.52 | 27.61 | 23.59 | 27.71 | 1.47 | 130.80 | 256 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.089 | 0.04% | 8.88 | 8.91 | 9.26 | 8.28 | 9.43 | 0.30 | 1028.45 | 1536 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.078 | 0.03% | 7.79 | 7.71 | 8.32 | 7.34 | 8.44 | 0.37 | 1035.15 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.037 | 0.02% | 3.75 | 3.70 | 4.14 | 3.23 | 4.17 | 0.31 | 1032.95 | 2560 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.011 | 0.27 | 0.07 |
| D2D | 60 | 164.9437 | 4.567 | 76.11 | 37.87 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 16928 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (89.4%), `prefix_sum_prescan_unroll` (3.2%), `spla_mxm_chunks_to_csr_kernel` (3.0%) account for **95.6%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=720896, LWS=256) avg delay 287.9 us vs exec 737.1 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_chunks_to_csr_kernel` (GWS=24576, LWS=256) avg delay 2368.4 us vs exec 694.5 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1441280, LWS=256) avg delay 1016.2 us vs exec 212.1 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_simple_kernel` (GWS=256, LWS=256) avg delay 58.1 us vs exec 147.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 54.9 us vs exec 51.3 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 130.8 us vs exec 25.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=1536, LWS=256) avg delay 1028.5 us vs exec 8.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1035.2 us vs exec 7.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=2560, LWS=256) avg delay 1033.0 us vs exec 3.7 us.

## cit-Patents/lor_land

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 400 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 8858.265 ms / **885.826 ms**
- **Total GPU kernels time:** 6320.606 ms (**71.35%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 13.805 ms (**0.16%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 16117.279 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 5584.832 | 88.36% | 558483.19 | 558936.98 | 559562.48 | 557139.32 | 559821.77 | 970.98 | 2827.41 | 8259584 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 275.727 | 4.36% | 27572.65 | 27568.41 | 27612.41 | 27545.68 | 27624.01 | 24.05 | 559.06 | 24576 | 256 |
| `spla_mxm_merge_max_chunks_kernel` | 10 | 66.739 | 1.06% | 6673.90 | 6675.83 | 6682.68 | 6659.11 | 6683.85 | 8.30 | 35154.05 | 107008 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 36.584 | 0.58% | 36583.85 | 36583.85 | 36583.85 | 36583.85 | 36583.85 | 0.00 | 57.94 | 712704 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 35.039 | 0.55% | 35039.27 | 35039.27 | 35039.27 | 35039.27 | 35039.27 | 0.00 | 58.12 | 716032 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.979 | 0.55% | 34978.75 | 34978.75 | 34978.75 | 34978.75 | 34978.75 | 0.00 | 62.12 | 712192 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.976 | 0.55% | 34976.09 | 34976.09 | 34976.09 | 34976.09 | 34976.09 | 0.00 | 58.09 | 714240 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.959 | 0.55% | 34958.54 | 34958.54 | 34958.54 | 34958.54 | 34958.54 | 0.00 | 57.66 | 709888 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.956 | 0.55% | 34955.62 | 34955.62 | 34955.62 | 34955.62 | 34955.62 | 0.00 | 58.41 | 712960 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.924 | 0.55% | 34923.80 | 34923.80 | 34923.80 | 34923.80 | 34923.80 | 0.00 | 57.53 | 711168 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.901 | 0.55% | 34900.94 | 34900.94 | 34900.94 | 34900.94 | 34900.94 | 0.00 | 58.51 | 710656 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.881 | 0.55% | 34880.99 | 34880.99 | 34880.99 | 34880.99 | 34880.99 | 0.00 | 57.18 | 712448 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.844 | 0.55% | 34844.48 | 34844.48 | 34844.48 | 34844.48 | 34844.48 | 0.00 | 57.74 | 708608 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 19.540 | 0.31% | 1954.04 | 1952.21 | 1967.24 | 1944.06 | 1974.53 | 8.36 | 42219.96 | 1887488 | 256 |
| `determine_block_starts` | 10 | 13.416 | 0.21% | 1341.57 | 1340.18 | 1350.00 | 1336.20 | 1354.69 | 5.20 | 102.78 | 3774784 | 64 |
| `prefix_sum_propagate` | 10 | 5.959 | 0.09% | 595.92 | 595.99 | 597.42 | 593.59 | 597.92 | 1.18 | 44141.33 | 3774464 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.540 | 0.01% | 54.04 | 54.09 | 54.58 | 53.07 | 54.58 | 0.47 | 106.85 | 1408 | 128 |
| `assign_combine_blocks_prescan` | 10 | 0.520 | 0.01% | 52.02 | 51.95 | 53.68 | 50.16 | 53.96 | 1.22 | 371.54 | 2560 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.488 | 0.01% | 48.79 | 48.44 | 50.44 | 47.08 | 50.47 | 1.32 | 352.38 | 2560 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.451 | 0.01% | 45.07 | 45.08 | 45.65 | 44.58 | 45.68 | 0.40 | 82.69 | 128 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.353 | 0.01% | 17.66 | 17.60 | 19.70 | 15.73 | 20.00 | 1.76 | 263.09 | 256 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.330 | 0.01% | 33.00 | 32.86 | 34.05 | 31.82 | 34.43 | 0.71 | 61.30 | 1408 | 128 |
| `assign_combine_blocks_propagate` | 10 | 0.267 | 0.00% | 26.73 | 26.67 | 27.60 | 26.04 | 28.07 | 0.56 | 156.11 | 1536 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.151 | 0.00% | 15.07 | 15.10 | 15.40 | 14.74 | 15.52 | 0.24 | 169.70 | 1536 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.129 | 0.00% | 12.94 | 12.81 | 13.91 | 12.08 | 14.38 | 0.64 | 44174.69 | 3840 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.078 | 0.00% | 7.78 | 7.79 | 7.94 | 7.50 | 7.97 | 0.14 | 44167.59 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.044 | 0.00% | 4.39 | 4.43 | 4.54 | 4.22 | 4.58 | 0.11 | 44156.25 | 7168 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.020 | 0.50 | 0.04 |
| D2D | 60 | 431.9885 | 13.784 | 229.74 | 32.86 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_max_chunks_kernel` | 512 | 32 | 19776 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (88.4%), `spla_mxm_chunks_to_csr_kernel` (4.4%), `spla_mxm_merge_max_chunks_kernel` (1.1%) account for **93.8%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_max_chunks_kernel` (GWS=107008, LWS=256) avg delay 35154.0 us vs exec 6673.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=1887488, LWS=256) avg delay 42220.0 us vs exec 1954.0 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=3774464, LWS=256) avg delay 44141.3 us vs exec 595.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1408, LWS=128) avg delay 106.9 us vs exec 54.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=2560, LWS=256) avg delay 371.5 us vs exec 52.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=2560, LWS=256) avg delay 352.4 us vs exec 48.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 82.7 us vs exec 45.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 263.1 us vs exec 17.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1408, LWS=128) avg delay 61.3 us vs exec 33.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1536, LWS=256) avg delay 156.1 us vs exec 26.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1536, LWS=256) avg delay 169.7 us vs exec 15.1 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=3840, LWS=256) avg delay 44174.7 us vs exec 12.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 44167.6 us vs exec 7.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=7168, LWS=256) avg delay 44156.2 us vs exec 4.4 us.

## cit-Patents/min_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 400 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 8838.942 ms / **883.894 ms**
- **Total GPU kernels time:** 6315.684 ms (**71.45%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 13.946 ms (**0.16%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 16082.310 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 5583.418 | 88.41% | 558341.82 | 558657.86 | 559085.17 | 557123.75 | 559205.31 | 820.91 | 2810.39 | 8259584 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 275.567 | 4.36% | 27556.70 | 27554.87 | 27596.87 | 27512.45 | 27598.96 | 27.44 | 557.96 | 24576 | 256 |
| `spla_mxm_merge_max_chunks_kernel` | 10 | 65.585 | 1.04% | 6558.54 | 6560.86 | 6569.29 | 6538.80 | 6569.48 | 10.21 | 34944.56 | 107008 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 35.119 | 0.56% | 35118.96 | 35118.96 | 35118.96 | 35118.96 | 35118.96 | 0.00 | 58.42 | 718848 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 35.048 | 0.55% | 35047.86 | 35047.86 | 35047.86 | 35047.86 | 35047.86 | 0.00 | 58.49 | 717312 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.983 | 0.55% | 34983.18 | 34983.18 | 34983.18 | 34983.18 | 34983.18 | 0.00 | 58.62 | 715264 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.909 | 0.55% | 34908.91 | 34908.91 | 34908.91 | 34908.91 | 34908.91 | 0.00 | 61.23 | 716032 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.892 | 0.55% | 34891.56 | 34891.56 | 34891.56 | 34891.56 | 34891.56 | 0.00 | 59.18 | 712704 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.843 | 0.55% | 34842.97 | 34842.97 | 34842.97 | 34842.97 | 34842.97 | 0.00 | 57.96 | 712960 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.831 | 0.55% | 34830.52 | 34830.52 | 34830.52 | 34830.52 | 34830.52 | 0.00 | 62.23 | 711680 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.811 | 0.55% | 34810.52 | 34810.52 | 34810.52 | 34810.52 | 34810.52 | 0.00 | 59.15 | 711424 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.761 | 0.55% | 34760.94 | 34760.94 | 34760.94 | 34760.94 | 34760.94 | 0.00 | 56.38 | 710400 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.741 | 0.55% | 34741.04 | 34741.04 | 34741.04 | 34741.04 | 34741.04 | 0.00 | 58.60 | 709120 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 19.519 | 0.31% | 1951.94 | 1952.84 | 1975.06 | 1920.47 | 1985.26 | 16.46 | 41920.28 | 1887488 | 256 |
| `determine_block_starts` | 10 | 13.380 | 0.21% | 1338.03 | 1338.91 | 1339.82 | 1334.74 | 1339.89 | 1.78 | 101.52 | 3774784 | 64 |
| `prefix_sum_propagate` | 10 | 5.929 | 0.09% | 592.85 | 593.12 | 594.63 | 590.21 | 594.79 | 1.50 | 43843.90 | 3774464 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.551 | 0.01% | 55.06 | 55.00 | 55.95 | 54.32 | 56.09 | 0.60 | 105.24 | 1408 | 128 |
| `assign_combine_blocks_prescan` | 10 | 0.514 | 0.01% | 51.41 | 51.41 | 52.27 | 50.62 | 52.29 | 0.57 | 385.35 | 2560 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.493 | 0.01% | 49.34 | 49.19 | 50.08 | 48.75 | 50.36 | 0.50 | 377.22 | 2560 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.448 | 0.01% | 44.81 | 44.87 | 45.29 | 44.22 | 45.36 | 0.38 | 81.57 | 128 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.351 | 0.01% | 17.54 | 17.73 | 19.06 | 15.78 | 19.11 | 1.47 | 271.31 | 256 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.336 | 0.01% | 33.57 | 33.44 | 34.66 | 32.24 | 34.84 | 0.78 | 60.12 | 1408 | 128 |
| `assign_combine_blocks_propagate` | 10 | 0.266 | 0.00% | 26.58 | 26.56 | 27.44 | 25.78 | 27.66 | 0.59 | 153.27 | 1536 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.147 | 0.00% | 14.73 | 14.71 | 15.09 | 14.38 | 15.16 | 0.22 | 167.95 | 1536 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.120 | 0.00% | 12.00 | 11.98 | 12.74 | 11.20 | 12.76 | 0.48 | 43877.36 | 3840 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.078 | 0.00% | 7.81 | 7.68 | 8.39 | 7.45 | 8.44 | 0.37 | 43869.30 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.045 | 0.00% | 4.49 | 4.45 | 4.78 | 4.17 | 4.89 | 0.21 | 43857.86 | 7168 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.016 | 0.41 | 0.05 |
| D2D | 60 | 431.9885 | 13.930 | 232.17 | 32.52 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_max_chunks_kernel` | 512 | 32 | 19776 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (88.4%), `spla_mxm_chunks_to_csr_kernel` (4.4%), `spla_mxm_merge_max_chunks_kernel` (1.0%) account for **93.8%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_max_chunks_kernel` (GWS=107008, LWS=256) avg delay 34944.6 us vs exec 6558.5 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=1887488, LWS=256) avg delay 41920.3 us vs exec 1951.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=3774464, LWS=256) avg delay 43843.9 us vs exec 592.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1408, LWS=128) avg delay 105.2 us vs exec 55.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=2560, LWS=256) avg delay 385.4 us vs exec 51.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=2560, LWS=256) avg delay 377.2 us vs exec 49.3 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 81.6 us vs exec 44.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 271.3 us vs exec 17.5 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1408, LWS=128) avg delay 60.1 us vs exec 33.6 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1536, LWS=256) avg delay 153.3 us vs exec 26.6 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1536, LWS=256) avg delay 168.0 us vs exec 14.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=3840, LWS=256) avg delay 43877.4 us vs exec 12.0 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 43869.3 us vs exec 7.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=7168, LWS=256) avg delay 43857.9 us vs exec 4.5 us.

## cit-Patents/pair_min

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 400 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 11170.075 ms / **1117.008 ms**
- **Total GPU kernels time:** 7431.786 ms (**66.53%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 13.781 ms (**0.12%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 22485.740 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 6150.568 | 82.76% | 615056.83 | 615235.94 | 616496.67 | 613962.29 | 617113.59 | 1038.36 | 2763.32 | 8259584 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 344.770 | 4.64% | 34476.96 | 34444.56 | 34610.41 | 34412.34 | 34630.52 | 75.40 | 545.69 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 83.844 | 1.13% | 83843.91 | 83843.91 | 83843.91 | 83843.91 | 83843.91 | 0.00 | 57.19 | 712704 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 82.633 | 1.11% | 82632.55 | 82632.55 | 82632.55 | 82632.55 | 82632.55 | 0.00 | 57.44 | 716800 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 82.524 | 1.11% | 82524.38 | 82524.38 | 82524.38 | 82524.38 | 82524.38 | 0.00 | 58.37 | 715008 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 82.417 | 1.11% | 82417.08 | 82417.08 | 82417.08 | 82417.08 | 82417.08 | 0.00 | 58.60 | 713472 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 82.335 | 1.11% | 82335.16 | 82335.16 | 82335.16 | 82335.16 | 82335.16 | 0.00 | 58.45 | 713984 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 82.266 | 1.11% | 82266.15 | 82266.15 | 82266.15 | 82266.15 | 82266.15 | 0.00 | 59.03 | 713728 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 82.131 | 1.11% | 82130.94 | 82130.94 | 82130.94 | 82130.94 | 82130.94 | 0.00 | 58.08 | 710656 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 81.940 | 1.10% | 81940.05 | 81940.05 | 81940.05 | 81940.05 | 81940.05 | 0.00 | 59.68 | 710144 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 81.882 | 1.10% | 81881.72 | 81881.72 | 81881.72 | 81881.72 | 81881.72 | 0.00 | 59.20 | 708608 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 81.848 | 1.10% | 81847.86 | 81847.86 | 81847.86 | 81847.86 | 81847.86 | 0.00 | 58.84 | 708352 | 256 |
| `spla_mxm_merge_max_chunks_kernel` | 10 | 70.403 | 0.95% | 7040.28 | 7041.25 | 7053.22 | 7025.42 | 7058.02 | 9.96 | 82430.14 | 107008 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 19.538 | 0.26% | 1953.79 | 1954.11 | 1963.15 | 1944.58 | 1963.59 | 6.70 | 89879.28 | 1887488 | 256 |
| `determine_block_starts` | 10 | 13.393 | 0.18% | 1339.28 | 1337.58 | 1346.95 | 1336.67 | 1351.88 | 4.60 | 104.02 | 3774784 | 64 |
| `prefix_sum_propagate` | 10 | 5.971 | 0.08% | 597.14 | 596.20 | 599.84 | 595.05 | 600.05 | 1.96 | 91804.21 | 3774464 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.548 | 0.01% | 54.78 | 54.90 | 55.29 | 54.01 | 55.31 | 0.43 | 106.48 | 1408 | 128 |
| `assign_combine_blocks_prescan` | 10 | 0.522 | 0.01% | 52.23 | 52.29 | 53.40 | 50.94 | 53.80 | 0.95 | 394.04 | 2560 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.487 | 0.01% | 48.72 | 48.59 | 50.33 | 47.55 | 50.99 | 1.09 | 377.95 | 2560 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.447 | 0.01% | 44.70 | 44.77 | 44.87 | 44.38 | 44.90 | 0.19 | 82.62 | 128 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.349 | 0.00% | 17.44 | 17.37 | 19.69 | 15.42 | 19.79 | 1.67 | 276.70 | 256 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.329 | 0.00% | 32.88 | 32.76 | 33.57 | 32.19 | 33.59 | 0.50 | 61.33 | 1408 | 128 |
| `assign_combine_blocks_propagate` | 10 | 0.259 | 0.00% | 25.90 | 25.96 | 26.47 | 25.31 | 26.56 | 0.39 | 155.43 | 1536 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.144 | 0.00% | 14.38 | 14.40 | 14.56 | 14.11 | 14.58 | 0.17 | 170.09 | 1536 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.115 | 0.00% | 11.50 | 11.41 | 12.04 | 11.14 | 12.08 | 0.32 | 91836.54 | 3840 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.077 | 0.00% | 7.69 | 7.68 | 7.95 | 7.45 | 8.02 | 0.18 | 91828.17 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.047 | 0.00% | 4.67 | 4.63 | 4.95 | 4.43 | 4.95 | 0.18 | 91818.42 | 7168 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.017 | 0.42 | 0.05 |
| D2D | 60 | 431.9885 | 13.765 | 229.41 | 32.91 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_max_chunks_kernel` | 512 | 32 | 26176 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (82.8%), `spla_mxm_chunks_to_csr_kernel` (4.6%), `spla_mxm_merge_simple_kernel` (1.1%) account for **88.5%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_max_chunks_kernel` (GWS=107008, LWS=256) avg delay 82430.1 us vs exec 7040.3 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=1887488, LWS=256) avg delay 89879.3 us vs exec 1953.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=3774464, LWS=256) avg delay 91804.2 us vs exec 597.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1408, LWS=128) avg delay 106.5 us vs exec 54.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=2560, LWS=256) avg delay 394.0 us vs exec 52.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=2560, LWS=256) avg delay 378.0 us vs exec 48.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 82.6 us vs exec 44.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 276.7 us vs exec 17.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1408, LWS=128) avg delay 61.3 us vs exec 32.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1536, LWS=256) avg delay 155.4 us vs exec 25.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1536, LWS=256) avg delay 170.1 us vs exec 14.4 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=3840, LWS=256) avg delay 91836.5 us vs exec 11.5 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 91828.2 us vs exec 7.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=7168, LWS=256) avg delay 91818.4 us vs exec 4.7 us.

## cit-Patents/pair_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 400 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 11039.205 ms / **1103.920 ms**
- **Total GPU kernels time:** 7279.482 ms (**65.94%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 14.162 ms (**0.13%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 22056.147 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 6011.814 | 82.59% | 601181.41 | 601855.34 | 602124.77 | 599802.86 | 602172.40 | 1027.14 | 2818.01 | 8259584 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 345.883 | 4.75% | 34588.31 | 34418.70 | 35348.20 | 34382.34 | 36017.08 | 504.10 | 546.52 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 162.022 | 2.23% | 81010.94 | 81010.94 | 81040.84 | 80977.71 | 81044.17 | 46.99 | 58.96 | 714240 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 161.489 | 2.22% | 80744.53 | 80744.53 | 80770.87 | 80715.26 | 80773.80 | 41.40 | 58.44 | 710912 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 83.150 | 1.14% | 83150.47 | 83150.47 | 83150.47 | 83150.47 | 83150.47 | 0.00 | 58.85 | 717824 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 81.257 | 1.12% | 81256.56 | 81256.56 | 81256.56 | 81256.56 | 81256.56 | 0.00 | 57.85 | 716800 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 81.006 | 1.11% | 81006.30 | 81006.30 | 81006.30 | 81006.30 | 81006.30 | 0.00 | 59.13 | 713472 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 80.812 | 1.11% | 80811.82 | 80811.82 | 80811.82 | 80811.82 | 80811.82 | 0.00 | 58.31 | 712192 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 80.754 | 1.11% | 80753.54 | 80753.54 | 80753.54 | 80753.54 | 80753.54 | 0.00 | 59.30 | 710400 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 80.468 | 1.11% | 80468.18 | 80468.18 | 80468.18 | 80468.18 | 80468.18 | 0.00 | 59.14 | 708096 | 256 |
| `spla_mxm_merge_max_chunks_kernel` | 10 | 68.583 | 0.94% | 6858.33 | 6858.57 | 6865.75 | 6845.10 | 6866.41 | 6.53 | 81143.84 | 107008 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 19.577 | 0.27% | 1957.66 | 1956.59 | 1975.22 | 1939.69 | 1976.72 | 12.95 | 88455.91 | 1887488 | 256 |
| `determine_block_starts` | 10 | 13.373 | 0.18% | 1337.31 | 1337.19 | 1339.57 | 1334.84 | 1340.83 | 1.55 | 104.77 | 3774784 | 64 |
| `prefix_sum_propagate` | 10 | 5.952 | 0.08% | 595.16 | 595.03 | 597.05 | 593.85 | 597.24 | 1.14 | 90386.64 | 3774464 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.543 | 0.01% | 54.31 | 54.19 | 55.52 | 53.44 | 55.73 | 0.76 | 106.63 | 1408 | 128 |
| `assign_combine_blocks_prescan` | 10 | 0.520 | 0.01% | 52.02 | 51.98 | 53.43 | 50.73 | 53.59 | 1.14 | 397.96 | 2560 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.487 | 0.01% | 48.70 | 48.85 | 49.77 | 47.13 | 50.05 | 0.82 | 388.01 | 2560 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.452 | 0.01% | 45.24 | 45.23 | 45.68 | 44.79 | 45.68 | 0.33 | 82.87 | 128 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.352 | 0.00% | 17.58 | 17.71 | 19.22 | 15.73 | 19.27 | 1.53 | 278.50 | 256 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.332 | 0.00% | 33.24 | 33.18 | 34.44 | 32.19 | 34.53 | 0.79 | 60.05 | 1408 | 128 |
| `assign_combine_blocks_propagate` | 10 | 0.265 | 0.00% | 26.45 | 26.41 | 27.42 | 25.78 | 27.45 | 0.60 | 151.86 | 1536 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.147 | 0.00% | 14.70 | 14.66 | 15.08 | 14.38 | 15.10 | 0.23 | 167.58 | 1536 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.123 | 0.00% | 12.34 | 12.37 | 13.03 | 11.35 | 13.12 | 0.51 | 90418.15 | 3840 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.077 | 0.00% | 7.70 | 7.58 | 8.34 | 7.39 | 8.38 | 0.36 | 90410.09 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.044 | 0.00% | 4.37 | 4.40 | 4.56 | 4.11 | 4.58 | 0.15 | 90400.59 | 7168 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.017 | 0.42 | 0.05 |
| D2D | 60 | 431.9885 | 14.145 | 235.75 | 32.02 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_max_chunks_kernel` | 512 | 32 | 26176 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (82.6%), `spla_mxm_chunks_to_csr_kernel` (4.8%), `spla_mxm_merge_simple_kernel` (2.2%) account for **89.6%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_max_chunks_kernel` (GWS=107008, LWS=256) avg delay 81143.8 us vs exec 6858.3 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=1887488, LWS=256) avg delay 88455.9 us vs exec 1957.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=3774464, LWS=256) avg delay 90386.6 us vs exec 595.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1408, LWS=128) avg delay 106.6 us vs exec 54.3 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=2560, LWS=256) avg delay 398.0 us vs exec 52.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=2560, LWS=256) avg delay 388.0 us vs exec 48.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 82.9 us vs exec 45.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 278.5 us vs exec 17.6 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1408, LWS=128) avg delay 60.1 us vs exec 33.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1536, LWS=256) avg delay 151.9 us vs exec 26.5 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1536, LWS=256) avg delay 167.6 us vs exec 14.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=3840, LWS=256) avg delay 90418.1 us vs exec 12.3 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 90410.1 us vs exec 7.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=7168, LWS=256) avg delay 90400.6 us vs exec 4.4 us.

## cit-Patents/plus_times

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 400 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 8860.720 ms / **886.072 ms**
- **Total GPU kernels time:** 6317.940 ms (**71.30%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 13.929 ms (**0.16%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 16063.469 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 5587.453 | 88.44% | 558745.30 | 559031.43 | 559421.14 | 557439.79 | 559512.29 | 750.24 | 2766.39 | 8259584 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 275.718 | 4.36% | 27571.85 | 27570.05 | 27614.84 | 27504.38 | 27628.18 | 32.47 | 549.18 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 69.533 | 1.10% | 34766.69 | 34766.69 | 34789.36 | 34741.51 | 34791.88 | 35.61 | 59.65 | 714240 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 69.291 | 1.10% | 34645.29 | 34645.29 | 34658.06 | 34631.09 | 34659.48 | 20.07 | 59.11 | 711168 | 256 |
| `spla_mxm_merge_max_chunks_kernel` | 10 | 65.573 | 1.04% | 6557.27 | 6556.41 | 6566.34 | 6547.50 | 6568.59 | 6.74 | 34742.48 | 107008 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.763 | 0.55% | 34762.81 | 34762.81 | 34762.81 | 34762.81 | 34762.81 | 0.00 | 58.80 | 713728 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.724 | 0.55% | 34723.64 | 34723.64 | 34723.64 | 34723.64 | 34723.64 | 0.00 | 58.11 | 715776 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.718 | 0.55% | 34718.49 | 34718.49 | 34718.49 | 34718.49 | 34718.49 | 0.00 | 61.75 | 712448 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.690 | 0.55% | 34689.95 | 34689.95 | 34689.95 | 34689.95 | 34689.95 | 0.00 | 62.60 | 710400 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.606 | 0.55% | 34606.09 | 34606.09 | 34606.09 | 34606.09 | 34606.09 | 0.00 | 57.38 | 710144 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 34.574 | 0.55% | 34573.64 | 34573.64 | 34573.64 | 34573.64 | 34573.64 | 0.00 | 60.88 | 709120 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 19.584 | 0.31% | 1958.44 | 1958.70 | 1969.68 | 1940.36 | 1970.57 | 9.76 | 41721.80 | 1887488 | 256 |
| `determine_block_starts` | 10 | 13.410 | 0.21% | 1340.96 | 1341.17 | 1346.31 | 1334.58 | 1349.63 | 3.98 | 116.08 | 3774784 | 64 |
| `prefix_sum_propagate` | 10 | 5.921 | 0.09% | 592.15 | 592.32 | 593.11 | 590.62 | 593.23 | 0.85 | 43653.85 | 3774464 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.543 | 0.01% | 54.30 | 54.43 | 55.42 | 52.66 | 55.47 | 0.92 | 344.54 | 2560 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.537 | 0.01% | 53.73 | 53.59 | 54.30 | 53.28 | 54.32 | 0.42 | 106.99 | 1408 | 128 |
| `assign_combine_blocks_propagate` | 10 | 0.502 | 0.01% | 50.17 | 50.05 | 51.87 | 48.91 | 52.81 | 1.08 | 265.37 | 2560 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.449 | 0.01% | 44.91 | 44.90 | 45.38 | 44.43 | 45.57 | 0.33 | 83.29 | 128 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.359 | 0.01% | 17.93 | 17.60 | 20.32 | 15.94 | 20.47 | 1.77 | 228.23 | 256 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.332 | 0.01% | 33.19 | 33.20 | 33.70 | 32.66 | 33.75 | 0.43 | 60.07 | 1408 | 128 |
| `assign_combine_blocks_propagate` | 10 | 0.266 | 0.00% | 26.57 | 26.56 | 27.24 | 25.89 | 27.29 | 0.47 | 153.80 | 1536 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.147 | 0.00% | 14.71 | 14.63 | 15.24 | 14.32 | 15.52 | 0.33 | 168.31 | 1536 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.127 | 0.00% | 12.66 | 12.53 | 13.26 | 12.03 | 13.33 | 0.46 | 43685.93 | 3840 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.077 | 0.00% | 7.70 | 7.71 | 7.86 | 7.39 | 7.86 | 0.14 | 43678.82 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.044 | 0.00% | 4.36 | 4.32 | 4.82 | 4.11 | 4.89 | 0.26 | 43668.73 | 7168 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.021 | 0.52 | 0.04 |
| D2D | 60 | 431.9885 | 13.909 | 231.81 | 32.57 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_max_chunks_kernel` | 512 | 32 | 19776 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (88.4%), `spla_mxm_chunks_to_csr_kernel` (4.4%), `spla_mxm_merge_simple_kernel` (1.1%) account for **93.9%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_max_chunks_kernel` (GWS=107008, LWS=256) avg delay 34742.5 us vs exec 6557.3 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=1887488, LWS=256) avg delay 41721.8 us vs exec 1958.4 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=3774464, LWS=256) avg delay 43653.9 us vs exec 592.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=2560, LWS=256) avg delay 344.5 us vs exec 54.3 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1408, LWS=128) avg delay 107.0 us vs exec 53.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=2560, LWS=256) avg delay 265.4 us vs exec 50.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 83.3 us vs exec 44.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 228.2 us vs exec 17.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1408, LWS=128) avg delay 60.1 us vs exec 33.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=1536, LWS=256) avg delay 153.8 us vs exec 26.6 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=1536, LWS=256) avg delay 168.3 us vs exec 14.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=3840, LWS=256) avg delay 43685.9 us vs exec 12.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 43678.8 us vs exec 7.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=7168, LWS=256) avg delay 43668.7 us vs exec 4.4 us.

## coAuthorsCiteseer/lor_land

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 310 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 543.125 ms / **54.312 ms**
- **Total GPU kernels time:** 318.924 ms (**58.72%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 1.666 ms (**0.31%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 706.257 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 290.537 | 91.10% | 29053.68 | 29050.49 | 29086.97 | 29021.61 | 29089.48 | 23.86 | 181.87 | 407296 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 13.211 | 4.14% | 1321.06 | 1322.19 | 1330.68 | 1312.50 | 1332.81 | 6.66 | 110.77 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 6 | 6.583 | 2.06% | 1097.11 | 1095.39 | 1105.69 | 1087.81 | 1106.46 | 6.77 | 59.66 | 23808 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 2.123 | 0.67% | 1061.64 | 1061.64 | 1067.52 | 1055.10 | 1068.18 | 9.24 | 59.23 | 22784 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 1.255 | 0.39% | 125.52 | 125.49 | 126.50 | 124.84 | 126.61 | 0.61 | 1141.83 | 113664 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 1.094 | 0.34% | 1093.85 | 1093.85 | 1093.85 | 1093.85 | 1093.85 | 0.00 | 59.99 | 23296 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 1.073 | 0.34% | 1072.92 | 1072.92 | 1072.92 | 1072.92 | 1072.92 | 0.00 | 57.91 | 23552 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.934 | 0.29% | 46.71 | 43.70 | 72.89 | 26.82 | 74.38 | 19.70 | 99.10 | 256 | 256 |
| `determine_block_starts` | 10 | 0.914 | 0.29% | 91.42 | 91.17 | 93.37 | 90.36 | 94.84 | 1.25 | 105.94 | 227328 | 64 |
| `assign_combine_blocks_propagate` | 10 | 0.729 | 0.23% | 72.86 | 70.86 | 80.72 | 67.50 | 84.84 | 5.08 | 54.77 | 128 | 128 |
| `prefix_sum_propagate` | 10 | 0.388 | 0.12% | 38.82 | 38.98 | 39.49 | 37.24 | 39.58 | 0.69 | 1243.59 | 226816 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.083 | 0.03% | 8.30 | 8.31 | 8.60 | 7.97 | 8.64 | 0.26 | 1252.02 | 256 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.012 | 0.30 | 0.06 |
| D2D | 60 | 26.0153 | 1.654 | 27.57 | 16.49 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (91.1%), `spla_mxm_chunks_to_csr_kernel` (4.1%), `spla_mxm_merge_simple_kernel` (2.1%) account for **97.3%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=113664, LWS=256) avg delay 1141.8 us vs exec 125.5 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 99.1 us vs exec 46.7 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.42 (StdDev=19.7 us, Avg=46.7 us).
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=227328, LWS=64) avg delay 105.9 us vs exec 91.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 54.8 us vs exec 72.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=226816, LWS=256) avg delay 1243.6 us vs exec 38.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1252.0 us vs exec 8.3 us.

## coAuthorsCiteseer/min_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 310 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 539.790 ms / **53.979 ms**
- **Total GPU kernels time:** 317.976 ms (**58.91%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 1.638 ms (**0.30%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 702.330 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 289.715 | 91.11% | 28971.50 | 28971.95 | 28988.48 | 28949.32 | 28990.73 | 12.18 | 186.75 | 407296 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 13.259 | 4.17% | 1325.86 | 1324.50 | 1334.23 | 1318.49 | 1334.32 | 5.87 | 112.09 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 7 | 7.451 | 2.34% | 1064.37 | 1065.68 | 1071.97 | 1050.00 | 1072.03 | 7.80 | 58.51 | 23296 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 1.251 | 0.39% | 125.06 | 125.13 | 125.97 | 123.80 | 126.04 | 0.68 | 1107.94 | 113664 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 1.095 | 0.34% | 1095.10 | 1095.10 | 1095.10 | 1095.10 | 1095.10 | 0.00 | 59.43 | 24320 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 1.087 | 0.34% | 1086.77 | 1086.77 | 1086.77 | 1086.77 | 1086.77 | 0.00 | 60.45 | 23808 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 1.046 | 0.33% | 1045.68 | 1045.68 | 1045.68 | 1045.68 | 1045.68 | 0.00 | 58.09 | 23040 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.973 | 0.31% | 48.66 | 49.22 | 73.86 | 26.88 | 73.96 | 19.80 | 101.22 | 256 | 256 |
| `determine_block_starts` | 10 | 0.899 | 0.28% | 89.94 | 90.08 | 90.99 | 88.85 | 90.99 | 0.81 | 102.25 | 227328 | 64 |
| `assign_combine_blocks_propagate` | 10 | 0.724 | 0.23% | 72.45 | 74.35 | 75.57 | 67.08 | 75.78 | 3.40 | 56.73 | 128 | 128 |
| `prefix_sum_propagate` | 10 | 0.392 | 0.12% | 39.24 | 39.19 | 40.22 | 38.18 | 40.78 | 0.68 | 1201.66 | 226816 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.084 | 0.03% | 8.38 | 8.38 | 9.15 | 7.66 | 9.22 | 0.48 | 1210.29 | 256 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.010 | 0.25 | 0.08 |
| D2D | 60 | 26.0153 | 1.628 | 27.13 | 16.76 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (91.1%), `spla_mxm_chunks_to_csr_kernel` (4.2%), `spla_mxm_merge_simple_kernel` (2.3%) account for **97.6%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=113664, LWS=256) avg delay 1107.9 us vs exec 125.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 101.2 us vs exec 48.7 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.41 (StdDev=19.8 us, Avg=48.7 us).
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=227328, LWS=64) avg delay 102.2 us vs exec 89.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 56.7 us vs exec 72.4 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=226816, LWS=256) avg delay 1201.7 us vs exec 39.2 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1210.3 us vs exec 8.4 us.

## coAuthorsCiteseer/pair_min

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 310 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 685.821 ms / **68.582 ms**
- **Total GPU kernels time:** 364.149 ms (**53.10%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 1.573 ms (**0.23%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 876.881 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 319.499 | 87.74% | 31949.90 | 31956.22 | 31985.75 | 31900.42 | 31989.90 | 30.82 | 182.99 | 407296 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 15.446 | 4.24% | 1544.62 | 1544.84 | 1555.93 | 1525.36 | 1557.08 | 9.33 | 111.67 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 3 | 7.556 | 2.07% | 2518.68 | 2519.95 | 2520.88 | 2515.10 | 2520.99 | 3.14 | 58.37 | 23808 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 5.127 | 1.41% | 2563.33 | 2563.33 | 2571.25 | 2554.53 | 2572.14 | 12.45 | 57.93 | 24320 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 4.987 | 1.37% | 2493.36 | 2493.36 | 2502.05 | 2483.70 | 2503.02 | 13.66 | 59.39 | 23552 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 4.966 | 1.36% | 2483.12 | 2483.12 | 2485.75 | 2480.21 | 2486.04 | 4.12 | 59.03 | 23296 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 2.423 | 0.67% | 2422.86 | 2422.86 | 2422.86 | 2422.86 | 2422.86 | 0.00 | 59.13 | 22784 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 1.253 | 0.34% | 125.33 | 125.18 | 126.99 | 124.32 | 127.34 | 1.04 | 2556.33 | 113664 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.872 | 0.24% | 43.59 | 41.85 | 62.10 | 26.77 | 62.34 | 16.44 | 96.03 | 256 | 256 |
| `determine_block_starts` | 10 | 0.868 | 0.24% | 86.84 | 87.00 | 87.69 | 85.31 | 87.76 | 0.80 | 97.67 | 227328 | 64 |
| `assign_combine_blocks_propagate` | 10 | 0.683 | 0.19% | 68.29 | 68.33 | 70.15 | 66.51 | 70.78 | 1.32 | 60.28 | 128 | 128 |
| `prefix_sum_propagate` | 10 | 0.386 | 0.11% | 38.59 | 38.65 | 39.59 | 37.45 | 39.69 | 0.74 | 2653.68 | 226816 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.083 | 0.02% | 8.31 | 8.28 | 8.78 | 7.81 | 8.80 | 0.37 | 2662.75 | 256 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.011 | 0.27 | 0.07 |
| D2D | 60 | 26.0153 | 1.562 | 26.03 | 17.47 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (87.7%), `spla_mxm_chunks_to_csr_kernel` (4.2%), `spla_mxm_merge_simple_kernel` (2.1%) account for **94.1%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=113664, LWS=256) avg delay 2556.3 us vs exec 125.3 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 96.0 us vs exec 43.6 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.38 (StdDev=16.4 us, Avg=43.6 us).
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=227328, LWS=64) avg delay 97.7 us vs exec 86.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 60.3 us vs exec 68.3 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=226816, LWS=256) avg delay 2653.7 us vs exec 38.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 2662.8 us vs exec 8.3 us.

## coAuthorsCiteseer/pair_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 310 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 675.712 ms / **67.571 ms**
- **Total GPU kernels time:** 355.064 ms (**52.55%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 1.612 ms (**0.24%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 855.094 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 311.145 | 87.63% | 31114.53 | 31108.41 | 31147.99 | 31078.80 | 31156.35 | 21.53 | 187.10 | 407296 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 15.379 | 4.33% | 1537.92 | 1536.64 | 1549.00 | 1529.11 | 1549.43 | 7.51 | 109.77 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 3 | 7.200 | 2.03% | 2399.90 | 2400.21 | 2403.49 | 2395.62 | 2403.85 | 4.12 | 59.47 | 23040 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 4.886 | 1.38% | 2443.20 | 2443.20 | 2446.32 | 2439.74 | 2446.67 | 4.90 | 57.84 | 23552 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 4.870 | 1.37% | 2435.03 | 2435.03 | 2449.07 | 2419.43 | 2450.62 | 22.06 | 59.01 | 23296 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 2.530 | 0.71% | 2530.26 | 2530.26 | 2530.26 | 2530.26 | 2530.26 | 0.00 | 58.94 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 2.479 | 0.70% | 2478.85 | 2478.85 | 2478.85 | 2478.85 | 2478.85 | 0.00 | 57.74 | 24064 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 2.364 | 0.67% | 2363.75 | 2363.75 | 2363.75 | 2363.75 | 2363.75 | 0.00 | 58.18 | 22784 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 1.257 | 0.35% | 125.68 | 125.68 | 127.06 | 123.85 | 127.34 | 1.09 | 2488.59 | 113664 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.892 | 0.25% | 44.62 | 43.25 | 63.97 | 27.76 | 66.25 | 16.68 | 95.63 | 256 | 256 |
| `determine_block_starts` | 10 | 0.882 | 0.25% | 88.19 | 87.81 | 92.13 | 85.68 | 94.22 | 2.38 | 99.12 | 227328 | 64 |
| `assign_combine_blocks_propagate` | 10 | 0.696 | 0.20% | 69.61 | 69.17 | 71.94 | 67.14 | 72.03 | 1.76 | 54.55 | 128 | 128 |
| `prefix_sum_propagate` | 10 | 0.397 | 0.11% | 39.67 | 39.66 | 41.14 | 37.97 | 41.35 | 1.07 | 2589.74 | 226816 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.087 | 0.02% | 8.66 | 8.75 | 9.51 | 7.81 | 9.84 | 0.61 | 2598.27 | 256 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.014 | 0.35 | 0.05 |
| D2D | 60 | 26.0153 | 1.598 | 26.64 | 17.07 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (87.6%), `spla_mxm_chunks_to_csr_kernel` (4.3%), `spla_mxm_merge_simple_kernel` (2.0%) account for **94.0%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=113664, LWS=256) avg delay 2488.6 us vs exec 125.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 95.6 us vs exec 44.6 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.37 (StdDev=16.7 us, Avg=44.6 us).
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=227328, LWS=64) avg delay 99.1 us vs exec 88.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 54.6 us vs exec 69.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=226816, LWS=256) avg delay 2589.7 us vs exec 39.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 2598.3 us vs exec 8.7 us.

## coAuthorsCiteseer/plus_times

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 310 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 541.746 ms / **54.175 ms**
- **Total GPU kernels time:** 318.881 ms (**58.86%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 1.658 ms (**0.31%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 705.183 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 290.584 | 91.13% | 29058.41 | 29062.50 | 29094.39 | 29022.55 | 29109.79 | 26.17 | 182.58 | 407296 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 13.233 | 4.15% | 1323.29 | 1326.02 | 1328.79 | 1312.81 | 1329.17 | 5.61 | 112.06 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 3 | 3.177 | 1.00% | 1059.06 | 1054.79 | 1067.92 | 1053.02 | 1069.38 | 8.98 | 59.03 | 23040 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 2.192 | 0.69% | 1096.01 | 1096.01 | 1098.34 | 1093.44 | 1098.59 | 3.65 | 59.19 | 23808 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 2.144 | 0.67% | 1072.13 | 1072.13 | 1080.67 | 1062.66 | 1081.61 | 13.41 | 58.78 | 23296 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 2.133 | 0.67% | 1066.41 | 1066.41 | 1070.39 | 1061.98 | 1070.83 | 6.26 | 58.22 | 23552 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 1.257 | 0.39% | 125.69 | 125.94 | 126.71 | 124.43 | 127.08 | 0.85 | 1124.73 | 113664 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 1.064 | 0.33% | 1063.96 | 1063.96 | 1063.96 | 1063.96 | 1063.96 | 0.00 | 60.75 | 22784 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.973 | 0.31% | 48.66 | 49.04 | 72.22 | 26.88 | 72.86 | 19.12 | 101.27 | 256 | 256 |
| `determine_block_starts` | 10 | 0.891 | 0.28% | 89.13 | 88.83 | 91.09 | 87.66 | 92.19 | 1.32 | 107.19 | 227328 | 64 |
| `assign_combine_blocks_propagate` | 10 | 0.747 | 0.23% | 74.74 | 76.07 | 77.87 | 67.76 | 78.91 | 3.24 | 55.19 | 128 | 128 |
| `prefix_sum_propagate` | 10 | 0.399 | 0.13% | 39.90 | 39.43 | 43.29 | 38.18 | 44.79 | 2.01 | 1226.21 | 226816 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.086 | 0.03% | 8.56 | 8.54 | 8.87 | 8.28 | 9.01 | 0.20 | 1235.13 | 256 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.012 | 0.30 | 0.06 |
| D2D | 60 | 26.0153 | 1.646 | 27.44 | 16.57 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (91.1%), `spla_mxm_chunks_to_csr_kernel` (4.1%), `spla_mxm_merge_simple_kernel` (1.0%) account for **96.3%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=113664, LWS=256) avg delay 1124.7 us vs exec 125.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 101.3 us vs exec 48.7 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.39 (StdDev=19.1 us, Avg=48.7 us).
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=227328, LWS=64) avg delay 107.2 us vs exec 89.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 55.2 us vs exec 74.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=226816, LWS=256) avg delay 1226.2 us vs exec 39.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1235.1 us vs exec 8.6 us.

## coPapersDBLP/lor_land

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 420 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 52332.870 ms / **5233.287 ms**
- **Total GPU kernels time:** 43134.122 ms (**82.42%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 1.979 ms (**0.00%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 202624.209 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 29425.764 | 68.22% | 2942576.36 | 2941679.71 | 2946818.43 | 2938727.97 | 2947204.11 | 2990.85 | 360.05 | 7622912 | 256 |
| `spla_mxm_merge_max_chunks_kernel` | 10 | 9032.609 | 20.94% | 903260.88 | 903357.99 | 903900.82 | 901548.96 | 904105.99 | 673.55 | 325975.22 | 13945088 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 881.886 | 2.04% | 88188.61 | 87998.67 | 89348.06 | 87674.53 | 89614.63 | 634.79 | 106.32 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 652.566 | 1.51% | 326283.02 | 326283.02 | 327280.52 | 325174.69 | 327391.35 | 1567.42 | 62.45 | 6252544 | 256 |
| `spla_mxm_merge_generalized_kernel` | 10 | 522.315 | 1.21% | 52231.53 | 52233.10 | 52301.53 | 52123.49 | 52308.49 | 58.48 | 1229197.75 | 275456 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 327.182 | 0.76% | 327182.14 | 327182.14 | 327182.14 | 327182.14 | 327182.14 | 0.00 | 77.96 | 6255872 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 326.511 | 0.76% | 326511.04 | 326511.04 | 326511.04 | 326511.04 | 326511.04 | 0.00 | 60.24 | 6239232 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 325.818 | 0.76% | 325818.18 | 325818.18 | 325818.18 | 325818.18 | 325818.18 | 0.00 | 64.87 | 6262784 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 325.585 | 0.75% | 325584.79 | 325584.79 | 325584.79 | 325584.79 | 325584.79 | 0.00 | 66.44 | 6249728 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 325.469 | 0.75% | 325468.80 | 325468.80 | 325468.80 | 325468.80 | 325468.80 | 0.00 | 66.65 | 6252288 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 325.419 | 0.75% | 325419.38 | 325419.38 | 325419.38 | 325419.38 | 325419.38 | 0.00 | 67.43 | 6262016 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 325.356 | 0.75% | 325356.30 | 325356.30 | 325356.30 | 325356.30 | 325356.30 | 0.00 | 73.78 | 6256640 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 325.306 | 0.75% | 325306.25 | 325306.25 | 325306.25 | 325306.25 | 325306.25 | 0.00 | 61.52 | 6251520 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 2.828 | 0.01% | 282.76 | 282.81 | 285.09 | 280.47 | 285.94 | 1.65 | 1281408.46 | 270336 | 256 |
| `determine_block_starts` | 10 | 1.845 | 0.00% | 184.49 | 184.37 | 185.43 | 183.70 | 185.83 | 0.63 | 115.69 | 540544 | 64 |
| `assign_combine_blocks_propagate` | 10 | 1.712 | 0.00% | 171.25 | 171.17 | 172.62 | 170.21 | 173.02 | 0.90 | 160.27 | 5504 | 128 |
| `assign_combine_blocks_propagate` | 10 | 1.266 | 0.00% | 126.59 | 125.60 | 133.56 | 122.71 | 136.51 | 3.97 | 165.51 | 17152 | 256 |
| `assign_combine_blocks_prescan` | 10 | 1.190 | 0.00% | 119.02 | 117.81 | 128.69 | 113.96 | 136.09 | 6.33 | 70.99 | 17152 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.901 | 0.00% | 90.12 | 88.88 | 95.53 | 88.70 | 100.31 | 3.60 | 55.08 | 5504 | 128 |
| `prefix_sum_propagate` | 10 | 0.724 | 0.00% | 72.38 | 72.29 | 72.79 | 71.93 | 72.81 | 0.29 | 1281627.81 | 540160 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.537 | 0.00% | 53.69 | 53.70 | 54.96 | 52.34 | 55.05 | 0.93 | 345.87 | 5632 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.445 | 0.00% | 44.54 | 44.50 | 45.57 | 43.18 | 45.78 | 0.78 | 137.74 | 128 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.360 | 0.00% | 17.98 | 17.84 | 20.73 | 15.36 | 20.78 | 2.04 | 246.50 | 256 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.321 | 0.00% | 32.08 | 32.11 | 32.51 | 31.67 | 32.60 | 0.31 | 314.94 | 5632 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.090 | 0.00% | 9.00 | 9.01 | 9.65 | 8.28 | 9.74 | 0.54 | 1281663.45 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.078 | 0.00% | 7.84 | 7.84 | 7.97 | 7.71 | 8.02 | 0.09 | 1281652.26 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.038 | 0.00% | 3.84 | 3.85 | 4.12 | 3.59 | 4.17 | 0.19 | 1281642.69 | 1024 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.022 | 0.55 | 0.03 |
| D2D | 60 | 61.8543 | 1.958 | 32.63 | 33.13 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_generalized_kernel` | 512 | 32 | 30304 | 0 |
| `spla_mxm_merge_max_chunks_kernel` | 512 | 32 | 19776 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (68.2%), `spla_mxm_merge_max_chunks_kernel` (20.9%), `spla_mxm_chunks_to_csr_kernel` (2.0%) account for **91.2%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_max_chunks_kernel` (GWS=13945088, LWS=256) avg delay 325975.2 us vs exec 903260.9 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_generalized_kernel` (GWS=275456, LWS=256) avg delay 1229197.7 us vs exec 52231.5 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=270336, LWS=256) avg delay 1281408.5 us vs exec 282.8 us.
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=540544, LWS=64) avg delay 115.7 us vs exec 184.5 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=5504, LWS=128) avg delay 160.3 us vs exec 171.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=17152, LWS=256) avg delay 165.5 us vs exec 126.6 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=17152, LWS=256) avg delay 71.0 us vs exec 119.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=5504, LWS=128) avg delay 55.1 us vs exec 90.1 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=540160, LWS=256) avg delay 1281627.8 us vs exec 72.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=5632, LWS=256) avg delay 345.9 us vs exec 53.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 137.7 us vs exec 44.5 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 246.5 us vs exec 18.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=5632, LWS=256) avg delay 314.9 us vs exec 32.1 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=768, LWS=256) avg delay 1281663.4 us vs exec 9.0 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1281652.3 us vs exec 7.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1024, LWS=256) avg delay 1281642.7 us vs exec 3.8 us.

## coPapersDBLP/min_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 420 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 52060.410 ms / **5206.041 ms**
- **Total GPU kernels time:** 42921.153 ms (**82.44%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 1.908 ms (**0.00%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 200683.929 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 29376.102 | 68.44% | 2937610.24 | 2936588.12 | 2940848.48 | 2935344.69 | 2941331.72 | 2185.97 | 369.12 | 7622912 | 256 |
| `spla_mxm_merge_max_chunks_kernel` | 10 | 8880.412 | 20.69% | 888041.17 | 887840.16 | 888971.47 | 887341.72 | 889617.03 | 602.85 | 323363.22 | 13945088 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 882.337 | 2.06% | 88233.67 | 88021.56 | 89603.25 | 87638.07 | 89774.79 | 733.70 | 104.68 | 24576 | 256 |
| `spla_mxm_merge_generalized_kernel` | 10 | 536.904 | 1.25% | 53690.40 | 53700.29 | 53748.40 | 53614.17 | 53758.33 | 42.90 | 1211364.59 | 275456 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 324.840 | 0.76% | 324839.58 | 324839.58 | 324839.58 | 324839.58 | 324839.58 | 0.00 | 66.20 | 6247680 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 324.452 | 0.76% | 324452.34 | 324452.34 | 324452.34 | 324452.34 | 324452.34 | 0.00 | 75.68 | 6239488 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 323.331 | 0.75% | 323330.83 | 323330.83 | 323330.83 | 323330.83 | 323330.83 | 0.00 | 82.58 | 6255872 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 323.325 | 0.75% | 323325.05 | 323325.05 | 323325.05 | 323325.05 | 323325.05 | 0.00 | 60.63 | 6260736 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 323.170 | 0.75% | 323169.95 | 323169.95 | 323169.95 | 323169.95 | 323169.95 | 0.00 | 55.85 | 6254080 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 323.016 | 0.75% | 323015.68 | 323015.68 | 323015.68 | 323015.68 | 323015.68 | 0.00 | 65.32 | 6260224 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 322.859 | 0.75% | 322859.11 | 322859.11 | 322859.11 | 322859.11 | 322859.11 | 0.00 | 67.46 | 6252544 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 322.798 | 0.75% | 322798.12 | 322798.12 | 322798.12 | 322798.12 | 322798.12 | 0.00 | 66.43 | 6245120 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 322.743 | 0.75% | 322743.49 | 322743.49 | 322743.49 | 322743.49 | 322743.49 | 0.00 | 62.41 | 6254848 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 322.564 | 0.75% | 322563.54 | 322563.54 | 322563.54 | 322563.54 | 322563.54 | 0.00 | 76.23 | 6257920 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 2.807 | 0.01% | 280.65 | 280.60 | 282.34 | 278.85 | 282.76 | 1.30 | 1265015.54 | 270336 | 256 |
| `determine_block_starts` | 10 | 1.861 | 0.00% | 186.12 | 185.88 | 187.45 | 185.10 | 187.97 | 0.87 | 120.31 | 540544 | 64 |
| `assign_combine_blocks_propagate` | 10 | 1.728 | 0.00% | 172.76 | 170.57 | 182.43 | 169.79 | 183.91 | 5.09 | 164.53 | 5504 | 128 |
| `assign_combine_blocks_propagate` | 10 | 1.253 | 0.00% | 125.34 | 125.23 | 126.05 | 124.74 | 126.09 | 0.52 | 165.33 | 17152 | 256 |
| `assign_combine_blocks_prescan` | 10 | 1.176 | 0.00% | 117.61 | 115.94 | 124.83 | 114.48 | 130.10 | 4.57 | 69.90 | 17152 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.903 | 0.00% | 90.33 | 89.06 | 96.31 | 88.70 | 101.09 | 3.81 | 55.48 | 5504 | 128 |
| `prefix_sum_propagate` | 10 | 0.719 | 0.00% | 71.94 | 71.82 | 72.48 | 71.41 | 72.50 | 0.36 | 1265254.63 | 540160 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.537 | 0.00% | 53.73 | 53.91 | 54.50 | 53.02 | 54.69 | 0.58 | 354.44 | 5632 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.447 | 0.00% | 44.69 | 44.53 | 45.50 | 44.11 | 45.83 | 0.56 | 140.00 | 128 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.360 | 0.00% | 18.02 | 17.99 | 20.47 | 15.16 | 20.47 | 2.14 | 251.24 | 256 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.312 | 0.00% | 31.20 | 31.07 | 31.72 | 30.89 | 31.98 | 0.34 | 324.45 | 5632 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.085 | 0.00% | 8.45 | 8.44 | 8.89 | 7.97 | 8.96 | 0.32 | 1265292.15 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.078 | 0.00% | 7.82 | 7.79 | 8.37 | 7.45 | 8.49 | 0.33 | 1265280.87 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.034 | 0.00% | 3.40 | 3.38 | 3.78 | 3.12 | 3.80 | 0.23 | 1265270.74 | 1024 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.019 | 0.49 | 0.04 |
| D2D | 60 | 61.8543 | 1.888 | 31.47 | 34.34 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_generalized_kernel` | 512 | 32 | 30304 | 0 |
| `spla_mxm_merge_max_chunks_kernel` | 512 | 32 | 19776 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (68.4%), `spla_mxm_merge_max_chunks_kernel` (20.7%), `spla_mxm_chunks_to_csr_kernel` (2.1%) account for **91.2%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_max_chunks_kernel` (GWS=13945088, LWS=256) avg delay 323363.2 us vs exec 888041.2 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_generalized_kernel` (GWS=275456, LWS=256) avg delay 1211364.6 us vs exec 53690.4 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=270336, LWS=256) avg delay 1265015.5 us vs exec 280.7 us.
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=540544, LWS=64) avg delay 120.3 us vs exec 186.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=5504, LWS=128) avg delay 164.5 us vs exec 172.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=17152, LWS=256) avg delay 165.3 us vs exec 125.3 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=17152, LWS=256) avg delay 69.9 us vs exec 117.6 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=5504, LWS=128) avg delay 55.5 us vs exec 90.3 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=540160, LWS=256) avg delay 1265254.6 us vs exec 71.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=5632, LWS=256) avg delay 354.4 us vs exec 53.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 140.0 us vs exec 44.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 251.2 us vs exec 18.0 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=5632, LWS=256) avg delay 324.5 us vs exec 31.2 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=768, LWS=256) avg delay 1265292.1 us vs exec 8.5 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1265280.9 us vs exec 7.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1024, LWS=256) avg delay 1265270.7 us vs exec 3.4 us.

## coPapersDBLP/pair_min

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 420 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 61859.206 ms / **6185.921 ms**
- **Total GPU kernels time:** 51631.775 ms (**83.47%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 2.040 ms (**0.00%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 270580.622 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 32541.244 | 63.03% | 3254124.41 | 3254114.84 | 3256914.59 | 3251133.28 | 3257112.66 | 2131.03 | 351.47 | 7622912 | 256 |
| `spla_mxm_merge_max_chunks_kernel` | 10 | 9455.584 | 18.31% | 945558.37 | 945589.71 | 946104.24 | 945140.99 | 946419.95 | 380.56 | 754364.63 | 13945088 | 256 |
| `spla_mxm_merge_generalized_kernel` | 10 | 1088.742 | 2.11% | 108874.24 | 108750.34 | 109428.92 | 108719.79 | 109894.53 | 360.78 | 1699884.31 | 275456 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 990.713 | 1.92% | 99071.31 | 99046.59 | 99544.10 | 98669.48 | 99858.70 | 316.54 | 100.15 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 755.995 | 1.46% | 755994.69 | 755994.69 | 755994.69 | 755994.69 | 755994.69 | 0.00 | 61.52 | 6262784 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 755.126 | 1.46% | 755126.46 | 755126.46 | 755126.46 | 755126.46 | 755126.46 | 0.00 | 71.71 | 6255360 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 754.671 | 1.46% | 754671.35 | 754671.35 | 754671.35 | 754671.35 | 754671.35 | 0.00 | 65.74 | 6247936 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 754.670 | 1.46% | 754669.58 | 754669.58 | 754669.58 | 754669.58 | 754669.58 | 0.00 | 63.34 | 6251008 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 754.630 | 1.46% | 754629.64 | 754629.64 | 754629.64 | 754629.64 | 754629.64 | 0.00 | 64.36 | 6266368 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 754.623 | 1.46% | 754622.86 | 754622.86 | 754622.86 | 754622.86 | 754622.86 | 0.00 | 60.71 | 6245376 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 754.181 | 1.46% | 754181.30 | 754181.30 | 754181.30 | 754181.30 | 754181.30 | 0.00 | 62.41 | 6242816 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 753.793 | 1.46% | 753792.97 | 753792.97 | 753792.97 | 753792.97 | 753792.97 | 0.00 | 65.43 | 6261760 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 753.308 | 1.46% | 753308.07 | 753308.07 | 753308.07 | 753308.07 | 753308.07 | 0.00 | 67.77 | 6236416 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 752.256 | 1.46% | 752255.99 | 752255.99 | 752255.99 | 752255.99 | 752255.99 | 0.00 | 46.75 | 6237952 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 2.813 | 0.01% | 281.33 | 281.61 | 285.44 | 277.39 | 286.56 | 2.86 | 1808757.36 | 270336 | 256 |
| `determine_block_starts` | 10 | 1.867 | 0.00% | 186.68 | 186.93 | 187.22 | 185.26 | 187.29 | 0.65 | 110.63 | 540544 | 64 |
| `assign_combine_blocks_propagate` | 10 | 1.702 | 0.00% | 170.19 | 170.36 | 171.12 | 169.01 | 171.15 | 0.81 | 160.03 | 5504 | 128 |
| `assign_combine_blocks_propagate` | 10 | 1.249 | 0.00% | 124.92 | 124.24 | 127.35 | 123.54 | 128.12 | 1.44 | 152.36 | 17152 | 256 |
| `assign_combine_blocks_prescan` | 10 | 1.151 | 0.00% | 115.10 | 114.95 | 117.05 | 113.59 | 117.45 | 1.18 | 64.40 | 17152 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.883 | 0.00% | 88.28 | 88.36 | 88.75 | 87.39 | 88.75 | 0.45 | 54.74 | 5504 | 128 |
| `prefix_sum_propagate` | 10 | 0.727 | 0.00% | 72.68 | 72.58 | 73.38 | 72.08 | 73.59 | 0.47 | 1808976.46 | 540160 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.538 | 0.00% | 53.79 | 53.70 | 54.54 | 53.07 | 54.63 | 0.50 | 346.99 | 5632 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.444 | 0.00% | 44.43 | 44.32 | 45.27 | 43.12 | 45.57 | 0.64 | 135.61 | 128 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.351 | 0.00% | 17.56 | 17.76 | 19.66 | 15.31 | 20.05 | 1.86 | 241.97 | 256 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.307 | 0.00% | 30.70 | 30.78 | 31.10 | 30.31 | 31.14 | 0.29 | 318.23 | 5632 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.086 | 0.00% | 8.60 | 8.52 | 9.36 | 8.18 | 9.69 | 0.44 | 1809011.62 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.081 | 0.00% | 8.12 | 7.89 | 8.94 | 7.71 | 9.22 | 0.50 | 1809000.99 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.039 | 0.00% | 3.92 | 3.80 | 4.61 | 3.18 | 4.84 | 0.47 | 1808991.57 | 1024 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.024 | 0.61 | 0.03 |
| D2D | 60 | 61.8543 | 2.016 | 33.60 | 32.17 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_generalized_kernel` | 512 | 32 | 37696 | 0 |
| `spla_mxm_merge_max_chunks_kernel` | 512 | 32 | 26176 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (63.0%), `spla_mxm_merge_max_chunks_kernel` (18.3%), `spla_mxm_merge_generalized_kernel` (2.1%) account for **83.4%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_max_chunks_kernel` (GWS=13945088, LWS=256) avg delay 754364.6 us vs exec 945558.4 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_generalized_kernel` (GWS=275456, LWS=256) avg delay 1699884.3 us vs exec 108874.2 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=270336, LWS=256) avg delay 1808757.4 us vs exec 281.3 us.
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=540544, LWS=64) avg delay 110.6 us vs exec 186.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=5504, LWS=128) avg delay 160.0 us vs exec 170.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=17152, LWS=256) avg delay 152.4 us vs exec 124.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=17152, LWS=256) avg delay 64.4 us vs exec 115.1 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=5504, LWS=128) avg delay 54.7 us vs exec 88.3 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=540160, LWS=256) avg delay 1808976.5 us vs exec 72.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=5632, LWS=256) avg delay 347.0 us vs exec 53.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 135.6 us vs exec 44.4 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 242.0 us vs exec 17.6 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=5632, LWS=256) avg delay 318.2 us vs exec 30.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=768, LWS=256) avg delay 1809011.6 us vs exec 8.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1809001.0 us vs exec 8.1 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1024, LWS=256) avg delay 1808991.6 us vs exec 3.9 us.

## coPapersDBLP/pair_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 420 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 60419.426 ms / **6041.943 ms**
- **Total GPU kernels time:** 50257.950 ms (**83.18%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 2.011 ms (**0.00%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 264268.639 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 31555.599 | 62.79% | 3155559.93 | 3155671.67 | 3159899.40 | 3151397.76 | 3160028.07 | 2947.56 | 339.63 | 7622912 | 256 |
| `spla_mxm_merge_max_chunks_kernel` | 10 | 9216.820 | 18.34% | 921681.99 | 921913.23 | 922322.06 | 920260.68 | 922337.55 | 756.67 | 741558.24 | 13945088 | 256 |
| `spla_mxm_merge_generalized_kernel` | 10 | 1070.933 | 2.13% | 107093.29 | 106661.12 | 107801.39 | 106599.48 | 107802.45 | 581.74 | 1663201.57 | 275456 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 987.222 | 1.96% | 98722.18 | 98658.23 | 99298.21 | 98316.56 | 99594.32 | 360.88 | 98.61 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 743.959 | 1.48% | 743959.27 | 743959.27 | 743959.27 | 743959.27 | 743959.27 | 0.00 | 64.48 | 6270464 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 742.754 | 1.48% | 742754.22 | 742754.22 | 742754.22 | 742754.22 | 742754.22 | 0.00 | 69.53 | 6252288 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 742.504 | 1.48% | 742504.17 | 742504.17 | 742504.17 | 742504.17 | 742504.17 | 0.00 | 78.80 | 6258176 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 741.774 | 1.48% | 741774.48 | 741774.48 | 741774.48 | 741774.48 | 741774.48 | 0.00 | 61.52 | 6246912 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 741.587 | 1.48% | 741587.03 | 741587.03 | 741587.03 | 741587.03 | 741587.03 | 0.00 | 64.81 | 6248704 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 741.058 | 1.47% | 741057.92 | 741057.92 | 741057.92 | 741057.92 | 741057.92 | 0.00 | 51.77 | 6253568 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 740.979 | 1.47% | 740979.38 | 740979.38 | 740979.38 | 740979.38 | 740979.38 | 0.00 | 65.87 | 6254336 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 740.883 | 1.47% | 740882.97 | 740882.97 | 740882.97 | 740882.97 | 740882.97 | 0.00 | 66.93 | 6253056 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 740.673 | 1.47% | 740672.71 | 740672.71 | 740672.71 | 740672.71 | 740672.71 | 0.00 | 59.97 | 6249472 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 738.965 | 1.47% | 738964.69 | 738964.69 | 738964.69 | 738964.69 | 738964.69 | 0.00 | 62.52 | 6237952 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 2.817 | 0.01% | 281.70 | 281.35 | 285.03 | 279.22 | 286.20 | 2.07 | 1770294.87 | 270336 | 256 |
| `determine_block_starts` | 10 | 1.872 | 0.00% | 187.21 | 186.98 | 189.07 | 185.68 | 189.11 | 1.12 | 109.53 | 540544 | 64 |
| `assign_combine_blocks_propagate` | 10 | 1.709 | 0.00% | 170.91 | 171.02 | 171.72 | 169.84 | 171.77 | 0.76 | 160.12 | 5504 | 128 |
| `assign_combine_blocks_propagate` | 10 | 1.243 | 0.00% | 124.32 | 124.01 | 125.87 | 122.97 | 126.46 | 1.06 | 154.50 | 17152 | 256 |
| `assign_combine_blocks_prescan` | 10 | 1.149 | 0.00% | 114.91 | 114.87 | 117.42 | 112.24 | 117.45 | 1.97 | 64.04 | 17152 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.881 | 0.00% | 88.15 | 88.18 | 88.57 | 87.24 | 88.64 | 0.40 | 55.02 | 5504 | 128 |
| `prefix_sum_propagate` | 10 | 0.716 | 0.00% | 71.58 | 71.61 | 72.09 | 70.99 | 72.39 | 0.38 | 1770513.33 | 540160 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.533 | 0.00% | 53.34 | 53.46 | 53.94 | 52.13 | 54.01 | 0.58 | 348.75 | 5632 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.442 | 0.00% | 44.22 | 44.35 | 44.67 | 43.38 | 44.74 | 0.39 | 135.81 | 128 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.350 | 0.00% | 17.50 | 17.42 | 19.72 | 15.31 | 20.26 | 1.89 | 243.98 | 256 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.316 | 0.00% | 31.61 | 31.61 | 32.06 | 31.20 | 32.13 | 0.30 | 318.74 | 5632 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.086 | 0.00% | 8.61 | 8.52 | 9.34 | 8.23 | 9.48 | 0.41 | 1770548.79 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.080 | 0.00% | 7.96 | 7.81 | 8.67 | 7.55 | 8.91 | 0.45 | 1770537.57 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.044 | 0.00% | 4.37 | 4.40 | 4.82 | 3.75 | 4.89 | 0.34 | 1770528.51 | 1024 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.025 | 0.64 | 0.03 |
| D2D | 60 | 61.8543 | 1.985 | 33.09 | 32.67 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_generalized_kernel` | 512 | 32 | 37696 | 0 |
| `spla_mxm_merge_max_chunks_kernel` | 512 | 32 | 26176 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (62.8%), `spla_mxm_merge_max_chunks_kernel` (18.3%), `spla_mxm_merge_generalized_kernel` (2.1%) account for **83.3%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_max_chunks_kernel` (GWS=13945088, LWS=256) avg delay 741558.2 us vs exec 921682.0 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_generalized_kernel` (GWS=275456, LWS=256) avg delay 1663201.6 us vs exec 107093.3 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=270336, LWS=256) avg delay 1770294.9 us vs exec 281.7 us.
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=540544, LWS=64) avg delay 109.5 us vs exec 187.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=5504, LWS=128) avg delay 160.1 us vs exec 170.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=17152, LWS=256) avg delay 154.5 us vs exec 124.3 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=17152, LWS=256) avg delay 64.0 us vs exec 114.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=5504, LWS=128) avg delay 55.0 us vs exec 88.1 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=540160, LWS=256) avg delay 1770513.3 us vs exec 71.6 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=5632, LWS=256) avg delay 348.7 us vs exec 53.3 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 135.8 us vs exec 44.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 244.0 us vs exec 17.5 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=5632, LWS=256) avg delay 318.7 us vs exec 31.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=768, LWS=256) avg delay 1770548.8 us vs exec 8.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1770537.6 us vs exec 8.0 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1024, LWS=256) avg delay 1770528.5 us vs exec 4.4 us.

## coPapersDBLP/plus_times

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 420 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 52166.863 ms / **5216.686 ms**
- **Total GPU kernels time:** 43010.853 ms (**82.45%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 2.006 ms (**0.00%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 201008.496 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 29454.061 | 68.48% | 2945406.13 | 2944665.29 | 2948894.77 | 2942265.21 | 2949991.41 | 2343.75 | 358.39 | 7622912 | 256 |
| `spla_mxm_merge_max_chunks_kernel` | 10 | 8885.856 | 20.66% | 888585.64 | 888682.92 | 889508.28 | 887235.31 | 889883.70 | 773.73 | 324188.33 | 13945088 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 879.115 | 2.04% | 87911.50 | 87786.41 | 88684.09 | 87527.92 | 89233.96 | 497.80 | 103.63 | 24576 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 649.441 | 1.51% | 324720.60 | 324720.60 | 324880.93 | 324542.45 | 324898.75 | 251.94 | 63.20 | 6254848 | 256 |
| `spla_mxm_merge_simple_kernel` | 2 | 648.844 | 1.51% | 324422.21 | 324422.21 | 325259.61 | 323491.77 | 325352.66 | 1315.85 | 62.51 | 6260736 | 256 |
| `spla_mxm_merge_generalized_kernel` | 10 | 538.096 | 1.25% | 53809.58 | 53656.77 | 54629.61 | 53557.60 | 55388.96 | 557.06 | 1212734.76 | 275456 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 325.596 | 0.76% | 325595.73 | 325595.73 | 325595.73 | 325595.73 | 325595.73 | 0.00 | 63.96 | 6271232 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 324.722 | 0.75% | 324722.34 | 324722.34 | 324722.34 | 324722.34 | 324722.34 | 0.00 | 62.84 | 6250752 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 323.758 | 0.75% | 323758.07 | 323758.07 | 323758.07 | 323758.07 | 323758.07 | 0.00 | 69.37 | 6265344 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 323.516 | 0.75% | 323515.89 | 323515.89 | 323515.89 | 323515.89 | 323515.89 | 0.00 | 62.28 | 6268928 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 322.878 | 0.75% | 322877.71 | 322877.71 | 322877.71 | 322877.71 | 322877.71 | 0.00 | 67.51 | 6252544 | 256 |
| `spla_mxm_merge_simple_kernel` | 1 | 322.710 | 0.75% | 322709.64 | 322709.64 | 322709.64 | 322709.64 | 322709.64 | 0.00 | 63.71 | 6245888 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 2.818 | 0.01% | 281.81 | 282.03 | 284.68 | 278.18 | 284.84 | 2.43 | 1266494.66 | 270336 | 256 |
| `determine_block_starts` | 10 | 1.847 | 0.00% | 184.67 | 184.74 | 185.91 | 183.12 | 186.09 | 0.91 | 128.74 | 540544 | 64 |
| `assign_combine_blocks_propagate` | 10 | 1.699 | 0.00% | 169.88 | 169.92 | 170.73 | 168.80 | 170.99 | 0.60 | 163.49 | 5504 | 128 |
| `assign_combine_blocks_propagate` | 10 | 1.247 | 0.00% | 124.73 | 124.82 | 125.76 | 123.75 | 125.78 | 0.70 | 152.35 | 17152 | 256 |
| `assign_combine_blocks_prescan` | 10 | 1.176 | 0.00% | 117.62 | 115.91 | 125.57 | 114.64 | 131.41 | 4.98 | 66.08 | 17152 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.887 | 0.00% | 88.68 | 88.80 | 89.34 | 87.86 | 89.48 | 0.50 | 56.11 | 5504 | 128 |
| `prefix_sum_propagate` | 10 | 0.722 | 0.00% | 72.16 | 72.16 | 72.61 | 71.67 | 72.71 | 0.36 | 1266736.26 | 540160 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.543 | 0.00% | 54.29 | 54.19 | 55.26 | 53.65 | 55.47 | 0.59 | 346.65 | 5632 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.445 | 0.00% | 44.54 | 44.63 | 45.06 | 43.85 | 45.10 | 0.45 | 139.33 | 128 | 128 |
| `assign_combine_blocks_propagate` | 20 | 0.355 | 0.00% | 17.76 | 17.39 | 20.22 | 15.10 | 20.52 | 2.10 | 243.21 | 256 | 256 |
| `assign_combine_blocks_prescan` | 10 | 0.319 | 0.00% | 31.93 | 31.95 | 32.49 | 31.04 | 32.60 | 0.47 | 318.50 | 5632 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.087 | 0.00% | 8.72 | 8.78 | 9.33 | 8.12 | 9.38 | 0.41 | 1266772.62 | 768 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.078 | 0.00% | 7.81 | 7.81 | 8.05 | 7.60 | 8.07 | 0.18 | 1266760.88 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.036 | 0.00% | 3.59 | 3.51 | 3.93 | 3.23 | 3.96 | 0.27 | 1266751.63 | 1024 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.030 | 0.76 | 0.03 |
| D2D | 60 | 61.8543 | 1.976 | 32.93 | 32.83 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_prescan` | 512 | 32 | 19040 | 0 |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_generalized_kernel` | 512 | 32 | 30304 | 0 |
| `spla_mxm_merge_max_chunks_kernel` | 512 | 32 | 19776 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (68.5%), `spla_mxm_merge_max_chunks_kernel` (20.7%), `spla_mxm_chunks_to_csr_kernel` (2.0%) account for **91.2%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_max_chunks_kernel` (GWS=13945088, LWS=256) avg delay 324188.3 us vs exec 888585.6 us.
- **High Launch/Queue Delay (>30% exec):** `spla_mxm_merge_generalized_kernel` (GWS=275456, LWS=256) avg delay 1212734.8 us vs exec 53809.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=270336, LWS=256) avg delay 1266494.7 us vs exec 281.8 us.
- **High Launch/Queue Delay (>30% exec):** `determine_block_starts` (GWS=540544, LWS=64) avg delay 128.7 us vs exec 184.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=5504, LWS=128) avg delay 163.5 us vs exec 169.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=17152, LWS=256) avg delay 152.4 us vs exec 124.7 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=17152, LWS=256) avg delay 66.1 us vs exec 117.6 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=5504, LWS=128) avg delay 56.1 us vs exec 88.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=540160, LWS=256) avg delay 1266736.3 us vs exec 72.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=5632, LWS=256) avg delay 346.6 us vs exec 54.3 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 139.3 us vs exec 44.5 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 243.2 us vs exec 17.8 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_prescan` (GWS=5632, LWS=256) avg delay 318.5 us vs exec 31.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=768, LWS=256) avg delay 1266772.6 us vs exec 8.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1266760.9 us vs exec 7.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1024, LWS=256) avg delay 1266751.6 us vs exec 3.6 us.

## roadNet-CA/lor_land

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 330 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 636.794 ms / **63.679 ms**
- **Total GPU kernels time:** 387.998 ms (**60.93%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 7.166 ms (**1.13%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 951.804 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 349.097 | 89.97% | 34909.73 | 34917.89 | 34976.81 | 34820.68 | 34993.85 | 53.37 | 1447.40 | 1383424 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 14.777 | 3.81% | 1477.66 | 1475.29 | 1491.67 | 1465.36 | 1492.39 | 9.52 | 289.59 | 24576 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 10.167 | 2.62% | 1016.73 | 1018.83 | 1022.45 | 1008.02 | 1023.44 | 4.97 | 463.07 | 985856 | 256 |
| `determine_block_starts` | 10 | 7.180 | 1.85% | 718.02 | 717.79 | 725.31 | 711.04 | 727.92 | 4.67 | 104.55 | 1971328 | 64 |
| `prefix_sum_propagate` | 10 | 2.969 | 0.77% | 296.90 | 296.67 | 298.29 | 295.16 | 298.38 | 1.21 | 1419.70 | 1971200 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 2.091 | 0.54% | 209.08 | 208.96 | 212.10 | 205.36 | 212.45 | 2.37 | 58.20 | 2816 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.833 | 0.21% | 41.64 | 41.02 | 55.91 | 28.33 | 56.41 | 13.03 | 178.40 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.675 | 0.17% | 67.47 | 67.71 | 69.11 | 65.16 | 69.11 | 1.49 | 56.19 | 128 | 128 |
| `prefix_sum_prescan_unroll` | 10 | 0.094 | 0.02% | 9.44 | 9.53 | 10.13 | 8.44 | 10.42 | 0.56 | 1484.00 | 2048 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.077 | 0.02% | 7.75 | 7.55 | 8.34 | 7.45 | 8.59 | 0.37 | 1473.45 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.037 | 0.01% | 3.70 | 3.65 | 4.17 | 3.38 | 4.43 | 0.28 | 1434.55 | 3584 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.010 | 0.25 | 0.08 |
| D2D | 60 | 225.5958 | 7.156 | 119.26 | 33.06 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (90.0%), `spla_mxm_chunks_to_csr_kernel` (3.8%), `prefix_sum_prescan_unroll` (2.6%) account for **96.4%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=985856, LWS=256) avg delay 463.1 us vs exec 1016.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1971200, LWS=256) avg delay 1419.7 us vs exec 296.9 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 178.4 us vs exec 41.6 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.31 (StdDev=13.0 us, Avg=41.6 us).
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 56.2 us vs exec 67.5 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=2048, LWS=256) avg delay 1484.0 us vs exec 9.4 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1473.5 us vs exec 7.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=3584, LWS=256) avg delay 1434.6 us vs exec 3.7 us.

## roadNet-CA/min_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 330 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 636.185 ms / **63.618 ms**
- **Total GPU kernels time:** 387.091 ms (**60.85%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 7.440 ms (**1.17%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 948.256 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 348.170 | 89.95% | 34816.96 | 34818.72 | 34870.10 | 34750.21 | 34882.92 | 42.88 | 1386.83 | 1383424 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 14.755 | 3.81% | 1475.48 | 1476.07 | 1491.12 | 1455.26 | 1496.72 | 11.99 | 288.47 | 24576 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 10.216 | 2.64% | 1021.61 | 1021.25 | 1033.36 | 1008.33 | 1035.21 | 8.19 | 464.54 | 985856 | 256 |
| `determine_block_starts` | 10 | 7.187 | 1.86% | 718.72 | 715.73 | 732.50 | 712.66 | 735.10 | 7.48 | 105.13 | 1971328 | 64 |
| `prefix_sum_propagate` | 10 | 2.982 | 0.77% | 298.16 | 297.81 | 299.69 | 296.98 | 299.69 | 1.01 | 1427.62 | 1971200 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 2.041 | 0.53% | 204.09 | 204.09 | 207.53 | 200.99 | 207.76 | 2.24 | 59.47 | 2816 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.843 | 0.22% | 42.17 | 40.91 | 57.03 | 28.49 | 57.03 | 13.26 | 186.75 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.687 | 0.18% | 68.66 | 68.83 | 70.59 | 66.30 | 70.99 | 1.46 | 60.17 | 128 | 128 |
| `prefix_sum_prescan_unroll` | 10 | 0.099 | 0.03% | 9.85 | 9.63 | 10.94 | 9.38 | 11.46 | 0.63 | 1490.67 | 2048 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.077 | 0.02% | 7.70 | 7.73 | 7.95 | 7.34 | 8.07 | 0.21 | 1480.68 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.035 | 0.01% | 3.51 | 3.46 | 3.73 | 3.33 | 3.75 | 0.17 | 1439.05 | 3584 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.011 | 0.28 | 0.07 |
| D2D | 60 | 225.5958 | 7.429 | 123.82 | 31.84 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (89.9%), `spla_mxm_chunks_to_csr_kernel` (3.8%), `prefix_sum_prescan_unroll` (2.6%) account for **96.4%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=985856, LWS=256) avg delay 464.5 us vs exec 1021.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1971200, LWS=256) avg delay 1427.6 us vs exec 298.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 186.7 us vs exec 42.2 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.31 (StdDev=13.3 us, Avg=42.2 us).
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 60.2 us vs exec 68.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=2048, LWS=256) avg delay 1490.7 us vs exec 9.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1480.7 us vs exec 7.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=3584, LWS=256) avg delay 1439.0 us vs exec 3.5 us.

## roadNet-CA/pair_min

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 330 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 784.618 ms / **78.462 ms**
- **Total GPU kernels time:** 431.905 ms (**55.05%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 7.284 ms (**0.93%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 1046.692 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 388.821 | 90.02% | 38882.05 | 38884.38 | 38899.78 | 38850.89 | 38901.56 | 16.59 | 1359.41 | 1383424 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 17.097 | 3.96% | 1709.66 | 1710.81 | 1719.74 | 1692.76 | 1720.47 | 8.94 | 303.83 | 24576 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 10.197 | 2.36% | 1019.66 | 1021.80 | 1039.46 | 1003.80 | 1044.43 | 13.58 | 646.68 | 985856 | 256 |
| `determine_block_starts` | 10 | 7.126 | 1.65% | 712.62 | 712.16 | 719.16 | 707.92 | 722.81 | 4.16 | 99.62 | 1971328 | 64 |
| `spla_mxm_merge_simple_kernel` | 10 | 3.914 | 0.91% | 391.40 | 392.00 | 393.66 | 386.51 | 394.27 | 2.16 | 59.63 | 2816 | 256 |
| `prefix_sum_propagate` | 10 | 3.002 | 0.70% | 300.20 | 300.18 | 300.85 | 299.43 | 300.99 | 0.45 | 1617.06 | 1971200 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.852 | 0.20% | 42.58 | 41.51 | 57.76 | 28.59 | 58.75 | 13.60 | 184.61 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.678 | 0.16% | 67.78 | 68.23 | 68.66 | 66.25 | 68.75 | 0.93 | 58.49 | 128 | 128 |
| `prefix_sum_prescan_unroll` | 10 | 0.104 | 0.02% | 10.41 | 10.39 | 11.00 | 9.84 | 11.09 | 0.41 | 1669.94 | 2048 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.079 | 0.02% | 7.86 | 7.86 | 8.24 | 7.55 | 8.33 | 0.26 | 1659.32 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.037 | 0.01% | 3.71 | 3.67 | 4.07 | 3.49 | 4.11 | 0.21 | 1629.51 | 3584 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.011 | 0.28 | 0.07 |
| D2D | 60 | 225.5958 | 7.273 | 121.21 | 32.53 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (90.0%), `spla_mxm_chunks_to_csr_kernel` (4.0%), `prefix_sum_prescan_unroll` (2.4%) account for **96.3%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=985856, LWS=256) avg delay 646.7 us vs exec 1019.7 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1971200, LWS=256) avg delay 1617.1 us vs exec 300.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 184.6 us vs exec 42.6 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.32 (StdDev=13.6 us, Avg=42.6 us).
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 58.5 us vs exec 67.8 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=2048, LWS=256) avg delay 1669.9 us vs exec 10.4 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1659.3 us vs exec 7.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=3584, LWS=256) avg delay 1629.5 us vs exec 3.7 us.

## roadNet-CA/pair_plus

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 330 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 768.157 ms / **76.816 ms**
- **Total GPU kernels time:** 417.771 ms (**54.39%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 6.960 ms (**0.91%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 1015.803 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 374.784 | 89.71% | 37478.39 | 37481.72 | 37508.94 | 37444.58 | 37511.14 | 23.08 | 1401.44 | 1383424 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 17.218 | 4.12% | 1721.80 | 1718.44 | 1743.74 | 1708.64 | 1748.38 | 12.03 | 283.74 | 24576 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 10.140 | 2.43% | 1014.00 | 1013.20 | 1025.11 | 1001.82 | 1031.30 | 7.36 | 615.63 | 985856 | 256 |
| `determine_block_starts` | 10 | 7.126 | 1.71% | 712.63 | 712.47 | 717.31 | 707.45 | 717.76 | 3.24 | 97.59 | 1971328 | 64 |
| `spla_mxm_merge_simple_kernel` | 10 | 3.776 | 0.90% | 377.63 | 377.60 | 380.27 | 374.89 | 380.36 | 1.87 | 59.54 | 2816 | 256 |
| `prefix_sum_propagate` | 10 | 3.022 | 0.72% | 302.16 | 302.00 | 303.10 | 301.20 | 303.12 | 0.65 | 1578.66 | 1971200 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.833 | 0.20% | 41.66 | 41.04 | 56.13 | 28.18 | 56.82 | 13.00 | 181.63 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.666 | 0.16% | 66.60 | 66.30 | 68.61 | 64.84 | 69.01 | 1.28 | 57.04 | 128 | 128 |
| `prefix_sum_prescan_unroll` | 10 | 0.094 | 0.02% | 9.42 | 9.53 | 10.09 | 8.75 | 10.47 | 0.51 | 1634.58 | 2048 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.076 | 0.02% | 7.62 | 7.63 | 7.79 | 7.45 | 7.81 | 0.13 | 1622.54 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.035 | 0.01% | 3.50 | 3.49 | 3.70 | 3.23 | 3.70 | 0.17 | 1594.07 | 3584 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.013 | 0.32 | 0.06 |
| D2D | 60 | 225.5958 | 6.947 | 115.79 | 34.05 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 30976 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 34880 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (89.7%), `spla_mxm_chunks_to_csr_kernel` (4.1%), `prefix_sum_prescan_unroll` (2.4%) account for **96.3%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=985856, LWS=256) avg delay 615.6 us vs exec 1014.0 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1971200, LWS=256) avg delay 1578.7 us vs exec 302.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 181.6 us vs exec 41.7 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.31 (StdDev=13.0 us, Avg=41.7 us).
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 57.0 us vs exec 66.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=2048, LWS=256) avg delay 1634.6 us vs exec 9.4 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1622.5 us vs exec 7.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=3584, LWS=256) avg delay 1594.1 us vs exec 3.5 us.

## roadNet-CA/plus_times

### 1. Environment
- **Platform:** Intel(R) OpenCL Graphics (OpenCL 3.0)
- **Device:** Intel(R) UHD Graphics (OpenCL 3.0 NEO)
- **Driver:** 23.43.027642
- **Compute Units / Clock:** 48 CUs @ 1200 MHz
- **Memory (Global / Local):** 13.98 GiB / 64.0 KiB
- **Iterations (Warmup / Measured):** 5 / 10
- **Event Integrity:** 330 events recorded, 0 skipped, 0 negative durations

### 2. Summary
- **Wall-clock time (total / per iter):** 634.829 ms / **63.483 ms**
- **Total GPU kernels time:** 384.789 ms (**60.61%** of wall-clock)
- **Total memory transfers (H2D+D2H+D2D):** 7.223 ms (**1.14%** of wall-clock)
- **Total queue overhead (`queue_delay + submit_delay`):** 940.571 ms

### 3. Kernels Breakdown
| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| `spla_mxm_compute_spgemm_part_kernel` | 10 | 345.947 | 89.91% | 34594.73 | 34608.18 | 34627.53 | 34527.97 | 34628.02 | 34.61 | 1366.07 | 1383424 | 256 |
| `spla_mxm_chunks_to_csr_kernel` | 10 | 14.722 | 3.83% | 1472.18 | 1470.36 | 1485.44 | 1460.05 | 1489.22 | 8.86 | 299.77 | 24576 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 10.152 | 2.64% | 1015.19 | 1014.19 | 1024.33 | 1009.11 | 1026.46 | 5.47 | 455.87 | 985856 | 256 |
| `determine_block_starts` | 10 | 7.221 | 1.88% | 722.05 | 720.49 | 729.63 | 718.23 | 732.19 | 4.47 | 106.69 | 1971328 | 64 |
| `prefix_sum_propagate` | 10 | 2.972 | 0.77% | 297.17 | 296.85 | 298.68 | 295.31 | 298.75 | 1.08 | 1412.60 | 1971200 | 256 |
| `spla_mxm_merge_simple_kernel` | 10 | 2.038 | 0.53% | 203.77 | 203.98 | 206.22 | 199.84 | 206.88 | 1.95 | 59.41 | 2816 | 256 |
| `assign_combine_blocks_propagate` | 20 | 0.847 | 0.22% | 42.34 | 41.64 | 56.62 | 28.12 | 58.80 | 13.56 | 170.99 | 256 | 256 |
| `assign_combine_blocks_propagate` | 10 | 0.679 | 0.18% | 67.94 | 68.36 | 68.93 | 66.20 | 68.96 | 1.00 | 56.34 | 128 | 128 |
| `prefix_sum_prescan_unroll` | 10 | 0.096 | 0.02% | 9.57 | 9.58 | 10.08 | 8.64 | 10.10 | 0.41 | 1474.97 | 2048 | 256 |
| `prefix_sum_prescan_unroll` | 10 | 0.079 | 0.02% | 7.89 | 7.76 | 8.46 | 7.60 | 8.64 | 0.34 | 1464.23 | 256 | 256 |
| `prefix_sum_propagate` | 10 | 0.038 | 0.01% | 3.76 | 3.78 | 3.96 | 3.54 | 3.96 | 0.13 | 1420.09 | 3584 | 256 |

### 4. Memory Transfers
| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |
| --- | ---: | ---: | ---: | ---: | ---: |
| H2D | 0 | 0.0000 | 0.000 | 0.00 | 0.00 |
| D2H | 40 | 0.0007 | 0.014 | 0.35 | 0.06 |
| D2D | 60 | 225.5958 | 7.209 | 120.15 | 32.81 |

### 5. Kernel Resources
| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |
| --- | ---: | ---: | ---: | ---: |
| `assign_combine_blocks_propagate` | 512 | 32 | 19040 | 0 |
| `determine_block_starts` | 512 | 32 | 0 | 0 |
| `prefix_sum_prescan_unroll` | 512 | 32 | 2112 | 0 |
| `prefix_sum_propagate` | 512 | 32 | 0 | 0 |
| `spla_mxm_chunks_to_csr_kernel` | 512 | 32 | 64 | 0 |
| `spla_mxm_compute_spgemm_part_kernel` | 512 | 32 | 23104 | 0 |
| `spla_mxm_merge_simple_kernel` | 512 | 32 | 30592 | 0 |

### 6. Automated Bottleneck Flags
- **Top-3 Heavy Kernels (>50% GPU time):** `spla_mxm_compute_spgemm_part_kernel` (89.9%), `spla_mxm_chunks_to_csr_kernel` (3.8%), `prefix_sum_prescan_unroll` (2.6%) account for **96.4%** of total GPU kernel time.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=985856, LWS=256) avg delay 455.9 us vs exec 1015.2 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=1971200, LWS=256) avg delay 1412.6 us vs exec 297.2 us.
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=256, LWS=256) avg delay 171.0 us vs exec 42.3 us.
- **High Timing Variance (StdDev/Avg > 0.15):** `assign_combine_blocks_propagate` (GWS=256) CV = 0.32 (StdDev=13.6 us, Avg=42.3 us).
- **High Launch/Queue Delay (>30% exec):** `assign_combine_blocks_propagate` (GWS=128, LWS=128) avg delay 56.3 us vs exec 67.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=2048, LWS=256) avg delay 1475.0 us vs exec 9.6 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_prescan_unroll` (GWS=256, LWS=256) avg delay 1464.2 us vs exec 7.9 us.
- **High Launch/Queue Delay (>30% exec):** `prefix_sum_propagate` (GWS=3584, LWS=256) avg delay 1420.1 us vs exec 3.8 us.
