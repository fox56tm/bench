#!/usr/bin/env bash
# Build spla with -DOCL_PROFILE, run mxm-opencl profiling on 7 graphs x 5 semirings,
# and generate bench/mxm_report_report.md.
# usage: bench/run_profile.sh [--warmup N] [--iters N] [--graph <name>]... [--semiring <name>]... [graph ...]
# env:   SEMIRINGS="plus_times min_plus lor_land pair_min pair_plus"
#        GRAPHS="amazon-2008 amazon0302 roadNet-CA coAuthorsCiteseer belgium_osm cit-Patents coPapersDBLP"
#        WARMUP=5 NITERS=10 DATA_DIR=$HOME/marix CPU_CORES=0-7
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SPLA="$DIR/../spla"
BUILD_PROF="$SPLA/build-profile"
DATA_DIR="${DATA_DIR:-$HOME/marix}"
WARMUP="${WARMUP:-5}"
NITERS="${NITERS:-10}"
CPU_CORES="${CPU_CORES:-0-7}"

DEFAULT_SEMIRINGS=(plus_times min_plus lor_land pair_min pair_plus)
DEFAULT_GRAPHS=(amazon-2008 amazon0302 roadNet-CA coAuthorsCiteseer belgium_osm cit-Patents coPapersDBLP)

CLI_GRAPHS=()
CLI_SEMIRINGS=()

usage() {
    cat <<EOF
Usage: $(basename "$0") [OPTIONS] [graph ...]

Options:
  --warmup N          Number of warmup iterations (default: $WARMUP)
  --iters N           Number of measured iterations (default: $NITERS)
  --graph NAME        Graph name or .mtx path (repeatable or comma-separated)
  --semiring NAME     Semiring name (repeatable or comma-separated)
  -h, --help          Show this help message

Defaults:
  Graphs:    ${DEFAULT_GRAPHS[*]}
  Semirings: ${DEFAULT_SEMIRINGS[*]}
EOF
}

append_items() {
    local -n _arr="$1"
    local val="$2"
    local IFS=','
    read -r -a parts <<< "$val"
    for p in "${parts[@]}"; do
        [[ -n "$p" ]] && _arr+=("$p")
    done
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --warmup)
            [[ $# -ge 2 ]] || { echo "ERROR: --warmup requires a value" >&2; exit 2; }
            WARMUP="$2"; shift 2 ;;
        --warmup=*)
            WARMUP="${1#*=}"; shift ;;
        --iters)
            [[ $# -ge 2 ]] || { echo "ERROR: --iters requires a value" >&2; exit 2; }
            NITERS="$2"; shift 2 ;;
        --iters=*)
            NITERS="${1#*=}"; shift ;;
        --graph)
            [[ $# -ge 2 ]] || { echo "ERROR: --graph requires a value" >&2; exit 2; }
            append_items CLI_GRAPHS "$2"; shift 2 ;;
        --graph=*)
            append_items CLI_GRAPHS "${1#*=}"; shift ;;
        --semiring)
            [[ $# -ge 2 ]] || { echo "ERROR: --semiring requires a value" >&2; exit 2; }
            append_items CLI_SEMIRINGS "$2"; shift 2 ;;
        --semiring=*)
            append_items CLI_SEMIRINGS "${1#*=}"; shift ;;
        -h|--help)
            usage; exit 0 ;;
        --)
            shift
            while [[ $# -gt 0 ]]; do
                CLI_GRAPHS+=("$1"); shift
            done ;;
        -*)
            echo "ERROR: unknown option '$1'" >&2
            usage >&2
            exit 2 ;;
        *)
            CLI_GRAPHS+=("$1"); shift ;;
    esac
done

if [[ ${#CLI_GRAPHS[@]} -gt 0 ]]; then
    GRAPHS=("${CLI_GRAPHS[@]}")
elif [[ -n "${GRAPHS:-}" ]]; then
    read -r -a GRAPHS <<< "$GRAPHS"
else
    GRAPHS=("${DEFAULT_GRAPHS[@]}")
fi

if [[ ${#CLI_SEMIRINGS[@]} -gt 0 ]]; then
    SEMIRING_LIST=("${CLI_SEMIRINGS[@]}")
elif [[ -n "${SEMIRINGS:-}" ]]; then
    read -r -a SEMIRING_LIST <<< "$SEMIRINGS"
else
    SEMIRING_LIST=("${DEFAULT_SEMIRINGS[@]}")
fi

resolve_mtx() {
    local g="$1"
    if [[ -f "$DATA_DIR/$g/$g.mtx" ]]; then
        echo "$DATA_DIR/$g/$g.mtx"
    elif [[ -f "$DATA_DIR/$g.mtx" ]]; then
        echo "$DATA_DIR/$g.mtx"
    elif [[ -f "$g" ]]; then
        echo "$g"
    else
        return 1
    fi
}

declare -a GRAPH_PATHS=()
for g in "${GRAPHS[@]}"; do
    if ! mtx_path="$(resolve_mtx "$g")"; then
        echo "ERROR: matrix '$g' not found under '$DATA_DIR'" >&2
        exit 1
    fi
    GRAPH_PATHS+=("$mtx_path")
done

if [[ ! -f "$BUILD_PROF/build.ninja" ]]; then
    cmake -S "$SPLA" -B "$BUILD_PROF" -G Ninja \
        -DCMAKE_BUILD_TYPE=Release \
        -DSPLA_BUILD_OPENCL=YES \
        -DSPLA_BUILD_TESTS=NO \
        -DSPLA_BUILD_EXAMPLES=NO \
        -DCMAKE_CXX_FLAGS="-DOCL_PROFILE"
fi
ninja -C "$BUILD_PROF" spla >/dev/null

g++ -O2 -std=c++17 -I"$SPLA/include" "$DIR/mxm_spla.cpp" \
    -L"$BUILD_PROF" -lspla_x64 -Wl,-rpath,"$BUILD_PROF" \
    -o "$DIR/mxm_spla_profile"

rm -rf "$DIR/profile_data/test"

for idx in "${!GRAPHS[@]}"; do
    g="${GRAPHS[$idx]}"
    mtx="${GRAPH_PATHS[$idx]}"
    for s in "${SEMIRING_LIST[@]}"; do
        OUT_SUB="$DIR/profile_data/$g/$s"
        mkdir -p "$OUT_SUB"
        echo "=== Profiling $g / $s (warmup=$WARMUP, niters=$NITERS) ==="
        OCL_PROFILE_WARMUP="$WARMUP" \
        OCL_PROFILE_ITERS="$NITERS" \
        OCL_PROFILE_CSV="$OUT_SUB/raw_profile.csv" \
        OCL_PROFILE_META="$OUT_SUB/profile_meta.json" \
        OCL_PROFILE_LABEL="$g/$s" \
        taskset -c "$CPU_CORES" "$DIR/mxm_spla_profile" "$mtx" "$s" "$WARMUP" "$NITERS" 2>/dev/null
    done
done

python3 "$DIR/generate_report.py" --data-dir "$DIR/profile_data" --output "$DIR/mxm_report_report.md"
