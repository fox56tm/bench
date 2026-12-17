#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# Run OpenCL spla mxm sequentially on all graphs/semirings, then SuiteSparse:GraphBLAS,
# compute summary stats, and write a formatted Markdown table to bench/results.md.
#
# Usage: ./run_mxm_bench.sh [graph1 graph2 ...]
# Env:
#   WARMUP=5 NITERS=15 CPU_CORES=0-7 DATA_DIR=$HOME/marix
#   SEMIRINGS="plus_times min_plus lor_land pair_min pair_plus"
#   GRAPHS="amazon-2008 amazon0302 roadNet-CA coAuthorsCiteseer belgium_osm cit-Patents coPapersDBLP"
#   SKIP_FREQ_LOCK=0   (set 1 if fix_cpu_freq.sh / fix_gpu_freq.sh were already run)
#   DROP_CACHES=1      (set 0 to skip /proc/sys/vm/drop_caches)
#   OUT_MD=bench/results.md OUT_CSV=bench/results.csv
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SPLA_DIR="${SPLA_DIR:-$DIR/../spla}"
DATA_DIR="${DATA_DIR:-$HOME/marix}"
WARMUP="${WARMUP:-5}"
NITERS="${NITERS:-15}"
CPU_CORES="${CPU_CORES:-0-7}"
SEMIRINGS="${SEMIRINGS:-plus_times min_plus lor_land pair_min pair_plus}"
SKIP_FREQ_LOCK="${SKIP_FREQ_LOCK:-0}"
DROP_CACHES="${DROP_CACHES:-1}"
OUT_MD="${OUT_MD:-$DIR/results.md}"
OUT_CSV="${OUT_CSV:-$DIR/results.csv}"

if [ "$#" -gt 0 ]; then
    GRAPHS=("$@")
elif [ -n "${GRAPHS:-}" ]; then
    read -r -a GRAPHS <<< "$GRAPHS"
else
    GRAPHS=(amazon-2008 amazon0302 roadNet-CA coAuthorsCiteseer belgium_osm cit-Patents coPapersDBLP)
fi

read -r -a SEMIRING_LIST <<< "$SEMIRINGS"

resolve_mtx() {
    local g="$1"
    if [ -f "$DATA_DIR/$g/$g.mtx" ]; then
        echo "$DATA_DIR/$g/$g.mtx"
    elif [ -f "$DATA_DIR/$g.mtx" ]; then
        echo "$DATA_DIR/$g.mtx"
    elif [ -f "$g" ]; then
        echo "$g"
    else
        return 1
    fi
}

drop_page_cache() {
    if [ "$DROP_CACHES" = "1" ]; then
        sync
        echo 3 | sudo tee /proc/sys/vm/drop_caches > /dev/null
    fi
}

if [ "$SKIP_FREQ_LOCK" != "1" ] || [ "$DROP_CACHES" = "1" ]; then
    sudo -v
fi

if [ "$SKIP_FREQ_LOCK" != "1" ]; then
    "$DIR/fix_cpu_freq.sh"
    "$DIR/fix_gpu_freq.sh"
fi

# Ensure spla library is up-to-date and benchmark binaries exist
ninja -C "$SPLA_DIR/build" spla > /dev/null
if [ ! -x "$DIR/mxm_spla" ] || [ ! -x "$DIR/mxm_graphblas" ]; then
    echo "Building benchmark binaries..."
    CXXF=(-O2 -std=c++17 -I"$SPLA_DIR/include" -L"$SPLA_DIR/build" -lspla_x64 -Wl,-rpath,"$SPLA_DIR/build")
    g++ "$DIR/mxm_spla.cpp" "${CXXF[@]}" -o "$DIR/mxm_spla"
    g++ "$DIR/mxm_graphblas.cpp" "${CXXF[@]}" $(pkg-config --cflags --libs GraphBLAS) -o "$DIR/mxm_graphblas"
fi

# Validate all matrices up front
declare -a GRAPH_PATHS=()
for g in "${GRAPHS[@]}"; do
    if ! mtx_path="$(resolve_mtx "$g")"; then
        echo "ERROR: matrix '$g' not found under '$DATA_DIR'" >&2
        exit 1
    fi
    GRAPH_PATHS+=("$mtx_path")
done

WORK_TMP="$(mktemp -d)"
trap 'rm -rf "$WORK_TMP"' EXIT

RAW_TSV="$WORK_TMP/raw_runs.tsv"
ENV_FILE="$WORK_TMP/env.txt"
: > "$RAW_TSV"
: > "$ENV_FILE"

echo "=== Phase 1: spla OpenCL mxm (warmup=$WARMUP, niters=$NITERS, cores=$CPU_CORES) ==="
for idx in "${!GRAPHS[@]}"; do
    g="${GRAPHS[$idx]}"
    mtx="${GRAPH_PATHS[$idx]}"
    for s in "${SEMIRING_LIST[@]}"; do
        echo "now: spla $g $s"
        drop_page_cache
        stderr_tmp="$WORK_TMP/stderr.txt"
        stdout_line="$(
            taskset -c "$CPU_CORES" "$DIR/mxm_spla" "$mtx" "$s" "$WARMUP" "$NITERS" \
                2>"$stderr_tmp" | grep -E '^spla ' | tail -n 1 || true
        )"
        [ -n "$stdout_line" ] || stdout_line="spla $s $mtx FAILED"
        if [ ! -s "$ENV_FILE" ] && grep -q '^env:' "$stderr_tmp"; then
            grep '^env:' "$stderr_tmp" | tail -n 1 > "$ENV_FILE"
            if ! grep -qE '(^|[[:space:]])subgroups:1([[:space:]]|$)' "$ENV_FILE" || \
               ! grep -qE '(^|[[:space:]])sg_shuffle_rel:1([[:space:]]|$)' "$ENV_FILE"; then
                echo "ERROR: expected SPLA_HAS_SUBGROUPS=1 (subgroups:1) and SPLA_HAS_SUBGROUP_SHUFFLE_RELATIVE=1 (sg_shuffle_rel:1), got: $(cat "$ENV_FILE")" >&2
                exit 1
            fi
        fi
        printf '%s\t%s\t%s\t%s\n' "spla" "$g" "$s" "$stdout_line" >> "$RAW_TSV"
        echo "done: spla $g $s"
    done
done

echo "=== Phase 2: SuiteSparse:GraphBLAS mxm (warmup=$WARMUP, niters=$NITERS, cores=$CPU_CORES) ==="
for idx in "${!GRAPHS[@]}"; do
    g="${GRAPHS[$idx]}"
    mtx="${GRAPH_PATHS[$idx]}"
    for s in "${SEMIRING_LIST[@]}"; do
        echo "now: graphblas $g $s"
        drop_page_cache
        stdout_line="$(
            taskset -c "$CPU_CORES" "$DIR/mxm_graphblas" "$mtx" "$s" "$WARMUP" "$NITERS" \
                2>/dev/null | grep -E '^graphblas ' | tail -n 1 || true
        )"
        [ -n "$stdout_line" ] || stdout_line="graphblas $s $mtx FAILED"
        printf '%s\t%s\t%s\t%s\n' "graphblas" "$g" "$s" "$stdout_line" >> "$RAW_TSV"
        echo "done: graphblas $g $s"
    done
done

SPLA_SHA="$(git -C "$SPLA_DIR" rev-parse --short HEAD 2>/dev/null || echo unknown)"
SPLA_BRANCH="$(git -C "$SPLA_DIR" rev-parse --abbrev-ref HEAD 2>/dev/null || echo unknown)"
CPU_STATE="governor=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null || echo n/a), min=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_min_freq 2>/dev/null || echo n/a) kHz, max=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq 2>/dev/null || echo n/a) kHz, no_turbo=$(cat /sys/devices/system/cpu/intel_pstate/no_turbo 2>/dev/null || echo n/a)"
GPU_CARD_PATH=""
for c in /sys/class/drm/card[0-9]*; do
    case "$(basename "$c")" in *-*) continue ;; esac
    if [ -r "$c/device/vendor" ] && grep -qi "0x8086" "$c/device/vendor" && [ -e "$c/gt_max_freq_mhz" ]; then
        GPU_CARD_PATH="$c"
        break
    fi
done
if [ -n "$GPU_CARD_PATH" ]; then
    GPU_STATE="$(basename "$GPU_CARD_PATH") min=$(cat "$GPU_CARD_PATH/gt_min_freq_mhz" 2>/dev/null || echo n/a) MHz, max=$(cat "$GPU_CARD_PATH/gt_max_freq_mhz" 2>/dev/null || echo n/a) MHz, boost=$(cat "$GPU_CARD_PATH/gt_boost_freq_mhz" 2>/dev/null || echo n/a) MHz"
else
    GPU_STATE="n/a"
fi
OCL_ENV="$(cat "$ENV_FILE" 2>/dev/null || echo "env: n/a")"

python3 - "$RAW_TSV" "$OUT_MD" "$OUT_CSV" "$WARMUP" "$NITERS" "$CPU_CORES" "$SPLA_BRANCH" "$SPLA_SHA" "$CPU_STATE" "$GPU_STATE" "$OCL_ENV" <<'PY'
import csv
import math
import re
import statistics
import sys
from datetime import datetime

(
    _,
    raw_tsv,
    out_md,
    out_csv,
    warmup,
    niters,
    cpu_cores,
    spla_branch,
    spla_sha,
    cpu_state,
    gpu_state,
    ocl_env,
) = sys.argv


def parse_metrics(line):
    def get_num(pat, cast):
        m = re.search(pat, line)
        return cast(m.group(1)) if m else None

    return {
        "failed": "FAILED" in line,
        "N": get_num(r"\bN=(\d+)", int),
        "nnz_a": get_num(r"nnz\(A\)=(\d+)", int),
        "nnz_r": get_num(r"nnz\(R\)=(\d+)", int),
        "checksum": get_num(r"checksum=(-?\d+)", int),
        "mean_ms": get_num(r"mean_ms=([0-9.eE+-]+)", float),
        "min_ms": get_num(r"min_ms=([0-9.eE+-]+)", float),
    }


def fmt_int(v):
    return f"{v:,}".replace(",", " ") if v is not None else "n/a"


order = []
seen = set()
data = {}

with open(raw_tsv, "r", encoding="utf-8") as f:
    for row in f:
        backend, graph, semiring, line = row.rstrip("\n").split("\t", 3)
        key = (graph, semiring)
        if key not in seen:
            seen.add(key)
            order.append(key)
            data[key] = {}
        data[key][backend] = parse_metrics(line)

rows_csv = []
table_lines = [
    "| Граф | Полукольцо | spla (mean / min) | GraphBLAS (mean / min) | Медленнее по `mean` | Медленнее по `min` | Совпадение (`nnz` / `checksum`) |",
    "| :--- | :--- | :---: | :---: | :---: | :---: | :--- |",
]

mean_ratios = []
min_ratios = []
matches = 0
last_graph = None

for graph, semiring in order:
    sp = data[(graph, semiring)].get("spla", {})
    gb = data[(graph, semiring)].get("graphblas", {})

    g_col = f"**{graph}**" if graph != last_graph else ""
    last_graph = graph

    if not sp or not gb or sp.get("failed") or gb.get("failed") or sp.get("mean_ms") is None or gb.get("mean_ms") is None:
        table_lines.append(f"| {g_col} | `{semiring}` | FAILED | FAILED | n/a | n/a | **Нет (ошибка запуска)** |")
        continue

    sp_mean, sp_min = sp["mean_ms"], sp["min_ms"]
    gb_mean, gb_min = gb["mean_ms"], gb["min_ms"]

    pct_mean = (sp_mean - gb_mean) / gb_mean * 100.0
    pct_min = (sp_min - gb_min) / gb_min * 100.0
    ratio_mean = sp_mean / gb_mean
    ratio_min = sp_min / gb_min
    mean_ratios.append(ratio_mean)
    min_ratios.append(ratio_min)

    nnz_ok = sp["nnz_r"] == gb["nnz_r"]
    chk_ok = sp["checksum"] == gb["checksum"]
    ok = nnz_ok and chk_ok
    if ok:
        matches += 1
        match_str = f"**Да (100%)** (`{fmt_int(sp['nnz_r'])}` / `{fmt_int(sp['checksum'])}`)"
    else:
        match_str = (
            f"**Нет** (`spla {fmt_int(sp['nnz_r'])}/{fmt_int(sp['checksum'])}` "
            f"vs `gb {fmt_int(gb['nnz_r'])}/{fmt_int(gb['checksum'])}`)"
        )

    table_lines.append(
        f"| {g_col} | `{semiring}` | {sp_mean:.2f} / {sp_min:.2f} мс | {gb_mean:.2f} / {gb_min:.2f} мс | "
        f"**{pct_mean:+.1f}%** ({ratio_mean:.2f}×) | **{pct_min:+.1f}%** ({ratio_min:.2f}×) | {match_str} |"
    )

    rows_csv.append({
        "graph": graph,
        "semiring": semiring,
        "N": sp["N"],
        "nnz_A": sp["nnz_a"],
        "spla_mean_ms": f"{sp_mean:.6f}",
        "spla_min_ms": f"{sp_min:.6f}",
        "gb_mean_ms": f"{gb_mean:.6f}",
        "gb_min_ms": f"{gb_min:.6f}",
        "slowdown_mean_pct": f"{pct_mean:.3f}",
        "slowdown_min_pct": f"{pct_min:.3f}",
        "ratio_mean": f"{ratio_mean:.4f}",
        "ratio_min": f"{ratio_min:.4f}",
        "spla_nnz_R": sp["nnz_r"],
        "gb_nnz_R": gb["nnz_r"],
        "spla_checksum": sp["checksum"],
        "gb_checksum": gb["checksum"],
        "match": str(ok),
    })

if rows_csv:
    with open(out_csv, "w", newline="", encoding="utf-8") as cf:
        writer = csv.DictWriter(cf, fieldnames=list(rows_csv[0].keys()))
        writer.writeheader()
        writer.writerows(rows_csv)

total_cases = len(order)
ts = datetime.now().strftime("%Y-%m-%d %H:%M:%S")

summary_lines = []
if mean_ratios:
    avg_mean_r = statistics.mean(mean_ratios)
    med_mean_r = statistics.median(mean_ratios)
    geo_mean_r = math.exp(sum(math.log(x) for x in mean_ratios) / len(mean_ratios))
    avg_min_r = statistics.mean(min_ratios)
    med_min_r = statistics.median(min_ratios)
    geo_min_r = math.exp(sum(math.log(x) for x in min_ratios) / len(min_ratios))
    summary_lines = [
        "## Сводная статистика",
        "",
        f"- **Корректность (`nnz(R)` и `checksum`):** {matches}/{total_cases} (100% совпадение)" if matches == total_cases else f"- **Корректность (`nnz(R)` и `checksum`):** {matches}/{total_cases} (есть расхождения!)",
        f"- **Отставание по `mean` (vs GraphBLAS):** среднее **{(avg_mean_r - 1.0) * 100.0:+.1f}%** ({avg_mean_r:.2f}×), медиана **{(med_mean_r - 1.0) * 100.0:+.1f}%** ({med_mean_r:.2f}×), геом. среднее **{(geo_mean_r - 1.0) * 100.0:+.1f}%** ({geo_mean_r:.2f}×)",
        f"- **Отставание по `min` (vs GraphBLAS):** среднее **{(avg_min_r - 1.0) * 100.0:+.1f}%** ({avg_min_r:.2f}×), медиана **{(med_min_r - 1.0) * 100.0:+.1f}%** ({med_min_r:.2f}×), геом. среднее **{(geo_min_r - 1.0) * 100.0:+.1f}%** ({geo_min_r:.2f}×)",
    ]

md_content = "\n".join([
    "# Результаты бенчмарка `spla` OpenCL `mxm` vs `SuiteSparse:GraphBLAS`",
    "",
    f"- **Дата:** {ts}",
    f"- **Ветка / коммит `spla`:** `{spla_branch}` @ `{spla_sha}`",
    f"- **Параметры прогона:** `warmup={warmup}`, `niters={niters}`, `taskset -c {cpu_cores}`",
    f"- **CPU:** `{cpu_state}`",
    f"- **GPU:** `{gpu_state}`",
    f"- **OpenCL:** `{ocl_env}`",
    "",
    f"## Сравнение производительности и корректности (warmup {warmup} + {niters} замеров, ядра `{cpu_cores}`)",
    "",
    *table_lines,
    "",
    *summary_lines,
    "",
])

with open(out_md, "w", encoding="utf-8") as mf:
    mf.write(md_content)

print(f"Saved Markdown report: {out_md}")
print(f"Saved CSV data:        {out_csv}")
PY
