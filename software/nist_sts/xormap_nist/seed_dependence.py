"""Per-cohort and per-seed analysis for the baseline seed replication study."""

from __future__ import annotations

import csv
import json
from collections import defaultdict
from pathlib import Path


WIDTHS = (160, 192, 224)
ALPHA = 0.01


def _test_layout(template_path: Path) -> dict[str, list[str]]:
    templates = ["".join(line.split()) for line in template_path.read_text().splitlines()]
    return {
        "Frequency": ["frequency"],
        "BlockFrequency": ["block-frequency"],
        "CumulativeSums": ["forward", "reverse"],
        "Runs": ["runs"],
        "LongestRun": ["longest-run"],
        "Rank": ["rank"],
        "FFT": ["fft"],
        "NonOverlappingTemplate": templates,
        "OverlappingTemplate": ["overlapping-template"],
        "Universal": ["universal"],
        "ApproximateEntropy": ["approximate-entropy"],
        "RandomExcursions": [str(value) for value in (-4, -3, -2, -1, 1, 2, 3, 4)],
        "RandomExcursionsVariant": [
            str(value) for value in (*range(-9, 0), *range(1, 10))
        ],
        "Serial": ["serial-1", "serial-2"],
        "LinearComplexity": ["linear-complexity"],
    }


def _read_values(path: Path) -> list[float]:
    if not path.is_file():
        raise FileNotFoundError(path)
    return [float(line) for line in path.read_text().splitlines() if line.strip()]


def _write_csv(path: Path, rows: list[dict], fields: list[str]) -> None:
    with path.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def _configuration(manifest: dict, width: int) -> dict:
    matches = [
        item for item in manifest["configurations"]
        if item["model"]["mode"] == "baseline" and item["model"]["width"] == width
    ]
    if len(matches) != 1:
        raise ValueError(f"expected one baseline K={width} configuration, found {len(matches)}")
    return matches[0]


def _source_records(repository: Path) -> list[dict]:
    results = repository / "results"
    records = [{
        "cohort": "original",
        "kind": "original",
        "manifest": results / "bitstreams" / "hardware-matrix" / "campaign_manifest.json",
        "nist_root": results / "nist_sts" / "hardware-matrix",
        "result_suffix": "",
    }]
    spec_dir = (
        repository / "software" / "xormap_streams" / "campaigns"
        / "baseline_seed_dependence"
    )
    retest_nist = results / "nist_sts" / "baseline-seed-dependence-retest"
    for spec_path in sorted(spec_dir.glob("cohort_*.json")):
        number = int(spec_path.stem.split("_")[-1])
        name = json.loads(spec_path.read_text())["name"]
        records.append({
            "cohort": f"retest-{number:02d}",
            "kind": "retest",
            "manifest": results / "bitstreams" / name / "campaign_manifest.json",
            "nist_root": retest_nist,
            "result_suffix": f"__cohort{number:02d}",
        })
    return records


def analyze_default(repository: Path, output: Path) -> dict:
    """Analyze the original failing batches and all deterministic retest cohorts."""

    repository = repository.resolve()
    output = output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    template_path = (
        repository / "software" / "nist_sts" / "vendor" / "templates" / "template9"
    )
    layout = _test_layout(template_path)
    batch_rows: list[dict] = []
    seed_rows: list[dict] = []
    rejection_rows: list[dict] = []
    failed_batch_rows: list[dict] = []

    for source in _source_records(repository):
        manifest = json.loads(source["manifest"].read_text())
        for width in WIDTHS:
            configuration = _configuration(manifest, width)
            result_id = configuration["id"] + source["result_suffix"]
            result_dir = source["nist_root"] / result_id
            summary = json.loads((result_dir / "summary.json").read_text())
            sequences = configuration["sequences"]
            sequence_count = len(sequences)
            if sequence_count != 100:
                raise ValueError(
                    f"{source['cohort']} K={width} has {sequence_count} sequences; expected 100"
                )

            per_seed = [{
                "eligible_p_values": 0,
                "rejected_p_values": 0,
                "rejected_families": set(),
            } for _ in sequences]
            for test, subtests in layout.items():
                values = _read_values(
                    result_dir / "runtime" / "experiments" / "AlgorithmTesting"
                    / test / "results.txt"
                )
                multiplicity = len(subtests)
                expected = sequence_count * multiplicity
                if len(values) != expected:
                    raise ValueError(
                        f"{source['cohort']} K={width} {test} has {len(values)} values; "
                        f"expected {expected}"
                    )
                for sequence_index, sequence in enumerate(sequences):
                    start = sequence_index * multiplicity
                    chunk = values[start:start + multiplicity]
                    excursion = test in {"RandomExcursions", "RandomExcursionsVariant"}
                    # The reference suite writes an all-zero chunk when the
                    # random-excursion cycle-count prerequisite is not met.
                    if excursion and all(value == 0.0 for value in chunk):
                        continue
                    for subtest_index, (subtest, p_value) in enumerate(
                        zip(subtests, chunk), start=1
                    ):
                        per_seed[sequence_index]["eligible_p_values"] += 1
                        if p_value >= ALPHA:
                            continue
                        per_seed[sequence_index]["rejected_p_values"] += 1
                        per_seed[sequence_index]["rejected_families"].add(test)
                        rejection_rows.append({
                            "cohort": source["cohort"],
                            "cohort_kind": source["kind"],
                            "width": width,
                            "sequence_index": sequence_index,
                            "seed_label": sequence["seed_label"],
                            "seed_hex": sequence["seed_hex"],
                            "stream_sha256": sequence["sha256"],
                            "test": test,
                            "subtest": subtest_index,
                            "subtest_label": subtest,
                            "p_value": p_value,
                        })

            for sequence, counts in zip(sequences, per_seed):
                families = sorted(counts["rejected_families"])
                seed_rows.append({
                    "cohort": source["cohort"],
                    "cohort_kind": source["kind"],
                    "width": width,
                    "sequence_index": sequence["index"],
                    "seed_label": sequence["seed_label"],
                    "seed_hex": sequence["seed_hex"],
                    "stream_sha256": sequence["sha256"],
                    "eligible_p_values": counts["eligible_p_values"],
                    "rejected_p_values": counts["rejected_p_values"],
                    "all_individual_p_values_pass": counts["rejected_p_values"] == 0,
                    "rejected_test_family_count": len(families),
                    "rejected_test_families": ";".join(families),
                })

            failed = [row for row in summary["rows"] if row["overall_pass"] is False]
            cohort_seed_rows = [
                row for row in seed_rows
                if row["cohort"] == source["cohort"] and row["width"] == width
            ]
            batch_rows.append({
                "cohort": source["cohort"],
                "cohort_kind": source["kind"],
                "width": width,
                "sequences": sequence_count,
                "sequence_bits": configuration["sequence_bits"],
                "batch_clean": not failed,
                "passed_report_rows": summary["passed_rows"],
                "failed_report_rows": summary["failed_rows"],
                "unevaluated_report_rows": summary["unevaluated_rows"],
                "uniformity_failures": sum(
                    row["uniformity_pass"] is False for row in summary["rows"]
                ),
                "proportion_failures": sum(
                    row["proportion_pass"] is False for row in summary["rows"]
                ),
                "seeds_with_no_individual_rejections": sum(
                    row["all_individual_p_values_pass"] for row in cohort_seed_rows
                ),
                "seeds_with_individual_rejections": sum(
                    not row["all_individual_p_values_pass"] for row in cohort_seed_rows
                ),
                "eligible_individual_p_values": sum(
                    row["eligible_p_values"] for row in cohort_seed_rows
                ),
                "rejected_individual_p_values": sum(
                    row["rejected_p_values"] for row in cohort_seed_rows
                ),
            })
            for row in failed:
                subtest_label = ""
                if row["test"] in layout:
                    labels = layout[row["test"]]
                    if row["subtest"] <= len(labels):
                        subtest_label = labels[row["subtest"] - 1]
                failed_batch_rows.append({
                    "cohort": source["cohort"],
                    "cohort_kind": source["kind"],
                    "width": width,
                    "test": row["test"],
                    "subtest": row["subtest"],
                    "subtest_label": subtest_label,
                    "uniformity_p_value": row["uniformity_p_value"],
                    "uniformity_pass": row["uniformity_pass"],
                    "passed_sequences": row["passed_sequences"],
                    "eligible_sequences": row["eligible_sequences"],
                    "proportion_pass": row["proportion_pass"],
                })

    width_rows = []
    for width in WIDTHS:
        batches = [row for row in batch_rows if row["width"] == width]
        seeds = [row for row in seed_rows if row["width"] == width]
        original = next(row for row in batches if row["cohort_kind"] == "original")
        retests = [row for row in batches if row["cohort_kind"] == "retest"]
        retest_seeds = [row for row in seeds if row["cohort_kind"] == "retest"]
        width_rows.append({
            "width": width,
            "batches_including_original": len(batches),
            "sequences_including_original": sum(row["sequences"] for row in batches),
            "original_batch_clean": original["batch_clean"],
            "clean_retest_batches": sum(row["batch_clean"] for row in retests),
            "failing_retest_batches": sum(not row["batch_clean"] for row in retests),
            "batch_outcome_depended_on_cohort": (
                any(row["batch_clean"] for row in batches)
                and any(not row["batch_clean"] for row in batches)
            ),
            "new_seeds_with_no_individual_rejections": sum(
                row["all_individual_p_values_pass"] for row in retest_seeds
            ),
            "new_seeds_with_individual_rejections": sum(
                not row["all_individual_p_values_pass"] for row in retest_seeds
            ),
            "new_eligible_individual_p_values": sum(
                row["eligible_p_values"] for row in retest_seeds
            ),
            "new_rejected_individual_p_values": sum(
                row["rejected_p_values"] for row in retest_seeds
            ),
            "seeds_with_no_individual_rejections": sum(
                row["all_individual_p_values_pass"] for row in seeds
            ),
            "seeds_with_individual_rejections": sum(
                not row["all_individual_p_values_pass"] for row in seeds
            ),
            "eligible_individual_p_values": sum(row["eligible_p_values"] for row in seeds),
            "rejected_individual_p_values": sum(row["rejected_p_values"] for row in seeds),
        })

    new_batches = [row for row in batch_rows if row["cohort_kind"] == "retest"]
    new_seeds = [row for row in seed_rows if row["cohort_kind"] == "retest"]
    new_rejections = [
        row for row in rejection_rows if row["cohort_kind"] == "retest"
    ]
    for width in WIDTHS:
        width_seeds = [
            row["seed_hex"] for row in seed_rows if row["width"] == width
        ]
        if len(width_seeds) != 900 or len(set(width_seeds)) != 900:
            raise ValueError(f"expected 900 distinct analyzed seeds at K={width}")
    overview = {
        "widths": list(WIDTHS),
        "new_cohorts_per_width": 8,
        "seeds_per_cohort": 100,
        "sequence_bits": 1_000_000,
        "new_sequences": len(new_seeds),
        "new_bits": len(new_seeds) * 1_000_000,
        "new_report_rows": sum(
            row["passed_report_rows"] + row["failed_report_rows"]
            + row["unevaluated_report_rows"] for row in new_batches
        ),
        "new_passed_report_rows": sum(row["passed_report_rows"] for row in new_batches),
        "new_failed_report_rows": sum(row["failed_report_rows"] for row in new_batches),
        "new_uniformity_failures": sum(row["uniformity_failures"] for row in new_batches),
        "new_proportion_failures": sum(row["proportion_failures"] for row in new_batches),
        "new_seeds_with_no_individual_rejections": sum(
            row["all_individual_p_values_pass"] for row in new_seeds
        ),
        "new_seeds_with_individual_rejections": sum(
            not row["all_individual_p_values_pass"] for row in new_seeds
        ),
        "new_eligible_individual_p_values": sum(
            row["eligible_p_values"] for row in new_seeds
        ),
        "new_individual_rejections": len(new_rejections),
        "new_individual_rejection_fraction": (
            len(new_rejections)
            / sum(row["eligible_p_values"] for row in new_seeds)
        ),
        "distinct_seeds_per_width_including_original": 900,
        "analyzed_sequences_including_original": len(seed_rows),
        "analyzed_bits_including_original": len(seed_rows) * 1_000_000,
        "clean_retest_batches": sum(row["batch_clean"] for row in new_batches),
        "retest_batches": len(new_batches),
        "seeds_with_no_individual_rejections": sum(
            row["all_individual_p_values_pass"] for row in seed_rows
        ),
        "seeds_with_individual_rejections": sum(
            not row["all_individual_p_values_pass"] for row in seed_rows
        ),
        "individual_rejections": len(rejection_rows),
    }
    result = {
        "schema": "xormap-baseline-seed-dependence-v1",
        "overview": overview,
        "width_summary": width_rows,
        "batch_summary": batch_rows,
        "interpretation": {
            "batch_clean": (
                "Every NIST final-analysis row passed both the p-value-uniformity "
                "and sequence-proportion criteria for that cohort of 100 seeds."
            ),
            "individual_pass": (
                "A seed is marked as passing all individual results only when every "
                "applicable SP 800-22 p-value is at least 0.01. Random-excursion "
                "subtests that were not applicable are excluded."
            ),
            "caution": (
                "Seed/cohort variability is expected in statistical testing and is "
                "not evidence that selecting seeds after testing makes the generator secure."
            ),
        },
    }
    (output / "summary.json").write_text(json.dumps(result, indent=2, sort_keys=True) + "\n")
    _write_csv(output / "width_summary.csv", width_rows, list(width_rows[0]))
    _write_csv(output / "batch_summary.csv", batch_rows, list(batch_rows[0]))
    _write_csv(output / "seed_summary.csv", seed_rows, list(seed_rows[0]))
    _write_csv(output / "seed_rejections.csv", rejection_rows, list(rejection_rows[0]))
    _write_csv(
        output / "failed_batch_rows.csv", failed_batch_rows, list(failed_batch_rows[0])
    )
    return result
