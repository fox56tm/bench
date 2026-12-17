#!/usr/bin/env bash
# Measure host-side phase breakdown for a single mxm iteration (after warmup)
# and write the comparison against (Wall-Clock - GPU Kernels) to bench/cpu_mxm_time.md.
#
# usage: bench/run_cpu_mxm_time.sh [--warmup N] [--iters N] [--graph NAME]... [--semiring NAME]...
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SPLA="$DIR/../spla"
BUILD_PROF="$SPLA/build-profile"
DATA_DIR="${DATA_DIR:-$HOME/marix}"
WARMUP="${WARMUP:-5}"
NITERS="${NITERS:-1}"
CPU_CORES="${CPU_CORES:-0-7}"
SEMIRING="${SEMIRING:-plus_times}"
OUT_MD="${OUT_MD:-$DIR/cpu_mxm_time.md}"

DEFAULT_GRAPHS=(belgium_osm coAuthorsCiteseer roadNet-CA amazon0302 amazon-2008 cit-Patents coPapersDBLP)
CLI_GRAPHS=()

while [[ $# -gt 0 ]]; do
    case "$1" in
        --warmup)   WARMUP="$2"; shift 2 ;;
        --iters)    NITERS="$2"; shift 2 ;;
        --semiring) SEMIRING="$2"; shift 2 ;;
        --graph)    CLI_GRAPHS+=("$2"); shift 2 ;;
        *)          CLI_GRAPHS+=("$1"); shift ;;
    esac
done

if [[ ${#CLI_GRAPHS[@]} -gt 0 ]]; then
    GRAPHS=("${CLI_GRAPHS[@]}")
else
    GRAPHS=("${DEFAULT_GRAPHS[@]}")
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

WORK_DATA="$DIR/profile_data_cpu_time"
rm -rf "$WORK_DATA"
mkdir -p "$WORK_DATA"

for idx in "${!GRAPHS[@]}"; do
    g="${GRAPHS[$idx]}"
    mtx="${GRAPH_PATHS[$idx]}"
    OUT_SUB="$WORK_DATA/$g"
    mkdir -p "$OUT_SUB"
    echo "=== Measuring host phases: $g / $SEMIRING (warmup=$WARMUP, iters=$NITERS) ==="
    OCL_PROFILE_WARMUP="$WARMUP" \
    OCL_PROFILE_ITERS="$NITERS" \
    OCL_PROFILE_CSV="$OUT_SUB/raw_profile.csv" \
    OCL_PROFILE_META="$OUT_SUB/profile_meta.json" \
    OCL_PROFILE_LABEL="$g/$SEMIRING" \
    taskset -c "$CPU_CORES" "$DIR/mxm_spla_profile" "$mtx" "$SEMIRING" "$WARMUP" "$NITERS" 2>/dev/null
done

python3 - "$WORK_DATA" "$OUT_MD" "$SEMIRING" "$WARMUP" "$NITERS" "${GRAPHS[@]}" <<'PY'
import csv
import json
import sys
from pathlib import Path

work_dir = Path(sys.argv[1])
out_md = Path(sys.argv[2])
semiring = sys.argv[3]
warmup = int(sys.argv[4])
iters = int(sys.argv[5])
graphs = sys.argv[6:]

lines = [
    "# Host-Side `mxm` Phase Breakdown (`std::chrono::steady_clock`)",
    "",
    f"- **Semiring:** `{semiring}`",
    f"- **Protocol:** {warmup} warmup + {iters} measured iteration(s)",
    "",
    "## Summary Table (per iteration, ms)",
    "",
    "| Graph | Wall-Clock (ms) | GPU Kernels (ms) | Gap: Wall - GPU (ms) | Buffer Lifecycle (alloc+free) | Buffer Init (fill) | Sync & Readbacks (D2H+finish) | Host Logic & Dispatch (CPU+NDRange+copy) | Sum Host Phases (ms) | Pure Host (excl. Sync) (ms) |",
    "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
]

detail_lines = [
    "",
    "## Detailed Sub-Phases & Gap Attribution (per iteration, ms)",
    "",
    "| Graph | Alloc (ms) | Free (ms) | Fill (ms) | Blocking Readback (ms) | `clFinish` (ms) | `NDRange` Dispatch (ms) | Copy/Marker (ms) | CPU Logic (ms) | GPU Queue/Submit Delay (ms) | Gap (Wall - GPU) (ms) |",
    "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
]

for g in graphs:
    meta_path = work_dir / g / "profile_meta.json"
    csv_path = work_dir / g / "raw_profile.csv"
    if not meta_path.exists() or not csv_path.exists():
        continue

    meta = json.loads(meta_path.read_text(encoding="utf-8"))
    n_iters = max(1, int(meta.get("measured_iters", iters)))
    wall_ms = float(meta.get("wall_clock_ms", 0.0)) / n_iters

    hb = meta.get("host_breakdown", {})
    alloc_ms = float(hb.get("alloc_ms", 0.0)) / n_iters
    free_ms = float(hb.get("free_ms", 0.0)) / n_iters
    fill_ms = float(hb.get("fill_ms", 0.0)) / n_iters
    readback_ms = float(hb.get("readback_ms", 0.0)) / n_iters
    finish_ms = float(hb.get("finish_ms", 0.0)) / n_iters
    ndrange_ms = float(hb.get("ndrange_ms", 0.0)) / n_iters
    copy_marker_ms = float(hb.get("copy_marker_ms", 0.0)) / n_iters
    cpu_logic_ms = float(hb.get("cpu_logic_ms", 0.0)) / n_iters

    gpu_kernels_us = 0.0
    gpu_delay_us = 0.0
    with open(csv_path, "r", encoding="utf-8") as f:
        for r in csv.DictReader(f):
            if r["type"] == "KERNEL":
                gpu_kernels_us += float(r["exec_us"])
                gpu_delay_us += float(r["queue_delay_us"]) + float(r["submit_delay_us"])

    gpu_ms = (gpu_kernels_us / 1000.0) / n_iters
    gpu_delay_ms = (gpu_delay_us / 1000.0) / n_iters
    gap_ms = wall_ms - gpu_ms

    buf_lifecycle_ms = alloc_ms + free_ms
    sync_readback_ms = readback_ms + finish_ms
    host_dispatch_ms = ndrange_ms + copy_marker_ms + cpu_logic_ms
    sum_host_ms = buf_lifecycle_ms + fill_ms + sync_readback_ms + host_dispatch_ms
    pure_host_ms = buf_lifecycle_ms + fill_ms + host_dispatch_ms

    lines.append(
        f"| {g} | {wall_ms:.3f} | {gpu_ms:.3f} | {gap_ms:.3f} | "
        f"{buf_lifecycle_ms:.3f} | {fill_ms:.3f} | {sync_readback_ms:.3f} | "
        f"{host_dispatch_ms:.3f} | {sum_host_ms:.3f} | {pure_host_ms:.3f} |"
    )
    detail_lines.append(
        f"| {g} | {alloc_ms:.3f} | {free_ms:.3f} | {fill_ms:.3f} | "
        f"{readback_ms:.3f} | {finish_ms:.3f} | {ndrange_ms:.3f} | "
        f"{copy_marker_ms:.3f} | {cpu_logic_ms:.3f} | {gpu_delay_ms:.3f} | {gap_ms:.3f} |"
    )

lines.extend(detail_lines)
lines.append("")
out_md.write_text("\n".join(lines), encoding="utf-8")
print(f"Wrote {out_md}")
PY
