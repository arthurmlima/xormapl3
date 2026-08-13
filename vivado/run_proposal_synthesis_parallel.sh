#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 || $# -gt 3 ]]; then
  echo "usage: $0 PERIOD_NS RESULTS_ROOT [PART]" >&2
  exit 2
fi

period_ns=$1
results_root=$2
part=${3:-xc7z007sclg225-1}
script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

XORMAP_MODES="baseline ranked_linear shear" \
  "$script_dir/run_proposal_synthesis.sh" "$period_ns" "$results_root" "$part" &
pid_controls=$!
XORMAP_MODES="chi3 chi nl_antidiag" \
  "$script_dir/run_proposal_synthesis.sh" "$period_ns" "$results_root" "$part" &
pid_nonlinear=$!
XORMAP_MODES="nlmap filter nlctr" \
  "$script_dir/run_proposal_synthesis.sh" "$period_ns" "$results_root" "$part" &
pid_package=$!

status=0
wait "$pid_controls" || status=$?
wait "$pid_nonlinear" || status=$?
wait "$pid_package" || status=$?
exit "$status"
