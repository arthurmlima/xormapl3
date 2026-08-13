#!/usr/bin/env python3
"""Find sparse primitive completions for the paper-window GF(2) matrices.

This is an offline helper for producing the audited tap table consumed by the
MATLAB generator.  It uses bit-packed matrices, Wiedemann scalar sequences,
Berlekamp--Massey, and exact GF(2) primitivity tests.
"""

from __future__ import annotations

import argparse
import concurrent.futures
import json
import multiprocessing
import random
from pathlib import Path


STOP_EVENT = None


def initialize_worker(stop_event) -> None:
    global STOP_EVENT
    STOP_EVENT = stop_event


def paper_rows(k: int) -> list[int]:
    if k % 2 == 0:
        left, right = k // 2 + 1, k // 2 - 2
    else:
        left = right = (k - 1) // 2
    rows = [0] * k
    for position, ell in enumerate(range(k - left, k + right + 1)):
        output = k - position - 1
        pair_sum = ell + 2
        for r in range(1, k + 1):
            c = pair_sum - r
            if r < c <= k:
                rows[output] ^= (1 << (r - 1)) | (1 << (c - 1))
    return rows


def rref(rows: list[int], k: int) -> tuple[list[int], list[int]]:
    work = rows.copy()
    pivots: list[int] = []
    row = 0
    for column in range(k):
        pivot = next((index for index in range(row, k)
                      if (work[index] >> column) & 1), None)
        if pivot is None:
            continue
        work[row], work[pivot] = work[pivot], work[row]
        for index in range(k):
            if index != row and ((work[index] >> column) & 1):
                work[index] ^= work[row]
        pivots.append(column)
        row += 1
        if row == k:
            break
    return work, pivots


def transpose(rows: list[int], k: int) -> list[int]:
    return [sum(((rows[row] >> column) & 1) << row for row in range(k))
            for column in range(k)]


def rank_complete(rows: list[int], k: int) -> tuple[list[int], list[tuple[int, int]]]:
    rows = rows.copy()
    taps: list[tuple[int, int]] = []
    while True:
        _, row_pivots = rref(rows, k)
        if len(row_pivots) == k:
            return rows, taps
        _, column_pivots = rref(transpose(rows, k), k)
        raw = next(index for index in range(k) if index not in row_pivots)
        output = next(index for index in range(k) if index not in column_pivots)
        rows[output] ^= 1 << raw
        taps.append((output, raw))


def columns(rows: list[int], k: int) -> list[int]:
    return [sum(((rows[row] >> column) & 1) << row for row in range(k))
            for column in range(k)]


def apply(column_vectors: list[int], vector: int) -> int:
    result = 0
    while vector:
        lowest = vector & -vector
        result ^= column_vectors[lowest.bit_length() - 1]
        vector ^= lowest
    return result


def berlekamp_massey(sequence: list[int]) -> tuple[int, int]:
    connection = previous = 1
    length = 0
    offset = 1
    for position in range(len(sequence)):
        discrepancy = sequence[position]
        mask = connection >> 1
        for index in range(1, length + 1):
            discrepancy ^= (mask & 1) & sequence[position - index]
            mask >>= 1
        if discrepancy:
            saved = connection
            connection ^= previous << offset
            if 2 * length <= position:
                length = position + 1 - length
                previous = saved
                offset = 1
            else:
                offset += 1
        else:
            offset += 1
    return connection, length


def minimal_polynomial(rows: list[int], k: int, rng: random.Random) -> int | None:
    column_vectors = columns(rows, k)
    for _ in range(8):
        vector = rng.getrandbits(k) or 1
        projection = rng.getrandbits(k) or 1
        sequence: list[int] = []
        for _ in range(2 * k):
            sequence.append((projection & vector).bit_count() & 1)
            vector = apply(column_vectors, vector)
        polynomial, degree = berlekamp_massey(sequence)
        if degree == k:
            return polynomial
    return None


def polynomial_mod(dividend: int, modulus: int) -> int:
    modulus_degree = modulus.bit_length() - 1
    while dividend and dividend.bit_length() - 1 >= modulus_degree:
        dividend ^= modulus << (dividend.bit_length() - 1 - modulus_degree)
    return dividend


def polynomial_multiply(a: int, b: int) -> int:
    result = 0
    while b:
        if b & 1:
            result ^= a
        a <<= 1
        b >>= 1
    return result


def polynomial_gcd(a: int, b: int) -> int:
    while b:
        a, b = b, polynomial_mod(a, b)
    return a


def polynomial_power(base: int, exponent: int, modulus: int) -> int:
    result = 1
    while exponent:
        if exponent & 1:
            result = polynomial_mod(polynomial_multiply(result, base), modulus)
        base = polynomial_mod(polynomial_multiply(base, base), modulus)
        exponent >>= 1
    return result


def prime_divisors(value: int) -> list[int]:
    divisors: list[int] = []
    candidate = 2
    while candidate * candidate <= value:
        if value % candidate == 0:
            divisors.append(candidate)
            while value % candidate == 0:
                value //= candidate
        candidate += 1
    if value > 1:
        divisors.append(value)
    return divisors


def irreducible(polynomial: int, k: int) -> bool:
    x = 2
    value = x
    checkpoints = {k // divisor for divisor in prime_divisors(k)}
    for index in range(1, k + 1):
        value = polynomial_mod(polynomial_multiply(value, value), polynomial)
        if index in checkpoints and polynomial_gcd(value ^ x, polynomial) != 1:
            return False
    return value == x


def primitive(polynomial: int, k: int, factors: list[int]) -> bool:
    if not irreducible(polynomial, k):
        return False
    order = (1 << k) - 1
    return all(polynomial_power(2, order // factor, polynomial) != 1
               for factor in factors)


def search_worker(arguments: tuple) -> dict | None:
    k, seed, trials, tap_base, factors = arguments
    base, rank_taps = rank_complete(paper_rows(k), k)
    rng = random.Random(seed)
    for trial in range(1, trials + 1):
        if STOP_EVENT.is_set():
            return None
        candidate = base.copy()
        additions: list[tuple[int, int]] = []
        count = tap_base + (trial % 3 == 0) + (trial % 7 == 0)
        for _ in range(count):
            output, raw = rng.randrange(k), rng.randrange(k)
            candidate[output] ^= 1 << raw
            additions.append((output, raw))
        polynomial = minimal_polynomial(candidate, k, rng)
        if polynomial is not None and primitive(polynomial, k, factors):
            STOP_EVENT.set()
            return {"k": k, "seed": seed, "trial": trial,
                    "rank_taps": rank_taps, "extra_taps": additions,
                    "polynomial_hex": hex(polynomial)}
    return None


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("width", type=int)
    parser.add_argument("--workers", type=int, default=8)
    parser.add_argument("--trials", type=int, default=5000)
    parser.add_argument("--tap-base", type=int, default=1)
    args = parser.parse_args()
    factor_file = Path(__file__).parents[2] / "pkg/python-verification/facs.json"
    factors = [int(value) for value in json.loads(factor_file.read_text())[str(args.width)]]
    context = multiprocessing.get_context("fork")
    stop = context.Event()
    jobs = [(args.width, seed, args.trials, args.tap_base, factors)
            for seed in range(1, args.workers + 1)]
    with concurrent.futures.ProcessPoolExecutor(
            args.workers, mp_context=context, initializer=initialize_worker,
            initargs=(stop,)) as executor:
        futures = [executor.submit(search_worker, job) for job in jobs]
        for future in concurrent.futures.as_completed(futures):
            result = future.result()
            if result is not None:
                print(json.dumps(result, sort_keys=True), flush=True)
                stop.set()
                return
    raise SystemExit("no primitive completion found")


if __name__ == "__main__":
    main()
