#!/usr/bin/env bash
# Collect Intel VTune gpu-hotspots hardware counters for spla mxm kernels.
# Usage: bench/run_vtune_mxm.sh [OPTIONS]
# Env overrides:
#   BENCH_BIN, DATA_DIR, OUT_DIR, GRAPHS, SEMIRINGS, WARMUP, NITERS
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BENCH_BIN="${BENCH_BIN:-$DIR/mxm_spla}"
DATA_DIR="${DATA_DIR:-$HOME/marix}"
OUT_DIR="${OUT_DIR:-$DIR/vtune_results}"
MEM_ACCESS=0

DEFAULT_GRAPHS=(belgium_osm amazon-2008 coPapersDBLP)
DEFAULT_SEMIRINGS=(plus_times pair_plus)

CLI_GRAPHS=()
CLI_SEMIRINGS=()
WARMUP_OVERRIDE="${WARMUP:-}"
NITERS_OVERRIDE="${NITERS:-}"

usage() {
    cat <<EOF
Usage: $(basename "$0") [OPTIONS]

Options:
  --bin PATH          Path to mxm_spla binary (default: $BENCH_BIN)
  --data-dir PATH     Directory containing graph .mtx files (default: $DATA_DIR)
  --out-dir PATH      Output directory for VTune results (default: $OUT_DIR)
  --graph NAME        Graph name or .mtx path (repeatable or comma-separated)
  --semiring NAME     Semiring name (repeatable or comma-separated)
  --warmup N          Override warmup iterations for all graphs
  --iters N           Override measured iterations for all graphs
  --mem-access        Run with characterization-mode=global-memory-accesses into mem_access/
  -h, --help          Show this help message

Defaults:
  Graphs:    ${DEFAULT_GRAPHS[*]}
  Semirings: ${DEFAULT_SEMIRINGS[*]}
  Iters:     belgium_osm, amazon-2008 -> warmup 2, iters 2
             coPapersDBLP               -> warmup 1, iters 1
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
        --bin)
            [[ $# -ge 2 ]] || { echo "ERROR: --bin requires a value" >&2; exit 2; }
            BENCH_BIN="$2"; shift 2 ;;
        --bin=*)
            BENCH_BIN="${1#*=}"; shift ;;
        --data-dir)
            [[ $# -ge 2 ]] || { echo "ERROR: --data-dir requires a value" >&2; exit 2; }
            DATA_DIR="$2"; shift 2 ;;
        --data-dir=*)
            DATA_DIR="${1#*=}"; shift ;;
        --out-dir)
            [[ $# -ge 2 ]] || { echo "ERROR: --out-dir requires a value" >&2; exit 2; }
            OUT_DIR="$2"; shift 2 ;;
        --out-dir=*)
            OUT_DIR="${1#*=}"; shift ;;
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
        --warmup)
            [[ $# -ge 2 ]] || { echo "ERROR: --warmup requires a value" >&2; exit 2; }
            WARMUP_OVERRIDE="$2"; shift 2 ;;
        --warmup=*)
            WARMUP_OVERRIDE="${1#*=}"; shift ;;
        --iters)
            [[ $# -ge 2 ]] || { echo "ERROR: --iters requires a value" >&2; exit 2; }
            NITERS_OVERRIDE="$2"; shift 2 ;;
        --iters=*)
            NITERS_OVERRIDE="${1#*=}"; shift ;;
        --mem-access)
            MEM_ACCESS=1; shift ;;
        -h|--help)
            usage; exit 0 ;;
        -*)
            echo "ERROR: unknown option '$1'" >&2
            usage >&2
            exit 2 ;;
        *)
            CLI_GRAPHS+=("$1"); shift ;;
    esac
done

# 1. Check vtune in PATH
if ! command -v vtune >/dev/null 2>&1; then
    echo "ERROR: 'vtune' not found in PATH." >&2
    echo "Run: source /opt/intel/oneapi/vtune/latest/vtune-vars.sh" >&2
    exit 1
fi

# 2. Check /proc/sys/dev/i915/perf_stream_paranoid
PARANOID_FILE="/proc/sys/dev/i915/perf_stream_paranoid"
if [[ -r "$PARANOID_FILE" ]]; then
    paranoid_val="$(<"$PARANOID_FILE")"
    if [[ "$paranoid_val" != "0" ]]; then
        echo "WARNING: $PARANOID_FILE is '$paranoid_val' (expected 0 for GPU hardware counters)." >&2
        echo "Run: sudo sysctl -w dev.i915.perf_stream_paranoid=0" >&2
    fi
fi

# Verify benchmark binary
if [[ ! -x "$BENCH_BIN" ]]; then
    echo "ERROR: benchmark binary not found or not executable: $BENCH_BIN" >&2
    exit 1
fi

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

default_warmup_for() {
    case "$1" in
        coPapersDBLP) echo 1 ;;
        *)            echo 2 ;;
    esac
}

default_iters_for() {
    case "$1" in
        coPapersDBLP) echo 1 ;;
        *)            echo 2 ;;
    esac
}

declare -a GRAPH_PATHS=()
for g in "${GRAPHS[@]}"; do
    if ! mtx_path="$(resolve_mtx "$g")"; then
        echo "ERROR: matrix '$g' not found under '$DATA_DIR'" >&2
        exit 1
    fi
    GRAPH_PATHS+=("$mtx_path")
done

if [[ "$MEM_ACCESS" -eq 1 ]]; then
    CHAR_MODE="global-memory-accesses"
    TARGET_DIR="$OUT_DIR/mem_access"
else
    CHAR_MODE="overview"
    TARGET_DIR="$OUT_DIR"
fi

# 3. Create output directory
mkdir -p "$TARGET_DIR"

# 4. Run collection and CSV export for each (graph, semiring)
for idx in "${!GRAPHS[@]}"; do
    graph="${GRAPHS[$idx]}"
    graph_name="$(basename "$graph" .mtx)"
    mtx_path="${GRAPH_PATHS[$idx]}"

    warmup="${WARMUP_OVERRIDE:-$(default_warmup_for "$graph_name")}"
    iters="${NITERS_OVERRIDE:-$(default_iters_for "$graph_name")}"

    for semiring in "${SEMIRING_LIST[@]}"; do
        result_dir="$TARGET_DIR/mxm_${graph_name}_${semiring}"
        summary_csv="$TARGET_DIR/summary_${graph_name}_${semiring}.csv"
        kernels_csv="$TARGET_DIR/kernels_${graph_name}_${semiring}.csv"

        rm -rf "$result_dir"

        echo "=== Collecting VTune ($CHAR_MODE) for $graph_name / $semiring (warmup=$warmup, iters=$iters) ==="
        LD_PRELOAD=/usr/lib/x86_64-linux-gnu/libOpenCL.so.1 \
        vtune -collect gpu-hotspots \
            -knob gpu-profiling-mode=characterization \
            -knob characterization-mode="$CHAR_MODE" \
            -knob collect-programming-api=true \
            -result-dir "$result_dir" \
            -- "$BENCH_BIN" "$mtx_path" "$semiring" "$warmup" "$iters"

        vtune -report summary \
            -result-dir "$result_dir" \
            -format csv -csv-delimiter comma \
            -report-output "$summary_csv"

        vtune -report hotspots \
            -result-dir "$result_dir" \
            -group-by computing-task \
            -format csv -csv-delimiter comma \
            -report-output "$kernels_csv"
    done
done

echo "Done. Results saved to: $TARGET_DIR"
