#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "usage: $0 K [VECTOR_COUNT]" >&2
  exit 2
fi

k=$1
vector_count=${2:-128}
repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
generator_dir="$repo_root/Matlab/proposal_generators"
vector_root="$repo_root/results/vivado/proposals/vectors"
sim_root="$repo_root/results/vivado/proposals/sim"
modes=(baseline ranked_linear shear chi3 chi nl_antidiag nlmap filter nlctr)

matlab -batch "addpath('$generator_dir'); generate_reference_vectors($k,$vector_count,'$vector_root');"

for mode in "${modes[@]}"; do
  interface=state
  if [[ "$mode" == filter ]]; then interface=filter; fi
  "$repo_root/vivado/run_behavioral_test.sh" \
    "$repo_root/Matlab/generated/proposals/$mode/Ben_xormap_${k}_${mode}.vhd" \
    "Ben_xormap_${k}_${mode}" "$k" "$vector_root/k${k}_${mode}.vec" \
    "$sim_root/k${k}_${mode}" "$interface"
done
