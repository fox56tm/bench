#!/usr/bin/env bash
# Build both mxm benchmarks and compare spla OpenCL vs GraphBLAS.
# usage: bench/run.sh [graph ...]   (names under $DATA_DIR, default: coAuthorsCiteseer amazon0302)
# env:   SEMIRINGS="plus_times min_plus lor_land" WARMUP=2 NITERS=5 DATA_DIR=$HOME/marix CPU_CORES=0-7
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SPLA="$DIR/../spla"
DATA_DIR="${DATA_DIR:-$HOME/marix}"
WARMUP="${WARMUP:-2}"
NITERS="${NITERS:-5}"
CPU_CORES="${CPU_CORES:-0-7}"
SEMIRINGS="${SEMIRINGS:-plus_times min_plus lor_land}"
GRAPHS=("$@"); [[ ${#GRAPHS[@]} -gt 0 ]] || GRAPHS=(coAuthorsCiteseer amazon0302)

ninja -C "$SPLA/build" spla >/dev/null
CXXF=(-O2 -std=c++17 -I"$SPLA/include" -L"$SPLA/build" -lspla_x64 -Wl,-rpath,"$SPLA/build")
g++ "$DIR/mxm_spla.cpp" "${CXXF[@]}" -o "$DIR/mxm_spla"
g++ "$DIR/mxm_graphblas.cpp" "${CXXF[@]}" $(pkg-config --cflags --libs GraphBLAS) -o "$DIR/mxm_graphblas"

for g in "${GRAPHS[@]}"; do
    for s in $SEMIRINGS; do
        for b in mxm_spla mxm_graphblas; do
            taskset -c "$CPU_CORES" "$DIR/$b" "$DATA_DIR/$g/$g.mtx" "$s" "$WARMUP" "$NITERS" 2>/dev/null || true
        done
    done
done
