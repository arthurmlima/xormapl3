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
read -r -a modes <<< "${XORMAP_MODES:-baseline ranked_linear shear chi3 chi nl_antidiag nlmap filter nlctr}"

for mode in "${modes[@]}"; do
  hdl="$repo_root/Matlab/generated/proposals/$mode/Ben_xormap_64_${mode}.vhd"
  top="Ben_xormap_64_${mode}"
  outdir="$results_root/k64_${mode}"
  if [[ -s "$outdir/utilization_route.rpt" && \
        -s "$outdir/timing_paths.rpt" ]]; then
    echo "SKIP ROUTE mode=$mode K=64 (reports already exist)"
    continue
  fi
  mkdir -p "$outdir/vivado_tmp"
  echo "ROUTE mode=$mode K=64"
  XILINX_LOCAL_USER_DATA=no vivado -mode batch -notrace \
    -tempDir "$outdir/vivado_tmp" \
    -journal "$outdir/route.jou" -log "$outdir/route.log" \
    -source "$script_dir/route_core.tcl" \
    -tclargs "$hdl" "$top" "$outdir" "$period_ns" "$part"
done
