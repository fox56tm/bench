# SpGEMM Benchmark (`GALATIC` CUDA vs `spla` OpenCL vs `SuiteSparse:GraphBLAS` CPU)

## Prerequisites (Must Be Installed on Machine)
- **SuiteSparse:GraphBLAS** (v10+ preferred; headers `GraphBLAS.h` and `libgraphblas.so` in standard paths, `$CONDA_PREFIX`, `pkg-config`, or via `GRAPHBLAS_DIR` / `GRAPHBLAS_INC` + `GRAPHBLAS_LIB`)
- **CUDA Toolkit** (`nvcc`, `nvidia-smi`), **OpenCL** runtime/ICD, **CMake**, **g++**, **git**, **wget**, **python3**

## Auto-Downloaded on First Run
- `GALATIC/` (`https://github.com/richardlett/GALATIC.git`)
- `spla/` (`https://github.com/fox56tm/spla.git`, branch `mxm-opencl`)
- `matrices/` — 7 SuiteSparse `.mtx` graphs (`amazon-2008`, `amazon0302`, `roadNet-CA`, `coAuthorsCiteseer`, `belgium_osm`, `cit-Patents`, `coPapersDBLP`) via `wget`

## Quick Start
```bash
git clone https://github.com/fox56tm/bench.git
cd bench
./run_galatic_colab.sh
```

## Parameters (CLI Flags / Env Vars)
- `--graphs "..."` / `GRAPHS` — graph names or `.mtx` paths (default: all 7 SuiteSparse graphs)
- `--semirings "..."` / `SEMIRINGS` — default: `"plus_times min_plus lor_land pair_min pair_plus"`
- `--warmup N` / `WARMUP` — warmup iterations (default: `5`)
- `--niters N` / `NITERS` — timed iterations (default: `30`)
- `--verify-each-iter 0|1` / `VERIFY_EACH_ITER` — check `nnz`, `checksum`, `hash` on every iteration (default: `1`)
- `--skip-download` / `SKIP_DOWNLOAD=1` — do not download missing matrices

**Resume / Error Handling** (resumable by default, `RESUME=1`):
- Re-running `./run_galatic_colab.sh` skips already completed `(graph, semiring, backend)` runs and retries only failed/missing ones.
- `--fresh` / `RESUME=0` — wipe previous CSVs and run from scratch
- `--from-graph NAME` / `--from-semiring SR` — start from a specific graph/semiring
- `--stop-on-error` / `STOP_ON_ERROR=1` — stop on first failure

**GPU Tile Parameters** (applied identically to both `GALATIC` and `spla`, default `256, 1, 2, 4, 2, 16, 256, 8`):
- `--threads N` (`THREADS=256`)
- `--blocks-per-mp N` (`BLOCKS_PER_MP=1`)
- `--nnz-per-thread N` (`NNZ_PER_THREAD=2`)
- `--input-per-thread N` (`INPUT_PER_THREAD=4`)
- `--retain-per-thread N` (`RETAIN_PER_THREAD=2`)
- `--max-chunks N` (`MAX_CHUNKS=16`)
- `--max-chunks-gen N` (`MAX_CHUNKS_GEN=256`)
- `--path-options N` (`PATH_OPTIONS=8`)

**GraphBLAS / Repo Overrides:** `GRAPHBLAS_DIR`, `GRAPHBLAS_INC`, `GRAPHBLAS_LIB`, `SPLA_REPO`, `SPLA_BRANCH`, `GALATIC_REPO`

## Outputs
- `results_{galatic,spla,graphblas}.csv`, `iter_checks_{galatic,spla,graphblas}.csv`
- `comparison_galatic_vs_spla.md` / `comparison_galatic_vs_spla.csv`
- `mismatch.md` (created **only** if any iteration or final result differs across the 3 implementations)
- `bench_errors.log` (details on failed runs, if any)
