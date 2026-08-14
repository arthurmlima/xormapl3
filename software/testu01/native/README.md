# Native XORmap/TestU01 bridge

This executable supplies TestU01 with a live, clock-exact XORmap generator.
It does not write an intermediate bitstream. Every TestU01 callback receives
the next 32 consecutive selected bits, with the first stream bit in bit 31.

Build it against an installed TestU01 tree:

```sh
make TESTU01_PREFIX=/path/to/testu01/prefix
```

Run a battery:

```sh
./xormap_testu01 --config setup.conf --battery smallcrush
./xormap_testu01 --config setup.conf --battery rabbit --nbits 1000000000
./xormap_testu01 --config setup.conf --battery alphabit --nbits 1000000000 --r 0 --s 32
./xormap_testu01 --config setup.conf --battery blockalphabit --nbits 1000000000 --r 0 --s 32
./xormap_testu01 --config setup.conf --battery dump --dump-words 16
```

`crush` and `bigcrush` are also accepted. `nbits` must be at most 2^53 so
that TestU01's `double` bit-count API receives it exactly. `r` and `s` select
the TestU01 bit window and default to 0 and 32.

## Configuration format

The configuration is deliberately trivial for both Python and C to parse:

```text
format=xormap-testu01-v1
mode=chi3
width=64
counter_width=64
serialization=all-msb
seed=0123456789ABCDEF
burn_in_cycles=0
row=0000000000000001
# ... exactly `width` rows, output bit 0 first
```

The repeated `row` values are the linear transition masks. The producer must
write the paper matrix for `baseline`, the primitive transition matrix for
`filter`, and the rank-completed matrix for the other modes. This keeps the
native bridge independent of MATLAB/Python matrix construction while making
the exact tested transition auditable in each saved configuration.

Supported serializations are `all-msb`, `all-lsb`, `lane:N`,
`slice-msb:HI:LO`, and `slice-lsb:HI:LO`. A clock transition happens before
the first selected output word, matching the software/RTL stream contract.
Burn-in transitions are discarded first. The nonlinear-counter LFSR starts
at one, as it does in the generated RTL.

The executable emits parse-stable lines beginning with
`XORMAP_TESTU01_BEGIN`, `XORMAP_TESTU01_RESULT`,
`XORMAP_TESTU01_DUMP`, and `XORMAP_TESTU01_END`. Test names are encoded as
hexadecimal bytes so that spaces and punctuation cannot break parsing.
For `blockalphabit`, the bridge expands the same public TestU01 loop over
block sizes 1, 2, 4, 8, 16, and 32. It emits each result array before TestU01
overwrites it. Those markers include unique `index`, per-block `local_index`,
and `block` fields.
