#!/usr/bin/env python3
"""Recheck every sparse primitive-state completion used by the generator."""

from __future__ import annotations

import json
import random
from pathlib import Path

from find_primitive_taps import (minimal_polynomial, paper_rows, primitive,
                                 rank_complete)


COMPLETIONS = {
    16: ([(5, 11)], "1BAFD"),
    32: ([(21, 21)], "1FEE1DCCF"),
    64: ([(2, 47), (22, 57), (35, 28)], "14A76CD7697CC5525"),
    96: ([(34, 47), (81, 2)], "17DCC4BDD56E394A62F81E725"),
    128: ([(59, 75)], "1E31D37019A22E8DF1CA6E077A5C5A58D"),
    160: ([(40, 56), (58, 120)],
          "178CEF9081C9B14D297E073512DC662D039105E21"),
    192: ([(127, 184), (88, 119), (20, 41)],
          "1068462C645D502041BBFFAAFDFAA18F43C641FABD519B581"),
    224: ([(47, 105), (2, 60), (55, 41), (158, 183), (111, 139)],
          "1EC58D38B9AA40A080E05325A74C67279928979AE3287228CA95A19E9"),
    256: ([(197, 103), (187, 235), (155, 244), (240, 158)],
          "171D37E5AF60082A2823BB68B254E47A56905801F4B13A06EE0BF0B1A00C306FD"),
}


def main() -> None:
    factor_file = Path(__file__).parents[2] / "pkg/python-verification/facs.json"
    factors = json.loads(factor_file.read_text())
    for width, (taps, expected_hex) in COMPLETIONS.items():
        rows, _ = rank_complete(paper_rows(width), width)
        for output, raw in taps:
            rows[output] ^= 1 << raw
        polynomial = minimal_polynomial(rows, width, random.Random(12345))
        expected = int(expected_hex, 16)
        assert polynomial == expected, f"K={width}: characteristic polynomial mismatch"
        assert primitive(polynomial, width, [int(x) for x in factors[str(width)]])
        print(f"PASS K={width} polynomial=0x{expected_hex.lower()}")


if __name__ == "__main__":
    main()
