#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 3 ]]; then
  echo "usage: $0 PERIOD_NS RESULTS_ROOT OUT.csv" >&2
  exit 2
fi

period_ns=$1
results_root=$2
outfile=$3
script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
widths=(64 96 128 160 192 224 256)

printf 'Mode,K,RankTaps,SliceLUTs,Registers,DSPs,DataPath_ns,Fmax_MHz,Throughput_Gbps,VccintDynamic_mW,Energy_pJ_per_bit,SAIFMatched\n' > "$outfile"

for k in "${widths[@]}"; do
  result_dir="$results_root/k${k}_chi3"
  row_file=$(mktemp)
  trap 'rm -f "$row_file"' EXIT
  "$script_dir/collect_results.sh" "$k" "$period_ns" "$row_file" "$result_dir" >/dev/null
  IFS=, read -r mode width luts regs dsps delay fmax dynamic energy matched < <(tail -n 1 "$row_file")
  rank_taps=1
  if [[ "$k" == 96 || "$k" == 192 ]]; then
    rank_taps=2
  fi
  throughput=$(awk -v width="$width" -v frequency="$fmax" 'BEGIN {printf "%.3f", width*frequency/1000}')
  printf '%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s\n' \
    "$mode" "$width" "$rank_taps" "$luts" "$regs" "$dsps" "$delay" \
    "$fmax" "$throughput" "$dynamic" "$energy" "$matched" >> "$outfile"
  rm -f "$row_file"
  trap - EXIT
done

echo "Wrote $outfile"
