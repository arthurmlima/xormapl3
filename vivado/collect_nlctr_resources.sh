#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "usage: $0 RESULTS_ROOT OUT.csv" >&2
  exit 2
fi

results_root=$1
outfile=$2
widths=(64 96 128 160 192 224 256)

printf 'Mode,K,CounterBits,SliceLUTs,Registers,BRAMTiles,DSPs,DataPath_ns,Fmax_MHz,Throughput_Gbps\n' > "$outfile"

for k in "${widths[@]}"; do
  result_dir="$results_root/k${k}_nlctr_lut6"
  util="$result_dir/utilization_route.rpt"
  timing="$result_dir/timing_paths.rpt"
  luts=$(awk -F'|' '/\| Slice LUTs / {gsub(/ /,"",$3); print $3; exit}' "$util")
  regs=$(awk -F'|' '/\| Slice Registers / {gsub(/ /,"",$3); print $3; exit}' "$util")
  brams=$(awk -F'|' '/\| Block RAM Tile / {gsub(/ /,"",$3); print $3; exit}' "$util")
  dsps=$(awk -F'|' '/\| DSPs / {gsub(/ /,"",$3); print $3; exit}' "$util")
  delay=$(sed -n -E 's/.*Data Path Delay:[[:space:]]+([0-9.]+)ns.*/\1/p' "$timing" | head -1)
  fmax=$(awk -v d="$delay" 'BEGIN {printf "%.3f", 1000/d}')
  throughput=$(awk -v k="$k" -v f="$fmax" 'BEGIN {printf "%.3f", k*f/1000}')
  printf 'nlctr,%s,64,%s,%s,%s,%s,%s,%s,%s\n' \
    "$k" "$luts" "$regs" "$brams" "$dsps" "$delay" "$fmax" "$throughput" >> "$outfile"
done

echo "Wrote $outfile"
