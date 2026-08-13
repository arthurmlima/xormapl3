#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 3 ]]; then
    echo "usage: $0 CAMPAIGN.json [RESULTS_ROOT] [WORKERS]" >&2
    exit 2
fi

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
repository=$(cd "$script_dir/.." && pwd)
spec=$(realpath "$1")
results_root=${2:-"$repository/results"}
workers=${3:-$(nproc)}
name=$(python3 -c 'import json,sys; from pathlib import Path; data=json.load(open(sys.argv[1])); print(data.get("name") or Path(sys.argv[1]).stem)' "$spec")

export PYTHONPATH="$script_dir/xormap_streams:$script_dir/nist_sts"

python3 -m xormap_streams plan --spec "$spec" --discard-individual
python3 -m xormap_streams campaign \
    --spec "$spec" \
    --output-root "$results_root/bitstreams" \
    --workers "$workers" \
    --discard-individual
python3 -m xormap_nist build --workers "$workers"
python3 -m xormap_nist campaign \
    --manifest "$results_root/bitstreams/$name/campaign_manifest.json" \
    --output-root "$results_root/nist_sts" \
    --workers "$workers"
