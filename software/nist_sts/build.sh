#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
workers=${1:-$(nproc)}
mkdir -p "$script_dir/vendor/obj"
make -C "$script_dir/vendor" -j"$workers" assess
