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
widths=(64 96 128 160 192 224 256)

for k in "${widths[@]}"; do
  hdl="$repo_root/Matlab/generated/Ben_xormap_${k}_nlctr.vhd"
  top="Ben_xormap_${k}_nlctr"
  outdir="$results_root/k${k}_nlctr_lut6"
  mkdir -p "$outdir/vivado_tmp"
  XILINX_LOCAL_USER_DATA=no vivado -mode batch -notrace \
    -tempDir "$outdir/vivado_tmp" \
    -journal "$outdir/route.jou" -log "$outdir/route.log" \
    -source "$script_dir/route_core.tcl" \
    -tclargs "$hdl" "$top" "$outdir" "$period_ns" "$part"
done
