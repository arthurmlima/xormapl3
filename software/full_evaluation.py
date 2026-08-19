#!/usr/bin/env python3
"""One-command FPGA and statistical evaluation of the complete XORmap matrix."""

from __future__ import annotations

import argparse
import concurrent.futures
import csv
import hashlib
import json
import math
import os
import re
import secrets
import shutil
import subprocess
import sys
import time
from dataclasses import asdict, dataclass
from datetime import datetime, timezone
from pathlib import Path
from typing import Any, Iterable


REPOSITORY = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPOSITORY / "software"))
sys.path.insert(0, str(REPOSITORY / "software" / "xormap_streams"))
sys.path.insert(0, str(REPOSITORY / "software" / "nist_sts"))
sys.path.insert(0, str(REPOSITORY / "software" / "testu01"))

from xormap_nist.runner import (  # noqa: E402
    NistParameters,
    build_reference,
    run_nist,
)
from xormap_streams.campaign import (  # noqa: E402
    expand_spec,
    plan_campaign as plan_stream_campaign,
    run_campaign as run_stream_campaign,
)
from xormap_testu01.aggregate import aggregate_campaign as aggregate_testu01  # noqa: E402
from xormap_testu01.runner import (  # noqa: E402
    default_driver,
    plan_campaign as plan_testu01_campaign,
    run_campaign as run_testu01_campaign,
)
from compile_nist_cohort_tables import (  # noqa: E402
    compile_tables as compile_nist_cohort_tables,
)


SCHEMA = "xormap-complete-evaluation-v1"
MODES = (
    "baseline",
    "ranked_linear",
    "shear",
    "chi3",
    "chi",
    "nl_antidiag",
    "nlmap",
    "filter",
    "nlctr",
)
WIDTHS = (64, 96, 128, 160, 192, 224, 256)
COUNTER_WIDTHS = (16, 32, 64)
SAFE_NAME = re.compile(r"^[a-z0-9][a-z0-9-]*$")
CONFIGURATION_ID = re.compile(
    r"^(?P<mode>[a-z0-9_]+)__k(?P<width>\d+)"
    r"(?:__ctr(?P<counter_width>\d+))?__all__msb__burn0$"
)
HARDWARE_COLUMNS = (
    "Configuration",
    "Model",
    "K",
    "CounterBits",
    "FPGA",
    "LUTs",
    "FFs",
    "DSPs",
    "MFreq_MHz",
    "Bits_per_Cycle",
    "Throughput_Gbps",
    "Power_mW",
    "Energy_pJ_per_bit",
    "TotalPower_mW",
    "PowerClock_MHz",
    "SAIFMatched",
    "PowerConfidence",
    "Status",
)


@dataclass(frozen=True)
class EvaluationConfig:
    name: str
    modes: tuple[str, ...]
    cohorts: int
    nist_sequences_per_cohort: int
    nist_sequence_bits: int
    testu01_bits: int
    seed_master: str
    workers: int
    hardware_jobs: int
    vivado_threads: int
    fpga_part: str
    period_ns: float
    nist_block_frequency_length: int

    def validate(self) -> None:
        if not SAFE_NAME.fullmatch(self.name):
            raise ValueError("campaign name must contain lowercase letters, digits, or '-' only")
        if not self.modes:
            raise ValueError("modes must contain at least one generator mode")
        unknown_modes = set(self.modes) - set(MODES)
        if unknown_modes:
            raise ValueError(f"unknown generator modes: {sorted(unknown_modes)}")
        if len(set(self.modes)) != len(self.modes):
            raise ValueError("modes must not contain duplicates")
        if not isinstance(self.seed_master, str) or not self.seed_master:
            raise ValueError("seed_master must be a non-empty string")
        for label, value in (
            ("cohorts", self.cohorts),
            ("nist_sequences_per_cohort", self.nist_sequences_per_cohort),
            ("nist_sequence_bits", self.nist_sequence_bits),
            ("testu01_bits", self.testu01_bits),
            ("workers", self.workers),
            ("hardware_jobs", self.hardware_jobs),
            ("vivado_threads", self.vivado_threads),
            ("nist_block_frequency_length", self.nist_block_frequency_length),
        ):
            if not isinstance(value, int) or isinstance(value, bool) or value <= 0:
                raise ValueError(f"{label} must be a positive integer")
        if self.nist_sequence_bits % 32:
            raise ValueError("NIST sequence length must be divisible by 32")
        if self.nist_sequence_bits < 1_000_000:
            raise ValueError("the complete campaign requires at least 1,000,000 NIST bits")
        if self.period_ns <= 0:
            raise ValueError("period_ns must be positive")
        if self.hardware_jobs * self.vivado_threads > max(1, os.cpu_count() or 1):
            print(
                "warning: hardware_jobs * vivado_threads exceeds the logical CPU count",
                file=sys.stderr,
            )
        if self.nist_sequences_per_cohort < 55:
            print(
                "warning: NIST cohorts below 55 sequences do not support meaningful "
                "second-level uniformity histograms",
                file=sys.stderr,
            )


@dataclass(frozen=True)
class EvaluationPaths:
    repository: Path
    name: str

    @property
    def hardware(self) -> Path:
        return self.repository / "results" / "vivado" / "campaigns" / self.name

    @property
    def statistical(self) -> Path:
        return self.repository / "results" / "statistical" / "campaigns" / self.name

    @property
    def inputs(self) -> Path:
        return self.statistical / "inputs"

    @property
    def bitstreams(self) -> Path:
        return self.statistical / "bitstreams"

    @property
    def nist(self) -> Path:
        return self.statistical / "nist"

    @property
    def testu01(self) -> Path:
        return self.statistical / "testu01"

    @property
    def report(self) -> Path:
        return self.statistical / "COMPREHENSIVE_REPORT.md"


def _stored_seed_master(paths: EvaluationPaths) -> str | None:
    config_path = paths.inputs / "evaluation_config.json"
    if not config_path.is_file():
        return None
    document = json.loads(config_path.read_text())
    seed_master = document.get("seed_master")
    if not isinstance(seed_master, str) or not seed_master:
        raise RuntimeError(f"stored campaign has no valid seed_master: {config_path}")
    return seed_master


def _resolve_seed_master(
    args: argparse.Namespace, paths: EvaluationPaths
) -> str:
    if args.seed_master is not None:
        return args.seed_master

    stored = _stored_seed_master(paths)
    if stored is not None:
        return stored

    if args.command == "report":
        raise FileNotFoundError(
            f"cannot recover seed master; campaign configuration is missing: "
            f"{paths.inputs / 'evaluation_config.json'}"
        )
    if args.command == "plan":
        return "xormap-complete-evaluation-plan-only"

    return (
        f"xormap-complete-evaluation-v2:{args.name}:"
        f"{secrets.token_hex(32)}"
    )


def _now() -> str:
    return datetime.now(timezone.utc).isoformat()


def _sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def _atomic_json(path: Path, value: Any) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix(path.suffix + ".tmp")
    temporary.write_text(json.dumps(value, indent=2, sort_keys=True) + "\n")
    temporary.replace(path)


def _atomic_text(path: Path, value: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix(path.suffix + ".tmp")
    temporary.write_text(value)
    temporary.replace(path)


def _write_csv(path: Path, rows: list[dict[str, Any]], fields: Iterable[str]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix(path.suffix + ".tmp")
    with temporary.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(fields), extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rows)
    temporary.replace(path)


def _configuration_fields(identifier: str) -> tuple[str, int, int | None]:
    match = CONFIGURATION_ID.fullmatch(identifier)
    if not match:
        raise ValueError(f"unexpected configuration identifier: {identifier}")
    return (
        match.group("mode"),
        int(match.group("width")),
        int(match.group("counter_width")) if match.group("counter_width") else None,
    )


def _base_generator_spec(config: EvaluationConfig, name: str) -> dict[str, Any]:
    return {
        "name": name,
        "sequence_bits": config.nist_sequence_bits,
        "modes": list(config.modes),
        "widths": list(WIDTHS),
        "nlctr_counter_widths": list(COUNTER_WIDTHS),
        "serializations": [{"word_order": "msb", "selection": "all"}],
        "burn_in_cycles": [0],
    }


def _nist_spec(config: EvaluationConfig, cohort: int) -> dict[str, Any]:
    start = cohort * config.nist_sequences_per_cohort
    spec = _base_generator_spec(
        config, f"{config.name}-nist-cohort-{cohort:03d}"
    )
    spec["seeds"] = {
        "master": f"{config.seed_master}:nist",
        "explicit": [],
        "random_start_index": start,
        "random_count": config.nist_sequences_per_cohort,
    }
    return spec


def _testu01_specs(config: EvaluationConfig) -> tuple[dict[str, Any], dict[str, Any]]:
    generator = _base_generator_spec(config, f"{config.name}-testu01-generator")
    generator["seeds"] = {
        "master": f"{config.seed_master}:testu01",
        "explicit": [],
        "random_count": config.cohorts,
    }
    campaign = {
        "schema": "xormap-testu01-campaign-v1",
        "name": f"{config.name}-rabbit-alphabit",
        "generator_spec": "testu01_generator.json",
        "batteries": [
            {"name": "rabbit", "bits": config.testu01_bits},
            {"name": "alphabit", "bits": config.testu01_bits, "r": 0, "s": 32},
        ],
        "seed_master": f"{config.seed_master}:testu01",
        "seed_indices": list(range(config.cohorts)),
        "explicit_seeds": [],
    }
    return generator, campaign


def _store_input(path: Path, value: dict[str, Any], force: bool) -> None:
    rendered = json.dumps(value, indent=2, sort_keys=True) + "\n"
    if path.exists() and path.read_text() != rendered and not force:
        raise RuntimeError(f"input changed at {path}; use --force or a new campaign name")
    _atomic_text(path, rendered)


def write_campaign_inputs(
    config: EvaluationConfig, paths: EvaluationPaths, force: bool
) -> tuple[list[Path], Path]:
    paths.inputs.mkdir(parents=True, exist_ok=True)
    nist_paths: list[Path] = []
    for cohort in range(config.cohorts):
        path = paths.inputs / f"nist_cohort_{cohort:03d}.json"
        _store_input(path, _nist_spec(config, cohort), force)
        nist_paths.append(path)
    generator, campaign = _testu01_specs(config)
    generator_path = paths.inputs / "testu01_generator.json"
    campaign_path = paths.inputs / "testu01_campaign.json"
    _store_input(generator_path, generator, force)
    _store_input(campaign_path, campaign, force)
    _atomic_json(
        paths.inputs / "evaluation_config.json",
        {"schema": SCHEMA, **asdict(config)},
    )
    return nist_paths, campaign_path


def campaign_plan(config: EvaluationConfig) -> dict[str, Any]:
    matrix_spec = _base_generator_spec(config, "plan")
    matrix_spec["seeds"] = {
        "master": f"{config.seed_master}:nist",
        "random_count": config.nist_sequences_per_cohort,
    }
    configuration_count = len(expand_spec(matrix_spec))
    nist_streams = (
        configuration_count * config.cohorts * config.nist_sequences_per_cohort
    )
    return {
        "schema": SCHEMA,
        "campaign": config.name,
        "modes": list(config.modes),
        "logical_cpus": os.cpu_count(),
        "configuration_count": configuration_count,
        "hardware_flows": configuration_count,
        "hardware_parallel_jobs": config.hardware_jobs,
        "vivado_threads_per_job": config.vivado_threads,
        "nist_cohorts": config.cohorts,
        "nist_sequences_per_cohort": config.nist_sequences_per_cohort,
        "nist_processes": configuration_count * config.cohorts,
        "nist_independent_sequences": nist_streams,
        "nist_total_bits": nist_streams * config.nist_sequence_bits,
        "nist_bundle_bytes": nist_streams * config.nist_sequence_bits // 8,
        "testu01_seeds_per_configuration": config.cohorts,
        "testu01_jobs": configuration_count * config.cohorts * 2,
        "testu01_batteries": ["rabbit", "alphabit"],
        "workers": config.workers,
    }


def generate_hardware_sources(config: EvaluationConfig, paths: EvaluationPaths) -> Path:
    matlab = shutil.which("matlab")
    if not matlab:
        raise FileNotFoundError("MATLAB is required to regenerate the complete HDL matrix")
    hdl_root = paths.hardware / "hdl"
    generator_dir = REPOSITORY / "Matlab" / "proposal_generators"
    widths = " ".join(str(value) for value in WIDTHS)
    counters = " ".join(str(value) for value in COUNTER_WIDTHS)
    output_text = str(hdl_root).replace("'", "''")
    generator_text = str(generator_dir).replace("'", "''")
    expression = (
        f"addpath('{generator_text}'); "
        f"generate_hardware_matrix([{widths}], [{counters}], '{output_text}');"
    )
    subprocess.run([matlab, "-batch", expression], cwd=REPOSITORY, check=True)
    manifest = hdl_root / "hardware_matrix_manifest.json"
    if not manifest.is_file():
        raise RuntimeError("MATLAB did not produce the hardware matrix manifest")
    document = json.loads(manifest.read_text())
    if document.get("configuration_count") != 77:
        raise RuntimeError("hardware manifest does not contain all 77 configurations")
    selected = [
        entry for entry in document["configurations"]
        if entry["mode"] in config.modes
    ]
    selected_manifest = hdl_root / "selected_hardware_matrix_manifest.json"
    _atomic_json(
        selected_manifest,
        {
            **document,
            "selected_modes": list(config.modes),
            "configuration_count": len(selected),
            "configurations": selected,
        },
    )
    return selected_manifest


def _hardware_complete(output: Path) -> bool:
    required = (
        "utilization_route.rpt",
        "timing_paths.rpt",
        "power_timing_saif.rpt",
        "timing_clean.saif",
        "job_config.json",
    )
    if not all((output / name).is_file() and (output / name).stat().st_size for name in required):
        return False
    power = (output / "power_timing_saif.rpt").read_text(errors="replace")
    return bool(
        re.search(r"\| Design Nets Matched\s+\| 100%", power)
        and re.search(r"\| Confidence Level\s+\| High", power)
    )


def _run_hardware_job(job: dict[str, Any]) -> dict[str, Any]:
    output = Path(job["output"])
    output.mkdir(parents=True, exist_ok=True)
    _atomic_json(output / "job_config.json", job["provenance"])
    log = output / "pipeline.log"
    environment = os.environ.copy()
    environment["XORMAP_VIVADO_THREADS"] = str(job["vivado_threads"])
    command = [
        str(REPOSITORY / "vivado" / "run_power_flow.sh"),
        job["hdl"],
        job["top"],
        str(job["K"]),
        str(output),
        str(job["period_ns"]),
        job["part"],
    ]
    started = time.time()
    with log.open("w", encoding="utf-8") as handle:
        completed = subprocess.run(
            command,
            cwd=REPOSITORY,
            env=environment,
            stdout=handle,
            stderr=subprocess.STDOUT,
        )
    result = {
        "configuration": job["id"],
        "returncode": completed.returncode,
        "elapsed_seconds": round(time.time() - started, 6),
        "output": str(output),
    }
    if completed.returncode == 0 and _hardware_complete(output):
        _atomic_json(output / "job_config.json", job["provenance"])
        result["status"] = "complete"
    else:
        result["status"] = "failed"
    return result


def run_hardware(
    config: EvaluationConfig,
    paths: EvaluationPaths,
    manifest_path: Path,
    force: bool,
) -> list[dict[str, Any]]:
    manifest = json.loads(manifest_path.read_text())
    raw_root = paths.hardware / "raw"
    raw_root.mkdir(parents=True, exist_ok=True)
    jobs: list[dict[str, Any]] = []
    completed_rows: list[dict[str, Any]] = []
    for entry in manifest["configurations"]:
        output = raw_root / entry["id"]
        hdl = Path(entry["hdl"])
        provenance = {
            "schema": "xormap-vivado-job-v1",
            "configuration": entry["id"],
            "hdl": str(hdl),
            "hdl_sha256": _sha256(hdl),
            "top": entry["top"],
            "K": int(entry["K"]),
            "counter_width": int(entry["counter_width"]),
            "part": config.fpga_part,
            "period_ns": config.period_ns,
            "vivado_threads": config.vivado_threads,
        }
        existing_config = output / "job_config.json"
        if _hardware_complete(output):
            if json.loads(existing_config.read_text()) != provenance:
                if not force:
                    raise RuntimeError(
                        f"completed hardware result has different provenance: {output}"
                    )
            else:
                completed_rows.append({
                    "configuration": entry["id"],
                    "status": "resumed",
                    "returncode": 0,
                    "elapsed_seconds": 0.0,
                    "output": str(output),
                })
                continue
        if output.exists() and force:
            shutil.rmtree(output)
        elif output.exists() and any(output.iterdir()):
            raise RuntimeError(f"incomplete hardware output exists: {output}; use --force")
        jobs.append({
            "id": entry["id"],
            "hdl": str(hdl),
            "top": entry["top"],
            "K": int(entry["K"]),
            "output": str(output),
            "period_ns": config.period_ns,
            "part": config.fpga_part,
            "vivado_threads": config.vivado_threads,
            "provenance": provenance,
        })

    results = list(completed_rows)
    with concurrent.futures.ThreadPoolExecutor(max_workers=config.hardware_jobs) as executor:
        futures = [executor.submit(_run_hardware_job, job) for job in jobs]
        for future in concurrent.futures.as_completed(futures):
            result = future.result()
            results.append(result)
            print(
                f"hardware {len(results)}/{len(manifest['configurations'])} "
                f"{result['configuration']} {result['status']}",
                flush=True,
            )
    failures = [item for item in results if item["status"] == "failed"]
    _atomic_json(
        paths.hardware / "hardware_run_manifest.json",
        {
            "schema": "xormap-vivado-campaign-v1",
            "created_utc": _now(),
            "configuration_count": len(results),
            "failed": len(failures),
            "jobs": sorted(results, key=lambda item: item["configuration"]),
        },
    )
    if failures:
        raise RuntimeError(f"{len(failures)} Vivado flows failed; inspect pipeline.log files")
    return results


def _match_number(pattern: str, text: str, label: str) -> float:
    match = re.search(pattern, text, re.MULTILINE)
    if not match:
        raise ValueError(f"cannot parse {label}")
    return float(match.group(1))


def _utilization_value(text: str, label: str) -> int:
    pattern = rf"\|\s*{re.escape(label)}\*?\s*\|\s*([0-9]+)\s*\|"
    return int(_match_number(pattern, text, label))


def collect_hardware(config: EvaluationConfig, paths: EvaluationPaths) -> list[dict[str, Any]]:
    manifest_path = paths.hardware / "hdl" / "hardware_matrix_manifest.json"
    if not manifest_path.is_file():
        return []
    manifest = json.loads(manifest_path.read_text())
    rows: list[dict[str, Any]] = []
    for entry in manifest["configurations"]:
        if entry["mode"] not in config.modes:
            continue
        output = paths.hardware / "raw" / entry["id"]
        mode, width, counter_width = _configuration_fields(entry["id"])
        row: dict[str, Any] = {
            "Configuration": entry["id"],
            "Model": mode,
            "K": width,
            "CounterBits": counter_width or "",
            "FPGA": config.fpga_part,
            "Bits_per_Cycle": width,
            "Status": "missing",
        }
        if _hardware_complete(output):
            utilization = (output / "utilization_route.rpt").read_text(errors="replace")
            timing = (output / "timing_paths.rpt").read_text(errors="replace")
            power = (output / "power_timing_saif.rpt").read_text(errors="replace")
            delay = _match_number(
                r"Data Path Delay:\s+([0-9.]+)ns", timing, "data-path delay"
            )
            dynamic_w = _match_number(
                r"\| Dynamic \(W\)\s*\|\s*([0-9.]+)", power, "dynamic power"
            )
            total_w = _match_number(
                r"\| Total On-Chip Power \(W\)\s*\|\s*([0-9.]+)",
                power,
                "total power",
            )
            fmax = 1000.0 / delay
            throughput = width * fmax / 1000.0
            energy = dynamic_w * config.period_ns * 1000.0 / width
            matched = re.search(r"\| Design Nets Matched\s+\|\s*([^|]+)", power)
            confidence = re.search(r"\| Confidence Level\s+\|\s*([^|]+)", power)
            row.update({
                "LUTs": _utilization_value(utilization, "Slice LUTs"),
                "FFs": _utilization_value(utilization, "Slice Registers"),
                "DSPs": _utilization_value(utilization, "DSPs"),
                "MFreq_MHz": f"{fmax:.3f}",
                "Throughput_Gbps": f"{throughput:.3f}",
                "Power_mW": f"{dynamic_w * 1000.0:.3f}",
                "Energy_pJ_per_bit": f"{energy:.3f}",
                "TotalPower_mW": f"{total_w * 1000.0:.3f}",
                "PowerClock_MHz": f"{1000.0 / config.period_ns:.3f}",
                "SAIFMatched": matched.group(1).strip() if matched else "",
                "PowerConfidence": confidence.group(1).strip() if confidence else "",
                "Status": "complete",
            })
        rows.append(row)
    _write_csv(paths.hardware / "hardware_results.csv", rows, HARDWARE_COLUMNS)
    return rows


def _existing_stream_campaign(spec_path: Path, output_root: Path) -> Path | None:
    spec = json.loads(spec_path.read_text())
    root = output_root / spec["name"]
    manifest = root / "campaign_manifest.json"
    if not manifest.is_file():
        return None
    document = json.loads(manifest.read_text())
    if document.get("spec") != spec:
        raise RuntimeError(f"bitstream campaign provenance mismatch: {root}")
    for configuration in document.get("configurations", []):
        bundle = Path(configuration["bundle"])
        expected = configuration["sequence_bits"] // 8 * configuration["sequence_count"]
        if not bundle.is_file() or bundle.stat().st_size != expected:
            raise RuntimeError(f"missing or truncated bitstream bundle: {bundle}")
    return manifest


def generate_nist_bitstreams(
    config: EvaluationConfig,
    paths: EvaluationPaths,
    specs: list[Path],
    force: bool,
) -> list[Path]:
    manifests: list[Path] = []
    for cohort, spec_path in enumerate(specs):
        existing = None if force else _existing_stream_campaign(spec_path, paths.bitstreams)
        if existing:
            print(f"bitstreams cohort {cohort + 1}/{config.cohorts} resumed", flush=True)
            manifests.append(existing)
            continue
        result = run_stream_campaign(
            spec_path,
            paths.bitstreams,
            config.workers,
            keep_individual=False,
            force=force,
        )
        manifests.append(
            paths.bitstreams / result["name"] / "campaign_manifest.json"
        )
    return manifests


def _nist_result_matches(
    summary_path: Path,
    bundle: Path,
    bits: int,
    sequences: int,
    parameters: NistParameters,
) -> bool:
    if not summary_path.is_file():
        return False
    try:
        summary = json.loads(summary_path.read_text())
    except (json.JSONDecodeError, OSError):
        return False
    return bool(
        summary.get("input", {}).get("bundle") == str(bundle.resolve())
        and summary.get("input", {}).get("sequence_bits") == bits
        and summary.get("input", {}).get("sequences") == sequences
        and summary.get("parameters") == asdict(parameters)
    )


def _nist_job(job: dict[str, Any]) -> dict[str, Any]:
    output = Path(job["output"])
    summary = run_nist(
        Path(job["bundle"]),
        job["bits"],
        job["sequences"],
        output,
        NistParameters(**job["parameters"]),
        tests=None,
        force=job["force"],
        build=False,
    )
    return {
        "configuration": job["configuration"],
        "cohort": job["cohort"],
        "output": str(output),
        "passed_rows": summary["passed_rows"],
        "failed_rows": summary["failed_rows"],
        "unevaluated_rows": summary["unevaluated_rows"],
        "report_rows": summary["report_rows"],
        "status": "complete",
    }


def run_nist_cohorts(
    config: EvaluationConfig,
    paths: EvaluationPaths,
    manifests: list[Path],
    force: bool,
) -> list[dict[str, Any]]:
    parameters = NistParameters(
        block_frequency_length=config.nist_block_frequency_length
    )
    build_reference(config.workers)
    jobs: list[dict[str, Any]] = []
    results: list[dict[str, Any]] = []
    for cohort, manifest_path in enumerate(manifests):
        manifest = json.loads(manifest_path.read_text())
        for configuration in manifest["configurations"]:
            output = paths.nist / f"cohort-{cohort:03d}" / configuration["id"]
            bundle = Path(configuration["bundle"]).resolve()
            summary_path = output / "summary.json"
            if not force and _nist_result_matches(
                summary_path,
                bundle,
                configuration["sequence_bits"],
                configuration["sequence_count"],
                parameters,
            ):
                summary = json.loads(summary_path.read_text())
                results.append({
                    "configuration": configuration["id"],
                    "cohort": cohort,
                    "output": str(output),
                    "passed_rows": summary["passed_rows"],
                    "failed_rows": summary["failed_rows"],
                    "unevaluated_rows": summary["unevaluated_rows"],
                    "report_rows": summary["report_rows"],
                    "status": "resumed",
                })
                continue
            if output.exists() and not force:
                raise RuntimeError(f"stale or incomplete NIST output: {output}; use --force")
            jobs.append({
                "configuration": configuration["id"],
                "cohort": cohort,
                "bundle": str(bundle),
                "bits": configuration["sequence_bits"],
                "sequences": configuration["sequence_count"],
                "output": str(output),
                "parameters": asdict(parameters),
                "force": force,
            })

    total = len(results) + len(jobs)
    with concurrent.futures.ProcessPoolExecutor(max_workers=config.workers) as executor:
        futures = [executor.submit(_nist_job, job) for job in jobs]
        for future in concurrent.futures.as_completed(futures):
            result = future.result()
            results.append(result)
            print(
                f"NIST {len(results)}/{total} cohort={result['cohort']} "
                f"{result['configuration']} failed={result['failed_rows']} "
                f"unevaluated={result['unevaluated_rows']}",
                flush=True,
            )
    results.sort(key=lambda item: (item["configuration"], item["cohort"]))
    _atomic_json(
        paths.nist / "nist_run_manifest.json",
        {
            "schema": "xormap-nist-multicohort-v1",
            "created_utc": _now(),
            "parameters": asdict(parameters),
            "cohorts": config.cohorts,
            "sequences_per_cohort": config.nist_sequences_per_cohort,
            "jobs": results,
        },
    )
    return results


def run_testu01(
    config: EvaluationConfig,
    paths: EvaluationPaths,
    campaign_path: Path,
    force: bool,
) -> dict[str, Any]:
    build_script = REPOSITORY / "software" / "testu01" / "build.sh"
    environment = os.environ.copy()
    environment["TESTU01_BUILD_WORKERS"] = str(config.workers)
    subprocess.run([str(build_script)], cwd=REPOSITORY, env=environment, check=True)
    result = run_testu01_campaign(
        campaign_path,
        paths.testu01,
        config.workers,
        default_driver(),
        force,
    )
    if result["failed_jobs"]:
        raise RuntimeError(f"{result['failed_jobs']} TestU01 jobs failed")
    campaign_root = paths.testu01 / f"{config.name}-rabbit-alphabit"
    aggregate_testu01(campaign_root)
    return result


def compile_cohort_tables(
    config: EvaluationConfig,
    paths: EvaluationPaths,
) -> list[Path]:
    methods: list[str] = []
    for mode in config.modes:
        if mode == "nlctr":
            methods.extend(f"nlctr-{counter}" for counter in COUNTER_WIDTHS)
        else:
            methods.append(mode)
    testu01_summary = (
        paths.testu01 / f"{config.name}-rabbit-alphabit" / "summary.csv"
    )
    table_root = paths.nist / "cohort_tables"
    outputs: list[Path] = []
    for method in methods:
        output = table_root if len(methods) == 1 else table_root / method
        compile_nist_cohort_tables(
            paths.nist,
            output,
            mode=method,
            testu01_summary=(testu01_summary if testu01_summary.is_file() else None),
        )
        outputs.append(output)
    return outputs


def _nist_seed_metadata(
    paths: EvaluationPaths, config: EvaluationConfig
) -> dict[tuple[str, int], dict[str, Any]]:
    metadata: dict[tuple[str, int], dict[str, Any]] = {}
    for cohort in range(config.cohorts):
        campaign = paths.bitstreams / f"{config.name}-nist-cohort-{cohort:03d}"
        manifest = json.loads((campaign / "campaign_manifest.json").read_text())
        for configuration in manifest["configurations"]:
            sequences = sorted(configuration["sequences"], key=lambda item: item["index"])
            metadata[(configuration["id"], cohort)] = {
                "nist_seed_index_start": cohort * config.nist_sequences_per_cohort,
                "nist_seed_index_end": (
                    (cohort + 1) * config.nist_sequences_per_cohort - 1
                ),
                "nist_first_seed_hex": sequences[0]["seed_hex"],
                "nist_last_seed_hex": sequences[-1]["seed_hex"],
                "nist_bundle_sha256": configuration["bundle_sha256"],
            }
    return metadata


def collect_statistical(
    config: EvaluationConfig, paths: EvaluationPaths
) -> tuple[list[dict[str, Any]], list[dict[str, Any]]]:
    nist_manifest_path = paths.nist / "nist_run_manifest.json"
    testu01_summary_path = (
        paths.testu01 / f"{config.name}-rabbit-alphabit" / "summary.csv"
    )
    if not nist_manifest_path.is_file() or not testu01_summary_path.is_file():
        return [], []
    nist_manifest = json.loads(nist_manifest_path.read_text())
    seed_metadata = _nist_seed_metadata(paths, config)
    nist_rows: dict[tuple[str, int], dict[str, Any]] = {}
    for result in nist_manifest["jobs"]:
        mode, width, counter_width = _configuration_fields(result["configuration"])
        evaluated = result["passed_rows"] + result["failed_rows"]
        key = (result["configuration"], int(result["cohort"]))
        nist_rows[key] = {
            "configuration": result["configuration"],
            "model": mode,
            "K": width,
            "counter_bits": counter_width or "",
            "cohort": int(result["cohort"]),
            "nist_passed": int(result["passed_rows"]),
            "nist_evaluated": evaluated,
            "nist_unevaluated": int(result["unevaluated_rows"]),
            **seed_metadata[key],
        }

    testu01_rows: dict[tuple[str, int, str], dict[str, str]] = {}
    with testu01_summary_path.open(newline="", encoding="utf-8") as handle:
        for row in csv.DictReader(handle):
            seed_id = row["seed_id"]
            match = re.fullmatch(r"seed-(\d+)", seed_id)
            if not match:
                raise ValueError(f"unexpected TestU01 seed id: {seed_id}")
            key = (row["configuration_id"], int(match.group(1)), row["battery"])
            testu01_rows[key] = row

    combined: list[dict[str, Any]] = []
    for key, nist in sorted(nist_rows.items()):
        configuration, cohort = key
        rabbit = testu01_rows[(configuration, cohort, "rabbit")]
        alphabit = testu01_rows[(configuration, cohort, "alphabit")]
        if rabbit["seed_hex"] != alphabit["seed_hex"]:
            raise RuntimeError(f"TestU01 seed mismatch for {configuration} cohort {cohort}")
        combined.append({
            **nist,
            "testu01_seed_index": cohort,
            "testu01_seed_hex": rabbit["seed_hex"],
            "rabbit_passed": int(rabbit["ordinary_p_values"]),
            "rabbit_evaluated": int(rabbit["statistic_count"]),
            "alphabit_passed": int(alphabit["ordinary_p_values"]),
            "alphabit_evaluated": int(alphabit["statistic_count"]),
        })

    def metric_score(row: dict[str, Any], prefix: str) -> tuple[float, int, int]:
        passed = int(row[f"{prefix}_passed"])
        evaluated = int(row[f"{prefix}_evaluated"])
        return passed / evaluated, passed, -int(row["cohort"])

    grouped: dict[str, list[dict[str, Any]]] = {}
    for row in combined:
        grouped.setdefault(str(row["configuration"]), []).append(row)
    best_rows: list[dict[str, Any]] = []
    for identifier, rows in sorted(grouped.items()):
        best_nist = max(rows, key=lambda row: metric_score(row, "nist"))
        best_rabbit = max(rows, key=lambda row: metric_score(row, "rabbit"))
        best_alphabit = max(rows, key=lambda row: metric_score(row, "alphabit"))
        for row in rows:
            row["best_nist"] = "yes" if row is best_nist else "no"
            row["best_rabbit"] = "yes" if row is best_rabbit else "no"
            row["best_alphabit"] = "yes" if row is best_alphabit else "no"
        mode, width, counter_width = _configuration_fields(identifier)
        best_rows.append({
            "configuration": identifier,
            "model": mode,
            "K": width,
            "counter_bits": counter_width or "",
            "nist_best_cohort": best_nist["cohort"],
            "nist_seed_indices": (
                f"{best_nist['nist_seed_index_start']}-"
                f"{best_nist['nist_seed_index_end']}"
            ),
            "nist_best": f"{best_nist['nist_passed']}/{best_nist['nist_evaluated']}",
            "nist_unevaluated": best_nist["nist_unevaluated"],
            "rabbit_best_seed": best_rabbit["testu01_seed_index"],
            "rabbit_seed_hex": best_rabbit["testu01_seed_hex"],
            "rabbit_best": (
                f"{best_rabbit['rabbit_passed']}/{best_rabbit['rabbit_evaluated']}"
            ),
            "alphabit_best_seed": best_alphabit["testu01_seed_index"],
            "alphabit_seed_hex": best_alphabit["testu01_seed_hex"],
            "alphabit_best": (
                f"{best_alphabit['alphabit_passed']}/"
                f"{best_alphabit['alphabit_evaluated']}"
            ),
        })

    cohort_fields = (
        "configuration", "model", "K", "counter_bits", "cohort",
        "nist_seed_index_start", "nist_seed_index_end", "nist_first_seed_hex",
        "nist_last_seed_hex", "nist_bundle_sha256", "nist_passed",
        "nist_evaluated", "nist_unevaluated", "best_nist",
        "testu01_seed_index", "testu01_seed_hex", "rabbit_passed",
        "rabbit_evaluated", "best_rabbit", "alphabit_passed",
        "alphabit_evaluated", "best_alphabit",
    )
    best_fields = tuple(best_rows[0].keys()) if best_rows else ()
    _write_csv(paths.statistical / "statistical_cohort_scores.csv", combined, cohort_fields)
    _write_csv(paths.statistical / "statistical_best_by_model_k.csv", best_rows, best_fields)
    return combined, best_rows


def _markdown_table(headers: list[str], rows: list[list[Any]]) -> str:
    output = [
        "| " + " | ".join(headers) + " |",
        "|" + "|".join("---" for _ in headers) + "|",
    ]
    output.extend("| " + " | ".join(str(value) for value in row) + " |" for row in rows)
    return "\n".join(output)


def write_report(
    config: EvaluationConfig,
    paths: EvaluationPaths,
    hardware_rows: list[dict[str, Any]],
    cohort_rows: list[dict[str, Any]],
    best_rows: list[dict[str, Any]],
) -> None:
    hardware_table = _markdown_table(
        [
            "Model", "K", "Ctr", "FPGA", "LUTs", "FFs", "DSPs",
            "MFreq (MHz)", "Bits/Cycle", "Throughput (Gbps)", "Power (mW)",
            "Energy (pJ/bit)",
        ],
        [
            [
                row.get("Model", ""), row.get("K", ""), row.get("CounterBits", ""),
                row.get("FPGA", ""), row.get("LUTs", ""), row.get("FFs", ""),
                row.get("DSPs", ""), row.get("MFreq_MHz", ""),
                row.get("Bits_per_Cycle", ""), row.get("Throughput_Gbps", ""),
                row.get("Power_mW", ""), row.get("Energy_pJ_per_bit", ""),
            ]
            for row in hardware_rows
        ],
    ) if hardware_rows else "Hardware results have not been collected yet."
    statistical_table = _markdown_table(
        [
            "Model", "K", "Ctr", "Best NIST cohort", "NIST rows",
            "Best Rabbit seed", "Rabbit", "Best Alphabit seed", "Alphabit",
        ],
        [
            [
                row["model"], row["K"], row["counter_bits"],
                row["nist_best_cohort"], row["nist_best"],
                f"{row['rabbit_best_seed']} (`{row['rabbit_seed_hex']}`)",
                row["rabbit_best"],
                f"{row['alphabit_best_seed']} (`{row['alphabit_seed_hex']}`)",
                row["alphabit_best"],
            ]
            for row in best_rows
        ],
    ) if best_rows else "Statistical results have not been collected yet."
    report = f"""# Complete XORmap FPGA and statistical evaluation

Generated by `software/run_complete_evaluation.sh` for campaign
`{config.name}`.

## Experimental configuration

- FPGA: `{config.fpga_part}`
- Vivado constraint and power-simulation period: `{config.period_ns}` ns
- Architectures: {', '.join(config.modes)}
- K values: {', '.join(map(str, WIDTHS))}
- NLCTR counter widths: {', '.join(map(str, COUNTER_WIDTHS))}
- Independent NIST cohorts per configuration: {config.cohorts}
- NIST sequences per cohort: {config.nist_sequences_per_cohort}
- Bits per NIST sequence: {config.nist_sequence_bits}
- TestU01 seeds per configuration: {config.cohorts}
- Rabbit/Alphabit `nb`: {config.testu01_bits}
- Worker processes: {config.workers}

## FPGA results

`Power (mW)` is Vivado's dynamic on-chip power from post-route timing
simulation activity annotated through SAIF. `Energy (pJ/bit)` uses that
dynamic power at the configured power-simulation clock. `MFreq` is the routed
critical data-path estimate, while throughput is `K * MFreq` because the full
K-bit state is emitted every enabled cycle. Static/total power, SAIF coverage,
confidence, raw checkpoints, reports, timing netlists, and simulation logs are
retained under `{paths.hardware}`.

{hardware_table}

Machine-readable table: `{paths.hardware / 'hardware_results.csv'}`.

## Statistical best results

Each NIST cohort is one ordered bundle of
{config.nist_sequences_per_cohort} independently seeded sequences. NIST uses
all 15 SP 800-22 Rev. 1a tests and reports component-row acceptance; the block
frequency length is {config.nist_block_frequency_length}. Rabbit and Alphabit
consume separate, unbroken live streams from the same bit-exact clock model,
because their batteries require substantially more data than a NIST bundle.

{statistical_table}

All cohort/seed scores and best flags are in
`{paths.statistical / 'statistical_cohort_scores.csv'}`. The compact table is
`{paths.statistical / 'statistical_best_by_model_k.csv'}`.
Per-cohort K-comparison tables for NIST, Rabbit, and Alphabit are under
`{paths.nist / 'cohort_tables'}` in Markdown, CSV, and LaTeX formats.

## Interpretation limits

NIST SP 800-22 and TestU01 are statistical screening tools. An accepted row,
an ordinary TestU01 p-value, or a best cohort does not certify cryptographic
security, unpredictability, entropy, or intrinsic seed quality. Isolated
threshold crossings are expected under repeated testing; inspect recurrence
across cohorts and the raw p-values. FPGA power is a Vivado estimate for the
declared device, constraints, activity interval, process, and environment—not
a physical board measurement.
"""
    _atomic_text(paths.report, report)


def _parse_stages(text: str) -> tuple[str, ...]:
    all_stages = ("hardware", "bitstreams", "nist", "testu01", "report")
    if text == "all":
        return all_stages
    stages = tuple(value.strip() for value in text.split(",") if value.strip())
    unknown = set(stages) - set(all_stages)
    if unknown:
        raise argparse.ArgumentTypeError(f"unknown stages: {sorted(unknown)}")
    if not stages:
        raise argparse.ArgumentTypeError("at least one stage is required")
    return stages


def _parse_modes(text: str) -> tuple[str, ...]:
    if text == "all":
        return MODES
    modes = tuple(value.strip() for value in text.split(",") if value.strip())
    if not modes:
        raise argparse.ArgumentTypeError("at least one generator mode is required")
    unknown = set(modes) - set(MODES)
    if unknown:
        raise argparse.ArgumentTypeError(f"unknown generator modes: {sorted(unknown)}")
    if len(set(modes)) != len(modes):
        raise argparse.ArgumentTypeError("generator modes must not contain duplicates")
    return modes


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="Run the complete XORmap FPGA/NIST/TestU01 evaluation"
    )
    commands = parser.add_subparsers(dest="command", required=True)
    for command in ("plan", "run", "report"):
        item = commands.add_parser(command)
        item.add_argument("--name", default="complete-evaluation")
        item.add_argument(
            "--modes",
            type=_parse_modes,
            default=MODES,
            help="comma-separated generator modes, or 'all' (default: all)",
        )
        item.add_argument("--cohorts", type=int, default=5)
        item.add_argument("--nist-sequences-per-cohort", type=int, default=100)
        item.add_argument("--nist-sequence-bits", type=int, default=1_000_000)
        item.add_argument("--testu01-bits", type=int, default=1 << 25)
        item.add_argument(
            "--seed-master",
            default=None,
            help=(
                "explicit reproducibility seed; by default a fresh master is "
                "generated for a new named campaign and reused when it is resumed"
            ),
        )
        item.add_argument("--workers", type=int, default=os.cpu_count() or 1)
        item.add_argument("--hardware-jobs", type=int, default=3)
        item.add_argument("--vivado-threads", type=int, default=8)
        item.add_argument("--part", default="xc7z007sclg225-1")
        item.add_argument("--period-ns", type=float, default=10.0)
        item.add_argument("--nist-block-frequency-length", type=int, default=20_000)
        if command == "run":
            item.add_argument("--stages", type=_parse_stages, default=_parse_stages("all"))
            item.add_argument("--force", action="store_true")
    return parser


def _config(args: argparse.Namespace, seed_master: str) -> EvaluationConfig:
    config = EvaluationConfig(
        name=args.name,
        modes=args.modes,
        cohorts=args.cohorts,
        nist_sequences_per_cohort=args.nist_sequences_per_cohort,
        nist_sequence_bits=args.nist_sequence_bits,
        testu01_bits=args.testu01_bits,
        seed_master=seed_master,
        workers=args.workers,
        hardware_jobs=args.hardware_jobs,
        vivado_threads=args.vivado_threads,
        fpga_part=args.part,
        period_ns=args.period_ns,
        nist_block_frequency_length=args.nist_block_frequency_length,
    )
    config.validate()
    return config


def main() -> int:
    args = build_parser().parse_args()
    paths = EvaluationPaths(REPOSITORY, args.name)
    config = _config(args, _resolve_seed_master(args, paths))
    plan = campaign_plan(config)
    if args.command == "plan":
        print(json.dumps(plan, indent=2, sort_keys=True))
        return 0
    if args.command == "report":
        hardware_rows = collect_hardware(config, paths)
        cohort_rows, best_rows = collect_statistical(config, paths)
        write_report(config, paths, hardware_rows, cohort_rows, best_rows)
        compile_cohort_tables(config, paths)
        print(paths.report)
        return 0

    stages = args.stages
    paths.statistical.mkdir(parents=True, exist_ok=True)
    nist_specs, testu01_campaign = write_campaign_inputs(config, paths, args.force)
    started = time.time()
    stage_status: dict[str, str] = {}
    nist_manifests: list[Path] = []
    if "hardware" in stages:
        hardware_manifest = generate_hardware_sources(config, paths)
        run_hardware(config, paths, hardware_manifest, args.force)
        stage_status["hardware"] = "complete"
    if "bitstreams" in stages:
        nist_manifests = generate_nist_bitstreams(
            config, paths, nist_specs, args.force
        )
        stage_status["bitstreams"] = "complete"
    if "nist" in stages:
        if not nist_manifests:
            nist_manifests = []
            for cohort, spec_path in enumerate(nist_specs):
                manifest = _existing_stream_campaign(spec_path, paths.bitstreams)
                if not manifest:
                    raise RuntimeError(
                        f"NIST bitstreams for cohort {cohort} are missing; "
                        "include the bitstreams stage"
                    )
                nist_manifests.append(manifest)
        run_nist_cohorts(config, paths, nist_manifests, args.force)
        stage_status["nist"] = "complete"
    if "testu01" in stages:
        run_testu01(config, paths, testu01_campaign, args.force)
        stage_status["testu01"] = "complete"
    if "report" in stages:
        hardware_rows = collect_hardware(config, paths)
        cohort_rows, best_rows = collect_statistical(config, paths)
        write_report(config, paths, hardware_rows, cohort_rows, best_rows)
        compile_cohort_tables(config, paths)
        stage_status["report"] = "complete"
    run_manifest = {
        "schema": SCHEMA,
        "created_utc": _now(),
        "elapsed_seconds": round(time.time() - started, 6),
        "config": asdict(config),
        "plan": plan,
        "stages": stage_status,
        "hardware_root": str(paths.hardware),
        "statistical_root": str(paths.statistical),
        "report": str(paths.report),
    }
    _atomic_json(paths.statistical / "run_manifest.json", run_manifest)
    print(json.dumps(run_manifest, indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
