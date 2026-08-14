"""Aggregate archival TestU01 job summaries without inventing a global pass."""

from __future__ import annotations

import csv
import json
import os
from collections import Counter
from pathlib import Path
from typing import Any


def _atomic_text(path: Path, value: str) -> None:
    temporary = path.with_name(f".{path.name}.tmp-{os.getpid()}")
    temporary.write_text(value)
    os.replace(temporary, path)


def _atomic_json(path: Path, value: object) -> None:
    _atomic_text(
        path,
        json.dumps(value, allow_nan=False, indent=2, sort_keys=True) + "\n",
    )


def _atomic_csv(path: Path, fields: tuple[str, ...], rows: list[dict[str, Any]]) -> None:
    temporary = path.with_name(f".{path.name}.tmp-{os.getpid()}")
    with temporary.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows({key: row.get(key) for key in fields} for row in rows)
    os.replace(temporary, path)


def _summary_paths(campaign_root: Path) -> list[Path]:
    plan_path = campaign_root / "plan.json"
    if plan_path.is_file():
        plan = json.loads(plan_path.read_text())
        return [
            campaign_root / job["relative_output"] / "summary.json"
            for job in plan.get("jobs", [])
        ]
    return sorted(campaign_root.glob("*/seed-*/*/summary.json"))


def aggregate_campaign(campaign_root: Path) -> dict[str, Any]:
    """Write one job CSV, one p-value CSV, and a machine-readable overview."""

    campaign_root = campaign_root.resolve()
    job_rows: list[dict[str, Any]] = []
    pvalue_rows: list[dict[str, Any]] = []
    missing = 0
    for summary_path in _summary_paths(campaign_root):
        if not summary_path.is_file():
            missing += 1
            continue
        summary = json.loads(summary_path.read_text())
        battery = summary["battery"]
        model = summary["model"]
        row = {
            "id": summary["id"],
            "configuration_id": summary["configuration_id"],
            "mode": model["mode"],
            "width": model["width"],
            "counter_width": model.get("counter_width"),
            "seed_id": summary["seed"]["id"],
            "seed_hex": summary["seed_hex"],
            "battery": battery["name"],
            "bits": battery.get("bits"),
            "r": battery.get("r"),
            "s": battery.get("s"),
            "status": summary["status"],
            "returncode": summary.get("returncode"),
            "statistic_count": summary.get(
                "statistic_count", summary.get("test_count", 0)
            ),
            "test_count": summary.get(
                "test_count", summary.get("statistic_count", 0)
            ),
            "ordinary_p_values": summary.get("ordinary_p_values", 0),
            "suspect_p_values": summary.get("suspect_p_values", 0),
            "extreme_p_values": summary.get("extreme_p_values", 0),
            "invalid_p_values": summary.get("invalid_p_values", 0),
            "callbacks": (summary.get("native_end") or {}).get("callbacks"),
            "generated_bits": (summary.get("native_end") or {}).get("bits"),
            "clocks": (summary.get("native_end") or {}).get("clocks"),
            "checksum32": (summary.get("native_end") or {}).get("checksum32"),
            "elapsed_seconds": summary.get("elapsed_seconds"),
            "error": summary.get("error"),
            "summary_path": str(summary_path),
            "relative_summary_path": str(summary_path.relative_to(campaign_root)),
        }
        job_rows.append(row)
        for result in summary.get("results", []):
            pvalue_rows.append({
                "id": summary["id"],
                "configuration_id": summary["configuration_id"],
                "mode": model["mode"],
                "width": model["width"],
                "seed_id": summary["seed"]["id"],
                "seed_hex": summary["seed_hex"],
                "battery": battery["name"],
                "statistic_index": result["index"],
                "test_index": result["index"],
                "block": result.get("block"),
                "local_index": result.get("local_index"),
                "statistic_name": result["name"],
                "test_name": result["name"],
                "p_value": result["p_value"],
                "p_value_text": result.get("p_value_text", result["p_value"]),
                "classification": result["classification"],
            })
    job_rows.sort(key=lambda row: row["id"])
    pvalue_rows.sort(key=lambda row: (row["id"], row["test_index"]))
    classifications = Counter(row["classification"] for row in pvalue_rows)
    statuses = Counter(row["status"] for row in job_rows)
    batteries = Counter(row["battery"] for row in job_rows)
    result = {
        "schema": "xormap-testu01-aggregate-v1",
        "campaign_root": str(campaign_root),
        "expected_jobs": len(_summary_paths(campaign_root)),
        "observed_jobs": len(job_rows),
        "missing_jobs": missing,
        "completed_jobs": statuses["complete"],
        "failed_jobs": sum(count for status, count in statuses.items() if status != "complete"),
        "statistic_result_count": len(pvalue_rows),
        # Compatibility alias retained for v1 consumers.
        "test_result_count": len(pvalue_rows),
        "ordinary_p_values": classifications["ordinary"],
        "suspect_p_values": classifications["suspect"],
        "extreme_p_values": classifications["extreme"],
        "invalid_p_values": classifications["invalid"],
        "jobs_by_battery": dict(sorted(batteries.items())),
        "interpretation": (
            "P-value bands are TestU01-style diagnostic labels, not a global "
            "generator pass/fail decision. Inspect raw logs and repeated seeds."
        ),
    }
    job_fields = (
        "id", "configuration_id", "mode", "width", "counter_width", "seed_id",
        "seed_hex", "battery", "bits", "r", "s", "status", "returncode",
        "statistic_count", "test_count", "ordinary_p_values",
        "suspect_p_values", "extreme_p_values",
        "invalid_p_values", "callbacks", "generated_bits", "clocks", "checksum32",
        "elapsed_seconds", "error", "summary_path", "relative_summary_path",
    )
    pvalue_fields = (
        "id", "configuration_id", "mode", "width", "seed_id", "seed_hex",
        "battery", "statistic_index", "test_index", "block", "local_index",
        "statistic_name", "test_name",
        "p_value", "p_value_text", "classification",
    )
    _atomic_json(campaign_root / "summary.json", result)
    _atomic_csv(campaign_root / "summary.csv", job_fields, job_rows)
    _atomic_csv(campaign_root / "pvalues.csv", pvalue_fields, pvalue_rows)
    return result
