"""Aggregate per-configuration NIST reports into auditable campaign findings."""

from __future__ import annotations

import csv
import json
import math
import re
from collections import defaultdict
from pathlib import Path


_CONFIGURATION = re.compile(
    r"^(?P<mode>[a-z0-9_]+)__k(?P<width>\d+)"
    r"(?:__ctr(?P<counter_width>\d+))?__"
)


def _configuration_fields(name: str) -> tuple[str, int, int | None, str]:
    match = _CONFIGURATION.match(name)
    if not match:
        raise ValueError(f"cannot parse configuration name: {name}")
    mode = match.group("mode")
    width = int(match.group("width"))
    counter = (
        int(match.group("counter_width"))
        if match.group("counter_width") is not None else None
    )
    method = f"nlctr-{counter}" if counter is not None else mode
    return mode, width, counter, method


def _binomial_cdf(k: int, n: int, probability: float) -> float:
    if k < 0:
        return 0.0
    return sum(
        math.comb(n, index)
        * probability ** index
        * (1.0 - probability) ** (n - index)
        for index in range(k + 1)
    )


def _nominal_row_rejection_probability(eligible: int) -> float:
    """Approximate null rejection rate for the official two row criteria."""

    alpha = 0.01
    expected_pass = 1.0 - alpha
    spread = 3.0 * math.sqrt(expected_pass * alpha / eligible)
    lower = int((expected_pass - spread) * eligible)
    upper = int((expected_pass + spread) * eligible)
    proportion_probability = _binomial_cdf(lower - 1, eligible, expected_pass)
    if upper < eligible:
        proportion_probability += 1.0 - _binomial_cdf(
            upper, eligible, expected_pass
        )
    uniformity_probability = 0.0001
    return (
        proportion_probability + uniformity_probability
        - proportion_probability * uniformity_probability
    )


def _summarize_rows(rows: list[dict]) -> dict:
    eligible = sum(row["eligible_sequences"] for row in rows)
    passed_sequences = sum(row["passed_sequences"] for row in rows)
    return {
        "report_rows": len(rows),
        "passed_rows": sum(row["overall_pass"] is True for row in rows),
        "failed_rows": sum(row["overall_pass"] is False for row in rows),
        "unevaluated_rows": sum(row["overall_pass"] is None for row in rows),
        "uniformity_failures": sum(
            row["uniformity_pass"] is False for row in rows
        ),
        "proportion_failures": sum(
            row["proportion_pass"] is False for row in rows
        ),
        "both_criteria_failures": sum(
            row["uniformity_pass"] is False
            and row["proportion_pass"] is False
            for row in rows
        ),
        "eligible_sequence_results": eligible,
        "passed_sequence_results": passed_sequences,
        "sequence_result_pass_fraction": passed_sequences / eligible,
        "nominal_null_rejections_approx": sum(
            _nominal_row_rejection_probability(row["eligible_sequences"])
            for row in rows
        ),
    }


def _write_csv(path: Path, records: list[dict]) -> None:
    if not records:
        raise ValueError(f"no records for {path}")
    with path.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=records[0].keys())
        writer.writeheader()
        writer.writerows(records)


def aggregate_campaign(campaign_root: Path) -> dict:
    campaign_root = campaign_root.resolve()
    configurations: list[dict] = []
    all_rows: list[dict] = []
    for summary_path in sorted(campaign_root.glob("*/summary.json")):
        summary = json.loads(summary_path.read_text())
        name = summary_path.parent.name
        mode, width, counter, method = _configuration_fields(name)
        rows = []
        for row in summary["rows"]:
            enriched = {
                **row,
                "configuration": name,
                "mode": mode,
                "width": width,
                "counter_width": counter,
                "method": method,
            }
            rows.append(enriched)
            all_rows.append(enriched)
        row_summary = _summarize_rows(rows)
        configurations.append({
            "configuration": name,
            "mode": mode,
            "method": method,
            "width": width,
            "counter_width": counter,
            "clean": row_summary["failed_rows"] == 0,
            **row_summary,
            "elapsed_seconds": summary["elapsed_seconds"],
        })
    if not configurations:
        raise ValueError(f"no per-configuration summaries under {campaign_root}")

    by_method: dict[str, list[dict]] = defaultdict(list)
    by_test: dict[str, list[dict]] = defaultdict(list)
    for row in all_rows:
        by_method[row["method"]].append(row)
        by_test[row["test"]].append(row)

    method_records = []
    for method in sorted(by_method):
        rows = by_method[method]
        configs = [item for item in configurations if item["method"] == method]
        method_records.append({
            "method": method,
            "configurations": len(configs),
            "clean_configurations": sum(item["clean"] for item in configs),
            **_summarize_rows(rows),
            "maximum_failed_rows_in_one_configuration": max(
                item["failed_rows"] for item in configs
            ),
        })

    test_records = []
    for test in sorted(by_test):
        rows = by_test[test]
        summary = _summarize_rows(rows)
        test_records.append({
            "test": test,
            **summary,
            "minimum_pass_fraction": min(row["pass_fraction"] for row in rows),
            "minimum_uniformity_p_value": min(
                row["uniformity_p_value"] for row in rows
                if row["uniformity_p_value"] is not None
            ),
        })

    failed_records = []
    templates = (
        Path(__file__).resolve().parents[1] / "vendor" / "templates" / "template9"
    ).read_text().splitlines()
    for row in all_rows:
        if row["overall_pass"] is not False:
            continue
        template = ""
        if row["test"] == "NonOverlappingTemplate":
            template = "".join(templates[row["subtest"] - 1].split())
        failed_records.append({
            "configuration": row["configuration"],
            "method": row["method"],
            "width": row["width"],
            "counter_width": row["counter_width"],
            "test": row["test"],
            "subtest": row["subtest"],
            "template": template,
            "uniformity_p_value": row["uniformity_p_value"],
            "uniformity_pass": row["uniformity_pass"],
            "passed_sequences": row["passed_sequences"],
            "eligible_sequences": row["eligible_sequences"],
            "pass_fraction": row["pass_fraction"],
            "proportion_pass": row["proportion_pass"],
        })

    overview = _summarize_rows(all_rows)
    overview.update({
        "configurations": len(configurations),
        "clean_configurations": sum(item["clean"] for item in configurations),
        "methods_including_counter_variants": len(method_records),
        "sequences_per_configuration": 100,
        "sequence_bits": 1_000_000,
        "total_generated_bits": 7_700_000_000,
    })
    result = {
        "schema": "xormap-nist-aggregate-v1",
        "campaign_root": str(campaign_root),
        "overview": overview,
        "configuration_summary": configurations,
        "method_summary": method_records,
        "test_summary": test_records,
        "failed_rows": failed_records,
        "interpretation": {
            "row_pass": (
                "Uniformity p-value >= 0.0001 and official unstarred pass "
                "proportion are both required."
            ),
            "nominal_expectation": (
                "The expected rejection count is an approximation under ideal, "
                "independent p-values. NIST rows and seeded streams are dependent."
            ),
            "security": (
                "SP 800-22 results are statistical evidence, not cryptographic "
                "certification or a period proof."
            ),
        },
    }
    (campaign_root / "detailed_summary.json").write_text(
        json.dumps(result, indent=2, sort_keys=True) + "\n"
    )
    _write_csv(campaign_root / "configuration_summary.csv", configurations)
    _write_csv(campaign_root / "method_summary.csv", method_records)
    _write_csv(campaign_root / "test_summary.csv", test_records)
    _write_csv(campaign_root / "failed_rows.csv", failed_records)
    return result
