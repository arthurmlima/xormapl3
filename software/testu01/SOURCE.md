# TestU01 source provenance

This integration builds the upstream **TestU01 1.2.3** 32-bit library from
the Université de Montréal simulation group's public repository.  Upstream
currently describes this as the official version; a replacement 64-bit
version is under development but was not released when this integration was
prepared (14 August 2026).

| Item | Pinned value |
| --- | --- |
| Upstream repository | <https://github.com/umontreal-simul/TestU01-2009> |
| Revision | [`57e98bf33880daedc930739c81e39b89a8d24dba`](https://github.com/umontreal-simul/TestU01-2009/commit/57e98bf33880daedc930739c81e39b89a8d24dba) |
| Release | TestU01 1.2.3 (18 August 2009) |
| Licence | Apache License 2.0 |
| Official guide | <https://www.iro.umontreal.ca/~simul/testu01/guideshorttestu01.pdf> |
| Official project/download page | <https://www.iro.umontreal.ca/~simul/testu01/tu01.html> |
| Upstream release/status statement | <https://github.com/umontreal-simul/TestU01-2009/blob/57e98bf33880daedc930739c81e39b89a8d24dba/README.md> |

The Université de Montréal pages are the primary documentation/download
location. They may present an interactive anti-bot page to automated clients;
the pinned repository README independently identifies the release and its
official status and links to the same guide.

## Reproducible build

`build.sh` initializes a shallow Git checkout under the ignored
`software/testu01/.build/` directory, fetches the exact object named above,
checks that `HEAD` equals the pinned revision, and performs a static local
installation.  It then builds the repository's native adapter.  No upstream
source is copied into this repository and no patch is applied to TestU01.

```bash
TESTU01_BUILD_WORKERS=24 software/testu01/build.sh
git -C software/testu01/.build/TestU01-2009 rev-parse HEAD
```

The second command must print exactly:

```text
57e98bf33880daedc930739c81e39b89a8d24dba
```

`TESTU01_PREFIX` may point at an existing compatible TestU01 installation,
but archival runs should use the pinned build so the source revision is
unambiguous.  Preserve the generated campaign manifest, native command,
compiler version, platform information, and raw TestU01 output with results.

## Local code boundary

The files under `native/` are an adapter, not modified TestU01 statistical
tests. They translate the XORmap clock-level generator and serialization
contract into TestU01's `unif01_Gen` interface, then call the upstream
`bbattery` functions. The Python package plans isolated jobs, invokes that
adapter, and records and aggregates TestU01 output.

There is one deliberate adapter-level expansion for result capture.
`bbattery_BlockAlphabit` stores results in global arrays that are overwritten
on each block-size iteration. The adapter therefore mirrors its public outer
loop from the pinned
[`bbattery.c`](https://github.com/umontreal-simul/TestU01-2009/blob/57e98bf33880daedc930739c81e39b89a8d24dba/testu01/bbattery.c)
exactly: for `L=1,2,4,...<=min(32,s)`, it calls upstream
`unif01_CreateBitBlockGen`, upstream `bbattery_Alphabit` with the same
`nb/r/s`, records that result array, and deletes the wrapper. Generator state
continues across iterations just as in the upstream function. This local loop
is pinned to the source revision above; the statistical tests and Alphabit
battery remain upstream code.

## Updating the pin

Do not silently track a branch.  To update TestU01:

1. Review the upstream changelog, commits, open defects, and API differences.
2. Change the full revision in `build.sh` and this file together.
3. Rebuild from an empty `.build` directory.
4. Run the Python unit tests and native/Python dump-equivalence test.
5. Run the smoke campaign and compare its manifests and raw reports.
6. Give the new results a distinct campaign name; never merge them into data
   produced by another TestU01 revision.
