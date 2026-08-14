#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

# Planning, aggregation, and help are pure Python operations and should not
# require network access or a compiler. Build only before an actual run.
if [[ "${1:-}" == "run" ]]; then
  "$script_dir/testu01/build.sh"
fi

export PYTHONPATH="$script_dir/testu01:$script_dir/xormap_streams${PYTHONPATH:+:$PYTHONPATH}"
exec python3 -m xormap_testu01 "$@"
