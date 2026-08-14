#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
build_root=${XORMAP_TESTU01_BUILD_ROOT:-"$script_dir/.build"}
source_dir="$build_root/TestU01-2009"
prefix=${TESTU01_PREFIX:-"$build_root/install"}
workers=${TESTU01_BUILD_WORKERS:-$(getconf _NPROCESSORS_ONLN 2>/dev/null || nproc)}

source_url=https://github.com/umontreal-simul/TestU01-2009.git
source_commit=57e98bf33880daedc930739c81e39b89a8d24dba
testu01_version=1.2.3
testu01_cflags=${TESTU01_CFLAGS:--O2}
stamp_config="$prefix/.xormap-testu01-build.conf"
stamp_hashes="$prefix/.xormap-testu01-libraries.sha256"

if [[ ! "$workers" =~ ^[1-9][0-9]*$ ]]; then
  echo "TESTU01_BUILD_WORKERS must be a positive integer" >&2
  exit 2
fi

mkdir -p "$build_root" "$prefix"

if [[ ! -d "$source_dir/.git" ]]; then
  git init "$source_dir"
fi
if ! git -C "$source_dir" remote get-url origin >/dev/null 2>&1; then
  git -C "$source_dir" remote add origin "$source_url"
fi

# A network interruption can leave the just-initialized repository without a
# commit. Retry that exact bootstrap on the next invocation instead of
# treating the recoverable cache as an unexpected source revision.
if ! git -C "$source_dir" rev-parse --verify HEAD >/dev/null 2>&1; then
  git -C "$source_dir" fetch --depth 1 origin "$source_commit"
  git -C "$source_dir" checkout --detach FETCH_HEAD
fi

actual_url=$(git -C "$source_dir" remote get-url origin)
if [[ "$actual_url" != "$source_url" ]]; then
  echo "unexpected TestU01 origin: $actual_url" >&2
  echo "expected origin: $source_url" >&2
  exit 2
fi
actual_commit=$(git -C "$source_dir" rev-parse HEAD)
if [[ "$actual_commit" != "$source_commit" ]]; then
  echo "unexpected TestU01 source revision: $actual_commit" >&2
  echo "expected pinned revision: $source_commit" >&2
  exit 2
fi
if ! git -C "$source_dir" diff --quiet -- '*.c' '*.h' '*.tex'; then
  echo "refusing modified TestU01 statistical source at $source_dir" >&2
  git -C "$source_dir" diff --name-only -- '*.c' '*.h' '*.tex' >&2
  exit 2
fi

compiler=${CC:-cc}
if [[ "$compiler" == *[[:space:]]* ]]; then
  echo "CC must name one compiler executable without arguments" >&2
  exit 2
fi
compiler_id=$("$compiler" --version 2>/dev/null | sed -n '1p')
desired_stamp=$(printf '%s\n' \
  "source_url=$source_url" \
  "source_commit=$source_commit" \
  "testu01_version=$testu01_version" \
  "configure=--disable-shared" \
  "cflags=$testu01_cflags" \
  "compiler=$compiler_id")

libraries=(lib/libtestu01.a lib/libprobdist.a lib/libmylib.a)
rebuild=0
if [[ ! -f "$stamp_config" ]] ||
   [[ "$(<"$stamp_config")" != "$desired_stamp" ]] ||
   [[ ! -f "$stamp_hashes" ]]; then
  rebuild=1
else
  for library in "${libraries[@]}"; do
    if [[ ! -f "$prefix/$library" ]]; then
      rebuild=1
    fi
  done
  if ((rebuild == 0)) &&
     ! (cd "$prefix" && sha256sum --check --status "$stamp_hashes"); then
    rebuild=1
  fi
fi

if ((rebuild)); then
  (
    cd "$source_dir/include"
    bash ./makedef
  )
  (
    cd "$source_dir"
    autoreconf --install --force
    ./configure --prefix="$prefix" --disable-shared CFLAGS="$testu01_cflags"
    make -j"$workers"
    make install
  )
  printf '%s\n' "$desired_stamp" >"$stamp_config.tmp"
  mv "$stamp_config.tmp" "$stamp_config"
  (
    cd "$prefix"
    sha256sum "${libraries[@]}" >"$stamp_hashes.tmp"
    mv "$stamp_hashes.tmp" "$stamp_hashes"
  )
fi

make -B -C "$script_dir/native" \
  TESTU01_PREFIX="$prefix" \
  TESTU01_SOURCE_COMMIT="$source_commit" \
  TESTU01_VERSION="$testu01_version" \
  BUILD_WORKERS="$workers"

echo "TestU01 source: $source_url"
echo "TestU01 commit: $source_commit"
echo "TestU01 version: $testu01_version"
echo "TestU01 prefix: $prefix"
echo "Native driver: $script_dir/native/xormap_testu01"
