#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 4 ]]; then
  echo "usage: $0 K PERIOD_NS OUT.csv RESULT_DIR..." >&2
  exit 2
fi

k=$1
period_ns=$2
outfile=$3
shift 3

printf 'Mode,K,SliceLUTs,Registers,DSPs,DataPath_ns,Fmax_MHz,VccintDynamic_mW,Energy_pJ_per_bit,SAIFMatched\n' > "$outfile"

for result_dir in "$@"; do
  mode=${result_dir##*/k${k}_}
  util="$result_dir/utilization_route.rpt"
  timing="$result_dir/timing_paths.rpt"
  xpe="$result_dir/power_timing_saif.xpe"
  power="$result_dir/power_timing_saif.rpt"

  luts=$(awk -F'|' '/\| Slice LUTs / {gsub(/ /,"",$3); print $3; exit}' "$util")
  regs=$(awk -F'|' '/\| Slice Registers / {gsub(/ /,"",$3); print $3; exit}' "$util")
  dsps=$(awk -F'|' '/\| DSPs / {gsub(/ /,"",$3); print $3; exit}' "$util")
  delay=$(sed -n -E 's/.*Data Path Delay:[[:space:]]+([0-9.]+)ns.*/\1/p' "$timing" | head -1)
  dynamic_w=$(sed -n -E 's/.*SOURCE name="Vccint"[^>]*icc="([0-9.]+)".*/\1/p' "$xpe" | head -1)
  matched=$(sed -n -E 's/.*Design Nets Matched[[:space:]]*\|[[:space:]]*([^|]+).*/\1/p' "$power" | head -1 | tr -d ' ')

  fmax=$(awk -v d="$delay" 'BEGIN {printf "%.3f", 1000/d}')
  dynamic_mw=$(awk -v p="$dynamic_w" 'BEGIN {printf "%.3f", 1000*p}')
  energy=$(awk -v p="$dynamic_w" -v width="$k" -v t="$period_ns" \
      'BEGIN {printf "%.3f", p*t*1e3/width}')

  printf '%s,%s,%s,%s,%s,%s,%s,%s,%s,%s\n' \
    "$mode" "$k" "$luts" "$regs" "$dsps" "$delay" "$fmax" \
    "$dynamic_mw" "$energy" "$matched" >> "$outfile"
done

echo "Wrote $outfile"
