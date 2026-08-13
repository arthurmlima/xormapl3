#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 5 || $# -gt 6 ]]; then
  echo "usage: $0 HDL TOP K VECTOR_FILE WORKDIR [filter]" >&2
  exit 2
fi

hdl=$(realpath -m "$1")
top=$2
k=$3
vectors=$(realpath -m "$4")
workdir=$(realpath -m "$5")
interface=${6:-state}
script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

defines=(-d XORMAP_K="$k" -d DUT_TOP="$top")
if [[ "$interface" == filter ]]; then
  defines+=(-d XORMAP_FILTER=1)
elif [[ "$interface" != state ]]; then
  echo "interface must be 'state' or 'filter'" >&2
  exit 2
fi

mkdir -p "$workdir"
pushd "$workdir" >/dev/null
cp "$vectors" vectors.txt
xvhdl --2008 --nolog --work work "$hdl"
xvlog --nolog --work work "${defines[@]}" \
  "$script_dir/tb_behavior.v"
xelab --debug typical --nolog -s behavior_sim work.tb_behavior
xsim behavior_sim --nolog -runall | tee behavioral.log
popd >/dev/null
