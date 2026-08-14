#!/usr/bin/env python3
"""Build reproducible baseline Rabbit/Alphabit tables from a campaign summary."""

from __future__ import annotations

import argparse
import csv
import json
import re
from collections import defaultdict
from pathlib import Path


BATTERY_DENOMINATORS = {"rabbit": 39, "alphabit": 17}
SEED_ID = re.compile(r"^seed-(\d+)$")


def _load_rows(summary_path: Path) -> dict[tuple[int, int, str], dict[str, str]]:
    indexed: dict[tuple[int, int, str], dict[str, str]] = {}
    with summary_path.open(newline="", encoding="utf-8") as handle:
        for row in csv.DictReader(handle):
            if row["mode"] != "baseline":
                raise ValueError(f"non-baseline row: {row['id']}")
            battery = row["battery"]
            if battery not in BATTERY_DENOMINATORS:
                raise ValueError(f"unexpected battery {battery!r}: {row['id']}")
            match = SEED_ID.fullmatch(row["seed_id"])
            if not match:
                raise ValueError(f"invalid seed id {row['seed_id']!r}")
            width = int(row["width"])
            seed_index = int(match.group(1))
            key = (width, seed_index, battery)
            if key in indexed:
                raise ValueError(f"duplicate result {key}")
            denominator = BATTERY_DENOMINATORS[battery]
            classified = sum(
                int(row[column])
                for column in (
                    "ordinary_p_values",
                    "suspect_p_values",
                    "extreme_p_values",
                    "invalid_p_values",
                )
            )
            if row["status"] != "complete" or int(row["returncode"]) != 0:
                raise ValueError(f"incomplete result: {row['id']}")
            if int(row["statistic_count"]) != denominator or classified != denominator:
                raise ValueError(f"unexpected statistic count: {row['id']}")
            if int(row["invalid_p_values"]) != 0:
                raise ValueError(f"invalid p-value: {row['id']}")
            indexed[key] = row
    return indexed


def _records(
    indexed: dict[tuple[int, int, str], dict[str, str]], expected_seeds: int
) -> dict[int, list[dict[str, object]]]:
    widths = sorted({key[0] for key in indexed})
    expected_indices = list(range(expected_seeds))
    result: dict[int, list[dict[str, object]]] = defaultdict(list)
    for width in widths:
        found_indices = sorted({key[1] for key in indexed if key[0] == width})
        if found_indices != expected_indices:
            raise ValueError(
                f"K={width}: expected seed indices 0..{expected_seeds - 1}, "
                f"found {found_indices}"
            )
        for seed_index in expected_indices:
            rabbit = indexed[(width, seed_index, "rabbit")]
            alphabit = indexed[(width, seed_index, "alphabit")]
            if rabbit["seed_hex"] != alphabit["seed_hex"]:
                raise ValueError(f"K={width} seed {seed_index}: battery seed mismatch")
            rabbit_passed = int(rabbit["ordinary_p_values"])
            alphabit_passed = int(alphabit["ordinary_p_values"])
            result[width].append(
                {
                    "seed_index": seed_index,
                    "seed_hex": rabbit["seed_hex"],
                    "rabbit": rabbit_passed,
                    "alphabit": alphabit_passed,
                    "combined": rabbit_passed + alphabit_passed,
                }
            )
        seeds = [str(record["seed_hex"]) for record in result[width]]
        if len(seeds) != len(set(seeds)) or "0" * (width // 4) in seeds:
            raise ValueError(f"K={width}: seeds are not unique and nonzero")
    return dict(result)


def _ranking(records: list[dict[str, object]]) -> tuple[dict[str, object], list[int]]:
    # Predeclared ranking: combined pass count, then Rabbit pass count, then
    # Alphabit pass count; choose the lowest seed index among exact ties.
    score = max(
        (int(item["combined"]), int(item["rabbit"]), int(item["alphabit"]))
        for item in records
    )
    ties = [
        item
        for item in records
        if (int(item["combined"]), int(item["rabbit"]), int(item["alphabit"]))
        == score
    ]
    best = min(ties, key=lambda item: int(item["seed_index"]))
    return best, [int(item["seed_index"]) for item in ties]


def _write_tsv(path: Path, header: list[str], rows: list[list[object]]) -> None:
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.writer(handle, delimiter="\t", lineterminator="\n")
        writer.writerow(header)
        writer.writerows(rows)


def build_reports(summary_path: Path, output_dir: Path, expected_seeds: int) -> None:
    indexed = _load_rows(summary_path)
    by_width = _records(indexed, expected_seeds)
    output_dir.mkdir(parents=True, exist_ok=True)
    stem = f"baseline_rabbit_alphabit_{expected_seeds}_seeds"

    wide_header = ["K"]
    wide_header.extend(f"Rabbit seed {index}" for index in range(expected_seeds))
    wide_header.append("Rabbit combined")
    wide_header.extend(f"Alphabit seed {index}" for index in range(expected_seeds))
    wide_header.append("Alphabit combined")
    wide_rows: list[list[object]] = []
    per_seed_rows: list[list[object]] = []
    best_rows: list[list[object]] = []
    aggregate_rows: list[list[object]] = []
    seeds_by_width: dict[str, list[str]] = {}

    for width, records in sorted(by_width.items()):
        best, tied_indices = _ranking(records)
        rabbit_total = sum(int(item["rabbit"]) for item in records)
        alphabit_total = sum(int(item["alphabit"]) for item in records)
        rabbit_clean = sum(int(item["rabbit"]) == 39 for item in records)
        alphabit_clean = sum(int(item["alphabit"]) == 17 for item in records)
        both_clean = sum(int(item["combined"]) == 56 for item in records)

        wide_rows.append(
            [width]
            + [f"{item['rabbit']}/39" for item in records]
            + [f"{rabbit_total}/{39 * expected_seeds}"]
            + [f"{item['alphabit']}/17" for item in records]
            + [f"{alphabit_total}/{17 * expected_seeds}"]
        )
        for item in records:
            seed_index = int(item["seed_index"])
            per_seed_rows.append(
                [
                    width,
                    seed_index,
                    item["seed_hex"],
                    f"{item['rabbit']}/39",
                    f"{item['alphabit']}/17",
                    f"{item['combined']}/56",
                    "BEST" if seed_index == int(best["seed_index"]) else "",
                    "yes" if seed_index in tied_indices else "no",
                ]
            )
        best_rows.append(
            [
                width,
                "BEST",
                best["seed_index"],
                best["seed_hex"],
                f"{best['rabbit']}/39",
                f"{best['alphabit']}/17",
                f"{best['combined']}/56",
                len(tied_indices),
                both_clean,
                ",".join(map(str, tied_indices)),
            ]
        )
        aggregate_rows.append(
            [
                width,
                f"{rabbit_total}/{39 * expected_seeds}",
                f"{rabbit_clean}/{expected_seeds}",
                f"{alphabit_total}/{17 * expected_seeds}",
                f"{alphabit_clean}/{expected_seeds}",
                f"{rabbit_total + alphabit_total}/{56 * expected_seeds}",
                f"{both_clean}/{expected_seeds}",
            ]
        )
        seeds_by_width[str(width)] = [str(item["seed_hex"]) for item in records]

    _write_tsv(output_dir / f"{stem}.tsv", wide_header, wide_rows)
    _write_tsv(
        output_dir / f"{stem}_per_seed.tsv",
        [
            "K",
            "seed_index",
            "seed_hex",
            "Rabbit",
            "Alphabit",
            "combined",
            "selected_best",
            "tied_best_score",
        ],
        per_seed_rows,
    )
    _write_tsv(
        output_dir / f"{stem}_best.tsv",
        [
            "K",
            "flag",
            "seed_index",
            "seed_hex",
            "Rabbit",
            "Alphabit",
            "combined",
            "same_score_ties",
            "perfect_seeds",
            "tied_seed_indices",
        ],
        best_rows,
    )
    _write_tsv(
        output_dir / f"{stem}_aggregate.tsv",
        [
            "K",
            "Rabbit combined",
            "Rabbit flag-free seeds",
            "Alphabit combined",
            "Alphabit flag-free seeds",
            "combined",
            "both flag-free",
        ],
        aggregate_rows,
    )
    seed_document = {
        "schema": "xormap-testu01-seeds-v1",
        "seed_master": "xormap-testu01-hardware-matrix-v1",
        "derivation": (
            "SHAKE256 domain-separated by master, width, and index; masked to "
            "K bits; zero remapped to one"
        ),
        "seed_count_per_width": expected_seeds,
        "seeds_by_width": seeds_by_width,
    }
    (output_dir / f"{stem}.json").write_text(
        json.dumps(seed_document, indent=2) + "\n", encoding="utf-8"
    )


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("summary_csv", type=Path)
    parser.add_argument("output_dir", type=Path)
    parser.add_argument("--expected-seeds", type=int, default=100)
    args = parser.parse_args()
    if args.expected_seeds <= 0:
        parser.error("--expected-seeds must be positive")
    build_reports(args.summary_csv, args.output_dir, args.expected_seeds)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
