#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "usage: $0 RESULTS_ROOT OUT.csv" >&2
  exit 2
fi

results_root=$1
outfile=$2
modes=(baseline ranked_linear shear chi3 chi nl_antidiag nlmap filter nlctr)

printf 'Mode,K,SliceLUTs,Registers,BRAMTiles,DSPs,DataPath_ns,Fmax_MHz,Throughput_Gbps\n' > "$outfile"

for mode in "${modes[@]}"; do
  result_dir="$results_root/k64_${mode}"
  util="$result_dir/utilization_route.rpt"
  timing="$result_dir/timing_paths.rpt"
  luts=$(awk -F'|' '/\| Slice LUTs\*?[[:space:]]+\|/ {gsub(/ /,"",$3); print $3; exit}' "$util")
  regs=$(awk -F'|' '/\| Slice Registers[[:space:]]+\|/ {gsub(/ /,"",$3); print $3; exit}' "$util")
  brams=$(awk -F'|' '/\| Block RAM Tile / {gsub(/ /,"",$3); print $3; exit}' "$util")
  dsps=$(awk -F'|' '/\| DSPs / {gsub(/ /,"",$3); print $3; exit}' "$util")
  delay=$(awk 'match($0,/Data Path Delay:[[:space:]]+([0-9.]+)ns/,a) {print a[1]; exit}' "$timing")
  fmax=$(awk -v d="$delay" 'BEGIN {printf "%.3f", 1000/d}')
  throughput=$(awk -v f="$fmax" 'BEGIN {printf "%.3f", 64*f/1000}')
  printf '%s,64,%s,%s,%s,%s,%s,%s,%s\n' \
    "$mode" "$luts" "$regs" "$brams" "$dsps" "$delay" "$fmax" "$throughput" >> "$outfile"
done

echo "Wrote $outfile"
