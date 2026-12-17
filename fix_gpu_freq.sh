#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# Lock (or --reset) Intel GPU frequency, SLPC policy, and runtime PM for OpenCL benchmarking
set -euo pipefail

MODE="lock"
TARGET_MHZ_ARG=""
for arg in "$@"; do
    case "$arg" in
        --reset|-r)
            MODE="reset"
            ;;
        -h|--help)
            echo "Usage: $0 [--reset | <freq_mhz>]"
            echo "  Env overrides: DRM_CARD=card1  GPU_FREQ_MHZ=<mhz>"
            exit 0
            ;;
        *)
            TARGET_MHZ_ARG="$arg"
            ;;
    esac
done

detect_intel_card() {
    if [ -n "${DRM_CARD:-}" ] && [ -d "/sys/class/drm/$DRM_CARD" ]; then
        echo "$DRM_CARD"
        return 0
    fi
    for card_path in /sys/class/drm/card[0-9]*; do
        [ -d "$card_path" ] || continue
        case "$(basename "$card_path")" in
            *-*) continue ;;
        esac
        if [ -r "$card_path/device/vendor" ] && grep -qi "0x8086" "$card_path/device/vendor"; then
            if [ -e "$card_path/gt_max_freq_mhz" ] || [ -d "$card_path/gt/gt0" ]; then
                basename "$card_path"
                return 0
            fi
        fi
    done
    return 1
}

write_sysfs() {
    local val="$1"
    local path="$2"
    if [ -e "$path" ]; then
        printf '%s\n' "$val" | sudo tee "$path" > /dev/null 2>&1 || true
    fi
}

clamp() {
    local val="$1" lo="$2" hi="$3"
    if [ "$val" -lt "$lo" ]; then
        echo "$lo"
    elif [ "$val" -gt "$hi" ]; then
        echo "$hi"
    else
        echo "$val"
    fi
}

CARD="$(detect_intel_card || true)"
if [ -z "$CARD" ]; then
    echo "ERROR: No Intel DRM GPU card with frequency sysfs controls found under /sys/class/drm." >&2
    exit 1
fi

CARD_DIR="/sys/class/drm/$CARD"
RPN="$(cat "$CARD_DIR/gt_RPn_freq_mhz" 2>/dev/null || cat "$CARD_DIR/gt/gt0/rps_RPn_freq_mhz")"
RP0="$(cat "$CARD_DIR/gt_RP0_freq_mhz" 2>/dev/null || cat "$CARD_DIR/gt/gt0/rps_RP0_freq_mhz")"

if [ "$MODE" = "reset" ]; then
    sudo -v
    write_sysfs auto "$CARD_DIR/device/power/control"
    for gt_dir in "$CARD_DIR"/gt/gt*; do
        [ -d "$gt_dir" ] || continue
        write_sysfs power_saving "$gt_dir/slpc_power_profile"
        write_sysfs 0 "$gt_dir/slpc_ignore_eff_freq"
        write_sysfs "$RPN" "$gt_dir/rps_min_freq_mhz"
        write_sysfs "$RP0" "$gt_dir/rps_max_freq_mhz"
        write_sysfs "$RP0" "$gt_dir/rps_boost_freq_mhz"
    done
    write_sysfs "$RPN" "$CARD_DIR/gt_min_freq_mhz"
    write_sysfs "$RP0" "$CARD_DIR/gt_max_freq_mhz"
    write_sysfs "$RP0" "$CARD_DIR/gt_boost_freq_mhz"
    echo "GPU ($CARD) settings restored to defaults ($RPN..$RP0 MHz, power_saving, runtime PM auto)."
    exit 0
fi

sudo -v

TARGET_MHZ="${TARGET_MHZ_ARG:-${GPU_FREQ_MHZ:-$RP0}}"
TARGET_MHZ="$(clamp "$TARGET_MHZ" "$RPN" "$RP0")"

# Keep GPU device powered on (disable PCI runtime suspend between iterations)
write_sysfs on "$CARD_DIR/device/power/control"

# Configure per-GT SLPC and RPS limits (Intel i915 GuC/SLPC)
for gt_dir in "$CARD_DIR"/gt/gt*; do
    [ -d "$gt_dir" ] || continue
    gt_rpn="$(cat "$gt_dir/rps_RPn_freq_mhz" 2>/dev/null || echo "$RPN")"
    gt_rp0="$(cat "$gt_dir/rps_RP0_freq_mhz" 2>/dev/null || echo "$RP0")"
    gt_target="$(clamp "$TARGET_MHZ" "$gt_rpn" "$gt_rp0")"

    write_sysfs base "$gt_dir/slpc_power_profile"
    write_sysfs 1 "$gt_dir/slpc_ignore_eff_freq"
    write_sysfs "$gt_rpn" "$gt_dir/rps_min_freq_mhz"
    write_sysfs "$gt_rp0" "$gt_dir/rps_max_freq_mhz"
    write_sysfs "$gt_target" "$gt_dir/rps_boost_freq_mhz"
    write_sysfs "$gt_target" "$gt_dir/rps_max_freq_mhz"
    write_sysfs "$gt_target" "$gt_dir/rps_min_freq_mhz"
done

# Mirror lock on card-level sysfs nodes
write_sysfs "$RPN" "$CARD_DIR/gt_min_freq_mhz"
write_sysfs "$RP0" "$CARD_DIR/gt_max_freq_mhz"
write_sysfs "$TARGET_MHZ" "$CARD_DIR/gt_boost_freq_mhz"
write_sysfs "$TARGET_MHZ" "$CARD_DIR/gt_max_freq_mhz"
write_sysfs "$TARGET_MHZ" "$CARD_DIR/gt_min_freq_mhz"

echo "GPU frequency locked ($CARD):"
echo "  bounds=[$RPN..$RP0] MHz target=${TARGET_MHZ} MHz min=$(cat "$CARD_DIR/gt_min_freq_mhz" 2>/dev/null || echo n/a) max=$(cat "$CARD_DIR/gt_max_freq_mhz" 2>/dev/null || echo n/a) boost=$(cat "$CARD_DIR/gt_boost_freq_mhz" 2>/dev/null || echo n/a) cur=$(cat "$CARD_DIR/gt_cur_freq_mhz" 2>/dev/null || echo n/a) power=$(cat "$CARD_DIR/device/power/control" 2>/dev/null || echo n/a)"
if [ -r "$CARD_DIR/gt/gt0/slpc_ignore_eff_freq" ]; then
    echo "  gt0 slpc_ignore_eff_freq=$(cat "$CARD_DIR/gt/gt0/slpc_ignore_eff_freq") slpc_power_profile=$(cat "$CARD_DIR/gt/gt0/slpc_power_profile")"
fi
