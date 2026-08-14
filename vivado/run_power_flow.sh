#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 5 && $# -ne 6 ]]; then
  echo "usage: $0 HDL TOP K OUTDIR PERIOD_NS [PART]" >&2
  exit 2
fi

hdl=$(realpath -m "$1")
top=$2
k=$3
outdir=$(realpath -m "$4")
period_ns=$5
part=${6:-xc7z007sclg225-1}

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
mkdir -p "$outdir" "$outdir/vivado_tmp" "$outdir/sim"

period_ps=$(awk -v p="$period_ns" 'BEGIN { printf "%d", p*1000 }')
simulation_threads=${XORMAP_VIVADO_THREADS:-8}

XILINX_LOCAL_USER_DATA=no vivado -mode batch -notrace \
  -tempDir "$outdir/vivado_tmp" \
  -journal "$outdir/route.jou" -log "$outdir/route.log" \
  -source "$script_dir/route_core.tcl" \
  -tclargs "$hdl" "$top" "$outdir" "$period_ns" "$part"

pushd "$outdir/sim" >/dev/null
xvlog --nolog --work timinglib \
  -d XORMAP_K="$k" -d PERIOD_PS="$period_ps" \
  "$outdir/post_timesim.v" "$script_dir/tb_post.v"
xelab --debug typical --maxdelay --transport_int_delays --nolog \
  -mt "$simulation_threads" \
  -L simprims_ver -L secureip -s timing_sim \
  timinglib.tb_post timinglib.glbl

raw_saif="$outdir/timing.saif"
XORMAP_PERIOD_NS="$period_ns" XORMAP_SAIF="$raw_saif" \
  xsim timing_sim --nolog --tclbatch "$script_dir/capture_saif.tcl"
popd >/dev/null

# XSIM escapes synthesized Verilog identifiers with a trailing space. Vivado's
# SAIF reader expects the same identifiers without that delimiter.
clean_saif="$outdir/timing_clean.saif"
cp "$raw_saif" "$clean_saif"
sed -i -E 's/^([[:space:]]*)\(\\\\(.*)\\  \(T0/\1(\2 (T0/' "$clean_saif"

XILINX_LOCAL_USER_DATA=no vivado -mode batch -notrace \
  -tempDir "$outdir/vivado_tmp" \
  -journal "$outdir/power.jou" -log "$outdir/power.log" \
  -source "$script_dir/annotate_power.tcl" \
  -tclargs "$outdir/routed.dcp" "$clean_saif" "$outdir"

power_report="$outdir/power_timing_saif.rpt"
if ! grep -Eq '\| Design Nets Matched +\| 100%' "$power_report"; then
  echo "error: timing SAIF did not annotate 100% of design nets" >&2
  exit 1
fi
if ! grep -Eq '\| Confidence Level +\| High' "$power_report"; then
  echo "error: Vivado power confidence is not High" >&2
  exit 1
fi

echo "Completed routed timing-SAIF flow: $outdir"
