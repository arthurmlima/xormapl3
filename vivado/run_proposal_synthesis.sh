#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 || $# -gt 3 ]]; then
  echo "usage: $0 PERIOD_NS RESULTS_ROOT [PART]" >&2
  exit 2
fi

period_ns=$1
results_root=$(realpath -m "$2")
part=${3:-xc7z007sclg225-1}
repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
script_dir="$repo_root/vivado"
read -r -a widths <<< "${XORMAP_WIDTHS:-64 96 128 160 192 224 256}"
read -r -a modes <<< "${XORMAP_MODES:-baseline ranked_linear shear chi3 chi nl_antidiag nlmap filter nlctr}"

for k in "${widths[@]}"; do
  for mode in "${modes[@]}"; do
    hdl="$repo_root/Matlab/generated/proposals/$mode/Ben_xormap_${k}_${mode}.vhd"
    top="Ben_xormap_${k}_${mode}"
    outdir="$results_root/k${k}_${mode}"
    if [[ -s "$outdir/utilization_synth.rpt" && \
          -s "$outdir/timing_synth_paths.rpt" ]]; then
      echo "SKIP mode=$mode K=$k (reports already exist)"
      continue
    fi
    mkdir -p "$outdir/vivado_tmp"
    echo "SYNTHESIS mode=$mode K=$k"
    XILINX_LOCAL_USER_DATA=no vivado -mode batch -notrace \
      -tempDir "$outdir/vivado_tmp" \
      -journal "$outdir/synth.jou" -log "$outdir/synth.log" \
      -source "$script_dir/synth_proposal.tcl" \
      -tclargs "$hdl" "$top" "$outdir" "$period_ns" "$part"
  done
done
