# Host-Side `mxm` Phase Breakdown (`std::chrono::steady_clock`)

- **Semiring:** `plus_times`
- **Protocol:** 5 warmup + 1 measured iteration(s)

## Summary Table (per iteration, ms)

| Graph | Wall-Clock (ms) | GPU Kernels (ms) | Gap: Wall - GPU (ms) | Buffer Lifecycle (alloc+free) | Buffer Init (fill) | Sync & Readbacks (D2H+finish) | Host Logic & Dispatch (CPU+NDRange+copy) | Sum Host Phases (ms) | Pure Host (excl. Sync) (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| belgium_osm | 42.777 | 21.478 | 21.299 | 12.068 | 2.714 | 21.246 | 6.749 | 42.777 | 21.531 |
| coAuthorsCiteseer | 60.525 | 45.135 | 15.390 | 9.918 | 0.654 | 45.045 | 4.909 | 60.526 | 15.481 |
| roadNet-CA | 62.924 | 36.702 | 26.222 | 12.939 | 3.757 | 36.382 | 9.846 | 62.924 | 26.542 |
| amazon0302 | 72.861 | 56.901 | 15.960 | 9.500 | 0.704 | 56.996 | 5.660 | 72.860 | 15.864 |
| amazon-2008 | 453.670 | 381.647 | 72.023 | 43.660 | 1.407 | 381.680 | 26.922 | 453.669 | 71.989 |
| cit-Patents | 1092.331 | 914.809 | 177.522 | 123.308 | 0.643 | 914.600 | 53.780 | 1092.331 | 177.731 |
| coPapersDBLP | 12096.675 | 11592.345 | 504.330 | 382.075 | 1.917 | 11592.434 | 120.249 | 12096.675 | 504.241 |

## Detailed Sub-Phases & Gap Attribution (per iteration, ms)

| Graph | Alloc (ms) | Free (ms) | Fill (ms) | Blocking Readback (ms) | `clFinish` (ms) | `NDRange` Dispatch (ms) | Copy/Marker (ms) | CPU Logic (ms) | GPU Queue/Submit Delay (ms) | Gap (Wall - GPU) (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| belgium_osm | 11.931 | 0.137 | 2.714 | 20.497 | 0.749 | 5.219 | 0.979 | 0.551 | 8.965 | 21.299 |
| coAuthorsCiteseer | 9.835 | 0.083 | 0.654 | 43.274 | 1.771 | 1.495 | 0.347 | 3.067 | 7.196 | 15.390 |
| roadNet-CA | 12.770 | 0.169 | 3.757 | 34.655 | 1.727 | 4.983 | 1.304 | 3.559 | 12.665 | 26.222 |
| amazon0302 | 9.416 | 0.084 | 0.704 | 54.626 | 2.370 | 1.472 | 0.377 | 3.811 | 6.048 | 15.960 |
| amazon-2008 | 43.552 | 0.108 | 1.407 | 366.696 | 14.984 | 2.626 | 0.645 | 23.651 | 33.626 | 72.023 |
| cit-Patents | 123.078 | 0.230 | 0.643 | 877.061 | 37.539 | 1.246 | 0.447 | 52.087 | 766.394 | 177.522 |
| coPapersDBLP | 381.899 | 0.176 | 1.917 | 11364.286 | 228.148 | 3.333 | 0.759 | 116.157 | 38369.183 | 504.330 |
