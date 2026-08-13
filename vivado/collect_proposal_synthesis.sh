#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "usage: $0 RESULTS_ROOT OUT.csv" >&2
  exit 2
fi

results_root=$1
outfile=$2
widths=(64 96 128 160 192 224 256)
modes=(baseline ranked_linear shear chi3 chi nl_antidiag nlmap filter nlctr)

printf 'Mode,K,SliceLUTs,Registers,BRAMTiles,DSPs,SynthDataPath_ns,SynthFmax_MHz\n' > "$outfile"

for k in "${widths[@]}"; do
  for mode in "${modes[@]}"; do
    result_dir="$results_root/k${k}_${mode}"
    util="$result_dir/utilization_synth.rpt"
    timing="$result_dir/timing_synth_paths.rpt"
    luts=$(awk -F'|' '/\| Slice LUTs\*?[[:space:]]+\|/ {gsub(/ /,"",$3); print $3; exit}' "$util")
    regs=$(awk -F'|' '/\| Slice Registers[[:space:]]+\|/ {gsub(/ /,"",$3); print $3; exit}' "$util")
    brams=$(awk -F'|' '/\| Block RAM Tile / {gsub(/ /,"",$3); print $3; exit}' "$util")
    dsps=$(awk -F'|' '/\| DSPs / {gsub(/ /,"",$3); print $3; exit}' "$util")
    delay=$(awk 'match($0,/Data Path Delay:[[:space:]]+([0-9.]+)ns/,a) {print a[1]; exit}' "$timing")
    fmax=$(awk -v d="$delay" 'BEGIN {if (d > 0) printf "%.3f", 1000/d; else print ""}')
    printf '%s,%s,%s,%s,%s,%s,%s,%s\n' \
      "$mode" "$k" "$luts" "$regs" "$brams" "$dsps" "$delay" "$fmax" >> "$outfile"
  done
done

echo "Wrote $outfile"
