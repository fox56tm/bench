#!/usr/bin/env python3
"""Parse Intel VTune gpu-hotspots CSV exports into a Markdown report."""

import argparse
import csv
import re
from pathlib import Path

PREFERRED_GRAPH_ORDER = ["belgium_osm", "amazon-2008", "coPapersDBLP"]
PREFERRED_SEMIRING_ORDER = ["plus_times", "pair_plus"]

OVERVIEW_KERNELS_DEFAULT = ("compute_spgemm_part",)
OVERVIEW_KERNELS_COPAPERS = ("compute_spgemm_part", "merge_generalized", "merge_max_chunks")


def clean_str(val):
    if val is None:
        return ""
    return str(val).strip()


def parse_number(raw):
    """Extract float from a string like '12.345', '12.3%', '1.23 GB/s', or '0.45s'."""
    s = clean_str(raw)
    if not s or s in {"-", "N/A", "n/a", "Unknown"}:
        return None
    m = re.search(r"[-+]?\d+(?:\.\d+)?(?:[eE][-+]?\d+)?", s.replace(",", ""))
    if not m:
        return None
    return float(m.group(0))


def parse_time_ms(raw, header=""):
    """Parse a time value and normalize it to milliseconds."""
    val = parse_number(raw)
    if val is None:
        return None
    s = clean_str(raw).lower()
    h = header.lower()
    if s.endswith("ms") or "(ms)" in h or "millisec" in h:
        return val
    if s.endswith("us") or "(us)" in h or "microsec" in h:
        return val / 1000.0
    if s.endswith("s") or "(s)" in h or "time" in h:
        # VTune CSV time columns default to seconds unless marked (ms).
        return val * 1000.0
    return val


def parse_bw_gbs(raw, header=""):
    """Parse a bandwidth value and normalize it to GB/s."""
    val = parse_number(raw)
    if val is None:
        return None
    s = clean_str(raw).lower()
    h = header.lower()
    if "gb/s" in s or "gb/s" in h:
        return val
    if "mb/s" in s or "mb/s" in h:
        return val / 1000.0
    if "kb/s" in s or "kb/s" in h:
        return val / 1_000_000.0
    if "b/s" in s or "(b/s)" in h:
        return val / 1_000_000_000.0
    return val


def fmt_ms(val):
    return "-" if val is None else f"{val:.3f}"


def fmt_pct(val):
    return "-" if val is None else f"{val:.1f}%"


def fmt_bw(val):
    return "-" if val is None else f"{val:.2f}"


def fmt_int(val):
    return "-" if val is None else str(int(round(val)))


def find_column(headers, patterns, exclude=()):
    """Return the first (index, header) matching any pattern (case-insensitive substring)."""
    lowered = [(i, h, h.lower()) for i, h in enumerate(headers)]
    for pat in patterns:
        for i, orig, low in lowered:
            if pat in low and not any(ex in low for ex in exclude):
                return i, orig
    return None, ""


def find_all_columns(headers, patterns, exclude=()):
    """Return all (index, header) matching any pattern (case-insensitive substring)."""
    matches = []
    for i, orig in enumerate(headers):
        low = orig.lower()
        if any(pat in low for pat in patterns) and not any(ex in low for ex in exclude):
            matches.append((i, orig))
    return matches


def read_csv_rows(path):
    with path.open("r", encoding="utf-8-sig", newline="") as f:
        return list(csv.reader(f))


def parse_summary_csv(path):
    """Parse VTune summary CSV (key-value or Hierarchy/Metric Name/Metric Value) into normalized metrics."""
    metrics = {}
    if not path.exists():
        return metrics

    rows = read_csv_rows(path)
    if not rows:
        return metrics

    name_idx, val_idx = 0, 1
    start_row = 0
    header_low = [clean_str(c).lower() for c in rows[0]]
    if "metric name" in header_low and "metric value" in header_low:
        name_idx = header_low.index("metric name")
        val_idx = header_low.index("metric value")
        start_row = 1

    for row in rows[start_row:]:
        if len(row) <= max(name_idx, val_idx):
            continue
        key = clean_str(row[name_idx])
        val = clean_str(row[val_idx])
        if not key or not val:
            continue
        low = key.lower()
        if low in {"metric name", "name"}:
            continue
        if low not in metrics:
            metrics[low] = (key, val)
    return metrics


def lookup_summary(metrics, patterns, parser=parse_number, exclude=()):
    for pat in patterns:
        for low_key, (orig_key, raw_val) in metrics.items():
            if pat in low_key and not any(ex in low_key for ex in exclude):
                return parser(raw_val, orig_key) if parser is not parse_number else parser(raw_val)
    return None


def sum_bw_columns(row, col_specs):
    """Sum bandwidth values across matched columns; return None if none are valid."""
    total = 0.0
    found = False
    for idx, hdr in col_specs:
        if idx < len(row):
            val = parse_bw_gbs(row[idx], hdr)
            if val is not None:
                total += val
                found = True
    return total if found else None


def parse_kernels_csv(path):
    """Parse VTune hotspots computing-task CSV into a sorted list of kernel dicts."""
    if not path.exists():
        return []

    rows = [r for r in read_csv_rows(path) if any(clean_str(c) for c in r)]
    if len(rows) < 2:
        return []

    headers = rows[0]
    idx_name, _ = find_column(headers, ("computing task", "function"), exclude=(":",))
    idx_calls, _ = find_column(headers, ("instance count", "calls"))
    idx_total, hdr_total = find_column(headers, ("computing task:total time", "total time", "gpu time"))
    idx_avg, hdr_avg = find_column(headers, ("computing task:average time", "average time", "avg time"))
    idx_active, _ = find_column(headers, ("eu array:active", "eu array active"))
    idx_stalled, _ = find_column(headers, ("eu array:stalled", "eu array stalled"))
    idx_idle, _ = find_column(headers, ("eu array:idle", "eu array idle"))
    idx_occ, _ = find_column(headers, ("eu threads occupancy", "eu thread occupancy", "occupancy"), exclude=("peak", "limit"))
    idx_simd, _ = find_column(headers, ("simd width", "simd"))
    idx_gws, _ = find_column(headers, ("work size:global", "global size", "global work size"))
    idx_lws, _ = find_column(headers, ("work size:local", "local size", "local work size"))
    idx_spill, _ = find_column(headers, ("spill memory size", "spill"))
    idx_grf, _ = find_column(headers, ("general register file size", "grf"))
    idx_barriers, _ = find_column(headers, ("gpu barriers", "barriers"), exclude=("limit",))
    idx_atomics, _ = find_column(headers, ("gpu atomics", "atomics"))

    slm_cols = find_all_columns(headers, ("shared local memory", "slm bandwidth", "slm read", "slm write", "slm"), exclude=("limit",))
    l3_cols = find_all_columns(headers, ("l3 bandwidth", "l3 read", "l3 write", "l3"), exclude=("bound",))
    gti_dram_cols = find_all_columns(headers, ("gpu memory bandwidth", "gti read", "gti write", "dram bandwidth", "dram read", "dram write", "dram"))

    kernels = []
    for row in rows[1:]:
        if idx_name is None or idx_name >= len(row):
            continue
        name = clean_str(row[idx_name])
        if not name or name.lower() in {"[others]", "total"}:
            continue

        calls = parse_number(row[idx_calls]) if idx_calls is not None and idx_calls < len(row) else None
        total_ms = parse_time_ms(row[idx_total], hdr_total) if idx_total is not None and idx_total < len(row) else None
        avg_ms = parse_time_ms(row[idx_avg], hdr_avg) if idx_avg is not None and idx_avg < len(row) else None
        if avg_ms is None and total_ms is not None and calls:
            avg_ms = total_ms / calls

        active = parse_number(row[idx_active]) if idx_active is not None and idx_active < len(row) else None
        stalled = parse_number(row[idx_stalled]) if idx_stalled is not None and idx_stalled < len(row) else None
        idle = parse_number(row[idx_idle]) if idx_idle is not None and idx_idle < len(row) else None
        occ = parse_number(row[idx_occ]) if idx_occ is not None and idx_occ < len(row) else None

        slm_bw = sum_bw_columns(row, slm_cols)
        l3_bw = sum_bw_columns(row, l3_cols)
        gti_dram_bw = sum_bw_columns(row, gti_dram_cols)

        simd = clean_str(row[idx_simd]) if idx_simd is not None and idx_simd < len(row) else ""
        gws = clean_str(row[idx_gws]) if idx_gws is not None and idx_gws < len(row) else ""
        lws = clean_str(row[idx_lws]) if idx_lws is not None and idx_lws < len(row) else ""
        spill = parse_number(row[idx_spill]) if idx_spill is not None and idx_spill < len(row) else None
        grf = parse_number(row[idx_grf]) if idx_grf is not None and idx_grf < len(row) else None
        barriers = parse_number(row[idx_barriers]) if idx_barriers is not None and idx_barriers < len(row) else None
        atomics = parse_number(row[idx_atomics]) if idx_atomics is not None and idx_atomics < len(row) else None

        kernels.append(
            {
                "name": name,
                "calls": calls,
                "total_ms": total_ms,
                "avg_ms": avg_ms,
                "active": active,
                "stalled": stalled,
                "idle": idle,
                "occ": occ,
                "slm_bw": slm_bw,
                "l3_bw": l3_bw,
                "gti_dram_bw": gti_dram_bw,
                "simd": simd or "-",
                "gws": gws or "-",
                "lws": lws or "-",
                "spill": spill,
                "grf": grf,
                "barriers": barriers,
                "atomics": atomics,
            }
        )

    kernels.sort(key=lambda k: k["total_ms"] if k["total_ms"] is not None else -1.0, reverse=True)
    return kernels


def discover_runs(input_dir):
    """Find (graph, semiring) pairs from kernels_*.csv and summary_*.csv files."""
    pairs = set()
    for prefix in ("kernels_", "summary_"):
        for path in input_dir.glob(f"{prefix}*.csv"):
            stem = path.stem[len(prefix) :]
            for sem in PREFERRED_SEMIRING_ORDER:
                suffix = f"_{sem}"
                if stem.endswith(suffix):
                    pairs.add((stem[: -len(suffix)], sem))
                    break
            else:
                if "_" in stem:
                    graph, sem = stem.rsplit("_", 1)
                    pairs.add((graph, sem))

    def sort_key(pair):
        g, s = pair
        g_idx = PREFERRED_GRAPH_ORDER.index(g) if g in PREFERRED_GRAPH_ORDER else len(PREFERRED_GRAPH_ORDER)
        s_idx = PREFERRED_SEMIRING_ORDER.index(s) if s in PREFERRED_SEMIRING_ORDER else len(PREFERRED_SEMIRING_ORDER)
        return (g_idx, g, s_idx, s)

    return sorted(pairs, key=sort_key)


def weighted_kernel_avg(kernels, field):
    total_w = 0.0
    total_v = 0.0
    for k in kernels:
        v = k.get(field)
        w = k.get("total_ms")
        if v is not None and w is not None and w > 0:
            total_v += v * w
            total_w += w
    return (total_v / total_w) if total_w > 0 else None


def build_summary_block(summary_metrics, kernels):
    """Extract summary fields from summary CSV with fallback to kernel aggregates."""
    gpu_time = lookup_summary(summary_metrics, ("gpu time", "computing task time", "elapsed time"), parse_time_ms, exclude=("%", "elapsed"))
    if gpu_time is None:
        times = [k["total_ms"] for k in kernels if k["total_ms"] is not None]
        gpu_time = sum(times) if times else None

    active = lookup_summary(summary_metrics, ("eu array active", "eu array:active"), exclude=("/", "stalled/idle"))
    stalled = lookup_summary(summary_metrics, ("eu array stalled", "eu array:stalled"), exclude=("/", "stalled/idle"))
    idle = lookup_summary(summary_metrics, ("eu array idle", "eu array:idle"), exclude=("/", "stalled/idle"))
    if active is None:
        active = weighted_kernel_avg(kernels, "active")
    if stalled is None:
        stalled = weighted_kernel_avg(kernels, "stalled")
    if idle is None:
        idle = weighted_kernel_avg(kernels, "idle")
    occ = lookup_summary(summary_metrics, ("eu threads occupancy", "eu thread occupancy", "occupancy"), exclude=("peak", "limit"))
    if occ is None:
        occ = weighted_kernel_avg(kernels, "occ")

    l3_vals = [k["l3_bw"] for k in kernels if k["l3_bw"] is not None]
    gti_vals = [k["gti_dram_bw"] for k in kernels if k["gti_dram_bw"] is not None]

    l3_peak = lookup_summary(summary_metrics, ("l3 bandwidth",), parse_bw_gbs, exclude=("bound", "%"))
    if l3_peak is None and l3_vals:
        l3_peak = max(l3_vals)
    l3_avg = (sum(l3_vals) / len(l3_vals)) if l3_vals else None

    gti_peak = lookup_summary(summary_metrics, ("gti", "dram", "gpu memory bandwidth"), parse_bw_gbs, exclude=("bound", "%"))
    if gti_peak is None and gti_vals:
        gti_peak = max(gti_vals)
    gti_avg = (sum(gti_vals) / len(gti_vals)) if gti_vals else None

    if l3_peak is None and gti_peak is None:
        bw_str = "-"
    else:
        bw_str = f"L3 {fmt_bw(l3_peak)} / {fmt_bw(l3_avg)} GB/s; GTI/DRAM {fmt_bw(gti_peak)} / {fmt_bw(gti_avg)} GB/s"

    return {
        "gpu_time": fmt_ms(gpu_time),
        "eu": f"{fmt_pct(active)} / {fmt_pct(stalled)} / {fmt_pct(idle)}",
        "occ": fmt_pct(occ),
        "bw": bw_str,
    }


def generate_report(input_dir, output_path):
    runs = discover_runs(input_dir)
    lines = ["# Intel VTune GPU Hotspots Report (`spla` mxm)", ""]

    if not runs:
        lines.append(f"No VTune CSV files found in `{input_dir}`.")
        output_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
        return

    run_data = []
    for graph, semiring in runs:
        summary = parse_summary_csv(input_dir / f"summary_{graph}_{semiring}.csv")
        kernels = parse_kernels_csv(input_dir / f"kernels_{graph}_{semiring}.csv")
        run_data.append((graph, semiring, summary, kernels))

    lines.extend(
        [
            "## Overview (Top Kernels)",
            "",
            "| Run | Kernel | Calls | Total (ms) | EU Active | EU Stalled | EU Idle | Occupancy | L3 BW (GB/s) | GTI/DRAM R+W (GB/s) | Spill | GRF | Barriers | Atomics |",
            "| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
        ]
    )

    for graph, semiring, _, kernels in run_data:
        targets = OVERVIEW_KERNELS_COPAPERS if graph == "coPapersDBLP" else OVERVIEW_KERNELS_DEFAULT
        run_label = f"{graph}/{semiring}"
        matched_any = False
        for target in targets:
            for k in kernels:
                if target in k["name"]:
                    matched_any = True
                    lines.append(
                        f"| {run_label} | `{k['name']}` | {fmt_int(k['calls'])} | {fmt_ms(k['total_ms'])} "
                        f"| {fmt_pct(k['active'])} | {fmt_pct(k['stalled'])} | {fmt_pct(k['idle'])} "
                        f"| {fmt_pct(k['occ'])} | {fmt_bw(k['l3_bw'])} | {fmt_bw(k['gti_dram_bw'])} "
                        f"| {fmt_int(k['spill'])} | {fmt_int(k['grf'])} | {fmt_int(k['barriers'])} | {fmt_int(k['atomics'])} |"
                    )
        if not matched_any and kernels:
            k = kernels[0]
            lines.append(
                f"| {run_label} | `{k['name']}` | {fmt_int(k['calls'])} | {fmt_ms(k['total_ms'])} "
                f"| {fmt_pct(k['active'])} | {fmt_pct(k['stalled'])} | {fmt_pct(k['idle'])} "
                f"| {fmt_pct(k['occ'])} | {fmt_bw(k['l3_bw'])} | {fmt_bw(k['gti_dram_bw'])} "
                f"| {fmt_int(k['spill'])} | {fmt_int(k['grf'])} | {fmt_int(k['barriers'])} | {fmt_int(k['atomics'])} |"
            )

    for graph, semiring, summary_metrics, kernels in run_data:
        s = build_summary_block(summary_metrics, kernels)
        lines.extend(
            [
                "",
                f"## {graph}/{semiring}",
                "",
                "### Summary (Device / Run)",
                f"- **GPU Time (ms):** {s['gpu_time']}",
                f"- **EU Active / Stalled / Idle:** {s['eu']}",
                f"- **Average Occupancy:** {s['occ']}",
                f"- **Peak / Avg L3 & GTI/DRAM BW:** {s['bw']}",
                "",
                "### Kernels Breakdown",
                "| Kernel | Calls | Total (ms) | Avg (ms) | EU Active | EU Stalled | EU Idle | Occupancy | SLM BW (GB/s) | L3 BW (GB/s) | GTI/DRAM BW (GB/s) | SIMD | GWS | LWS | Spill | GRF | Barriers | Atomics |",
                "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- | ---: | ---: | ---: | ---: |",
            ]
        )

        if not kernels:
            lines.append("| - | - | - | - | - | - | - | - | - | - | - | - | - | - | - | - | - | - |")
        else:
            for k in kernels:
                lines.append(
                    f"| `{k['name']}` | {fmt_int(k['calls'])} | {fmt_ms(k['total_ms'])} | {fmt_ms(k['avg_ms'])} "
                    f"| {fmt_pct(k['active'])} | {fmt_pct(k['stalled'])} | {fmt_pct(k['idle'])} "
                    f"| {fmt_pct(k['occ'])} | {fmt_bw(k['slm_bw'])} | {fmt_bw(k['l3_bw'])} "
                    f"| {fmt_bw(k['gti_dram_bw'])} | {k['simd']} | {k['gws']} | {k['lws']} "
                    f"| {fmt_int(k['spill'])} | {fmt_int(k['grf'])} | {fmt_int(k['barriers'])} | {fmt_int(k['atomics'])} |"
                )

    output_path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main():
    bench_dir = Path(__file__).resolve().parent
    parser = argparse.ArgumentParser(description="Generate Markdown report from VTune GPU Hotspots CSVs.")
    parser.add_argument(
        "--input-dir",
        type=Path,
        default=bench_dir / "vtune_results",
        help="Directory containing summary_*.csv and kernels_*.csv",
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=bench_dir / "vtune_mxm_report.md",
        help="Output Markdown report path",
    )
    args = parser.parse_args()
    generate_report(args.input_dir, args.output)
    print(f"Generated {args.output}")


if __name__ == "__main__":
    main()
