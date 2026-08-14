"""Non-interactive, isolated runner for the official NIST STS 2.1.2 code."""

from __future__ import annotations

import concurrent.futures
import csv
import json
import math
import os
import re
import shutil
import subprocess
import time
from dataclasses import asdict, dataclass
from pathlib import Path


TESTS = (
    "Frequency", "BlockFrequency", "CumulativeSums", "Runs", "LongestRun",
    "Rank", "FFT", "NonOverlappingTemplate", "OverlappingTemplate",
    "Universal", "ApproximateEntropy", "RandomExcursions",
    "RandomExcursionsVariant", "Serial", "LinearComplexity",
)

PARAMETER_TESTS = (
    ("BlockFrequency", "block_frequency_length"),
    ("NonOverlappingTemplate", "non_overlapping_template_length"),
    ("OverlappingTemplate", "overlapping_template_length"),
    ("ApproximateEntropy", "approximate_entropy_length"),
    ("Serial", "serial_length"),
    ("LinearComplexity", "linear_complexity_length"),
)


@dataclass(frozen=True)
class NistParameters:
    block_frequency_length: int = 128
    non_overlapping_template_length: int = 9
    overlapping_template_length: int = 9
    approximate_entropy_length: int = 10
    serial_length: int = 16
    linear_complexity_length: int = 500

    def __post_init__(self) -> None:
        for key, value in asdict(self).items():
            if value <= 0:
                raise ValueError(f"{key} must be positive")
        # The supplied official template files cover m=2..21.
        if not 2 <= self.non_overlapping_template_length <= 21:
            raise ValueError("non-overlapping template length must be in [2,21]")
        if not 2 <= self.overlapping_template_length <= 21:
            raise ValueError("overlapping template length must be in [2,21]")
        if self.approximate_entropy_length > 30:
            raise ValueError("approximate-entropy length above 30 is not safely supported")
        if self.serial_length > 30:
            raise ValueError("serial length above 30 is not safely supported")


def validate_run(
    sequence_bits: int,
    sequences: int,
    tests: tuple[str, ...],
    parameters: NistParameters,
) -> list[str]:
    """Reject unsafe inputs and record NIST recommendation deviations."""

    if sequence_bits <= 0 or sequence_bits % 32:
        raise ValueError("sequence_bits must be positive and divisible by 32")
    if sequence_bits > 2_147_483_647:
        raise ValueError("the reference C implementation stores bit length in a signed int")
    if sequences <= 0:
        raise ValueError("sequences must be positive")

    p = parameters
    if "BlockFrequency" in tests and p.block_frequency_length > sequence_bits:
        raise ValueError("block-frequency length cannot exceed sequence_bits")
    if "LinearComplexity" in tests and p.linear_complexity_length > sequence_bits:
        raise ValueError("linear-complexity length cannot exceed sequence_bits")
    if "ApproximateEntropy" in tests:
        strict_limit = math.floor(math.log2(sequence_bits)) - 5
        if p.approximate_entropy_length >= strict_limit:
            raise ValueError(
                "approximate-entropy length must be < floor(log2(n))-5 "
                f"({strict_limit} for n={sequence_bits})"
            )
    if "Serial" in tests:
        maximum = math.floor(math.log2(sequence_bits)) - 2
        if p.serial_length >= maximum:
            raise ValueError(
                "serial length must be < floor(log2(n))-2 "
                f"({maximum} for n={sequence_bits})"
            )

    warnings: list[str] = []
    if sequence_bits < 1_000_000:
        warnings.append(
            "n is below 1,000,000 bits; this is suitable for integration checks, "
            "not the repository's full NIST campaign"
        )
    if sequences < 55:
        warnings.append(
            "fewer than 55 sequences gives fewer than about five expected samples "
            "per uniformity histogram bin"
        )
    if "BlockFrequency" in tests:
        blocks = sequence_bits // p.block_frequency_length
        if (
            p.block_frequency_length < 20
            or p.block_frequency_length <= 0.01 * sequence_bits
            or blocks >= 100
        ):
            warnings.append(
                "BlockFrequency is outside SP 800-22 Rev. 1a section 2.2.7: "
                "M>=20, M>0.01n, and N=floor(n/M)<100"
            )
    if "Rank" in tests and sequence_bits // 1024 < 38:
        warnings.append("Rank has fewer than the recommended 38 complete 32x32 matrices")
    if "Universal" in tests and sequence_bits < 387_840:
        warnings.append("Universal requires at least 387,840 bits for its smallest table")
    if "LinearComplexity" in tests:
        blocks = sequence_bits // p.linear_complexity_length
        if (
            p.linear_complexity_length < 500
            or p.linear_complexity_length > 5000
            or blocks < 200
        ):
            warnings.append(
                "LinearComplexity is outside the recommended "
                "500<=M<=5000 and N>=200 regime"
            )
    if "RandomExcursions" in tests or "RandomExcursionsVariant" in tests:
        warnings.append(
            "Random-excursion eligibility is data-dependent and needs at least 500 "
            "zero-crossing cycles per sequence"
        )
    return warnings


def package_root() -> Path:
    return Path(__file__).resolve().parents[1]


def build_reference(workers: int = 0) -> Path:
    vendor = package_root() / "vendor"
    executable = vendor / "assess"
    (vendor / "obj").mkdir(exist_ok=True)
    subprocess.run(
        ["make", "-C", str(vendor), f"-j{workers or (os.cpu_count() or 1)}", "assess"],
        check=True,
    )
    if not executable.is_file():
        raise RuntimeError("NIST STS build did not produce assess")
    return executable


def _reference_executable() -> Path:
    executable = package_root() / "vendor" / "assess"
    if not executable.is_file():
        raise FileNotFoundError(
            "NIST STS is not built; run `python -m xormap_nist build` first"
        )
    return executable


def _selected_tests(tests: list[str] | tuple[str, ...] | None) -> tuple[str, ...]:
    if not tests:
        return TESTS
    unknown = set(tests) - set(TESTS)
    if unknown:
        raise ValueError(f"unknown NIST tests: {sorted(unknown)}")
    return tuple(test for test in TESTS if test in tests)


def _stdin_script(
    bundle: Path,
    sequences: int,
    tests: tuple[str, ...],
    parameters: NistParameters,
) -> str:
    commands = ["0", str(bundle)]
    if tests == TESTS:
        commands.append("1")
    else:
        commands.extend(["0", "".join("1" if test in tests else "0" for test in TESTS)])

    selected_parameter_tests = [item for item in PARAMETER_TESTS if item[0] in tests]
    for position, (_, field) in enumerate(selected_parameter_tests, start=1):
        commands.extend([str(position), str(getattr(parameters, field))])
    if selected_parameter_tests:
        commands.append("0")
    commands.extend([str(sequences), "1"])
    return "\n".join(commands) + "\n"


def _prepare_runtime(output: Path, force: bool) -> Path:
    if output.exists():
        if not force:
            raise FileExistsError(f"output exists: {output}; pass --force to replace")
        shutil.rmtree(output)
    output.mkdir(parents=True)
    runtime = output / "runtime"
    algorithm = runtime / "experiments" / "AlgorithmTesting"
    for test in TESTS:
        (algorithm / test).mkdir(parents=True)
    (runtime / "templates").symlink_to(package_root() / "vendor" / "templates")
    return runtime


_REPORT_ROW = re.compile(
    r"^\s*(?P<bins>(?:\d+\s+){10})"
    r"(?:(?P<pvalue>\d+\.\d+)\s*(?P<uniform_star>\*)?|----)\s+"
    r"(?:(?P<passed>\d+)/(?P<total>\d+)\s*(?P<proportion_star>\*)?|------)\s+"
    r"(?P<test>[A-Za-z]+)\s*$"
)


def parse_report(report: Path) -> list[dict]:
    rows: list[dict] = []
    occurrence: dict[str, int] = {}
    for line in report.read_text(errors="replace").splitlines():
        match = _REPORT_ROW.match(line)
        if not match:
            continue
        values = match.groupdict()
        test = values["test"]
        occurrence[test] = occurrence.get(test, 0) + 1
        pvalue = float(values["pvalue"]) if values["pvalue"] else None
        passed = int(values["passed"]) if values["passed"] else None
        total = int(values["total"]) if values["total"] else None
        # Trust the reference program's unrounded star marker.  Recomputing
        # from the six-decimal display can turn a rounded ``0.000100 *`` into
        # a false pass.
        uniformity_pass = (
            None if pvalue is None else not bool(values["uniform_star"])
        )
        proportion_pass = (
            None if total is None else not bool(values["proportion_star"])
        )
        uniformity_meaningful = total is not None and total >= 55
        overall_pass = (
            None
            if (
                uniformity_pass is None
                or proportion_pass is None
                or not uniformity_meaningful
            )
            else uniformity_pass and proportion_pass
        )
        rows.append({
            "test": test,
            "subtest": occurrence[test],
            "histogram": [int(value) for value in values["bins"].split()],
            "uniformity_p_value": pvalue,
            "uniformity_pass": uniformity_pass,
            "passed_sequences": passed,
            "eligible_sequences": total,
            "pass_fraction": (passed / total) if total else None,
            "proportion_pass": proportion_pass,
            "uniformity_meaningful": uniformity_meaningful,
            "overall_pass": overall_pass,
        })
    return rows


def _write_csv(path: Path, rows: list[dict]) -> None:
    fields = (
        "test", "subtest", "uniformity_p_value", "uniformity_pass",
        "passed_sequences", "eligible_sequences", "pass_fraction",
        "proportion_pass", "uniformity_meaningful", "overall_pass",
    )
    with path.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        for row in rows:
            writer.writerow({key: row[key] for key in fields})


def run_nist(
    bundle: Path,
    sequence_bits: int,
    sequences: int,
    output: Path,
    parameters: NistParameters = NistParameters(),
    tests: list[str] | tuple[str, ...] | None = None,
    force: bool = False,
    build: bool = True,
) -> dict:
    output = output.resolve()
    selected = _selected_tests(tests)
    validation_warnings = validate_run(
        sequence_bits, sequences, selected, parameters
    )
    bundle = bundle.resolve()
    required_bytes = sequence_bits // 8 * sequences
    if bundle.stat().st_size != required_bytes:
        raise ValueError(
            f"bundle is {bundle.stat().st_size} bytes; expected exactly {required_bytes}"
        )
    executable = build_reference() if build else _reference_executable()
    runtime = _prepare_runtime(output, force)
    input_script = _stdin_script(bundle, sequences, selected, parameters)
    started = time.time()
    completed = subprocess.run(
        [str(executable), str(sequence_bits)],
        input=input_script,
        text=True,
        cwd=runtime,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
    )
    # The historical reference program returns 1 on success.
    if completed.returncode not in (0, 1):
        raise RuntimeError(
            f"NIST STS exited {completed.returncode}\n{completed.stdout[-4000:]}"
        )
    (output / "console.log").write_text(completed.stdout)
    report = runtime / "experiments" / "AlgorithmTesting" / "finalAnalysisReport.txt"
    if not report.is_file():
        raise RuntimeError(f"NIST STS did not produce {report}")
    shutil.copy2(report, output / "finalAnalysisReport.txt")
    rows = parse_report(report)
    if not rows:
        raise RuntimeError("could not parse any rows from the NIST final report")
    summary = {
        "schema": "xormap-nist-sts-result-v1",
        "reference": {
            "name": "NIST Statistical Test Suite",
            "version": "2.1.2 (2014 corrections; template-count compatibility fix)",
            "significance_level": 0.01,
        },
        "input": {
            "bundle": str(bundle),
            "sequence_bits": sequence_bits,
            "sequences": sequences,
            "required_bytes": required_bytes,
        },
        "tests": list(selected),
        "parameters": asdict(parameters),
        "validation_warnings": validation_warnings,
        "elapsed_seconds": round(time.time() - started, 6),
        "report_rows": len(rows),
        "passed_rows": sum(row["overall_pass"] is True for row in rows),
        "failed_rows": sum(row["overall_pass"] is False for row in rows),
        "unevaluated_rows": sum(row["overall_pass"] is None for row in rows),
        "rows": rows,
        "interpretation": (
            "Rows need both p-value uniformity >= 0.0001 and an unstarred "
            "pass proportion. Statistical passing is not cryptographic certification."
        ),
    }
    (output / "summary.json").write_text(json.dumps(summary, indent=2, sort_keys=True) + "\n")
    _write_csv(output / "summary.csv", rows)
    return summary


def _campaign_job(job: tuple) -> dict:
    config_id, bundle, bits, count, output, parameters, tests, force = job
    summary = run_nist(
        Path(bundle), bits, count, Path(output), NistParameters(**parameters),
        tests, force, build=False,
    )
    return {
        "configuration": config_id,
        "output": output,
        "rows": summary["report_rows"],
        "passed_rows": summary["passed_rows"],
        "failed_rows": summary["failed_rows"],
        "unevaluated_rows": summary["unevaluated_rows"],
        "elapsed_seconds": summary["elapsed_seconds"],
    }


def run_campaign_nist(
    manifest_path: Path,
    output_root: Path,
    workers: int = 0,
    parameters: NistParameters = NistParameters(),
    tests: list[str] | tuple[str, ...] | None = None,
    force: bool = False,
) -> dict:
    manifest_path = manifest_path.resolve()
    output_root = output_root.resolve()
    manifest = json.loads(manifest_path.read_text())
    worker_count = workers or (os.cpu_count() or 1)
    if worker_count <= 0:
        raise ValueError("workers must be positive, or zero to use all logical CPUs")
    # Build once in the parent.  Concurrent make invocations can race while a
    # freshly unpacked reference tree is being compiled.
    build_reference(worker_count)
    jobs = []
    for configuration in manifest["configurations"]:
        output = output_root / manifest["name"] / configuration["id"]
        jobs.append((
            configuration["id"], configuration["bundle"],
            configuration["sequence_bits"], configuration["sequence_count"],
            str(output), asdict(parameters), list(tests) if tests else None, force,
        ))
    started = time.time()
    results = []
    # Each reference STS process is single-threaded.  Parallel configurations
    # therefore provide the useful coarse-grained multicore scaling.
    with concurrent.futures.ProcessPoolExecutor(max_workers=worker_count) as executor:
        futures = [executor.submit(_campaign_job, job) for job in jobs]
        for future in concurrent.futures.as_completed(futures):
            result = future.result()
            results.append(result)
            print(
                f"NIST {len(results)}/{len(jobs)} {result['configuration']} "
                f"failed_rows={result['failed_rows']} "
                f"unevaluated_rows={result['unevaluated_rows']}",
                flush=True,
            )
    results.sort(key=lambda item: item["configuration"])
    if not results:
        raise ValueError("campaign manifest contains no configurations")
    aggregate = {
        "schema": "xormap-nist-campaign-v1",
        "source_manifest": str(manifest_path),
        "campaign": manifest["name"],
        "workers": worker_count,
        "elapsed_seconds": round(time.time() - started, 6),
        "configurations": results,
    }
    destination = output_root / manifest["name"]
    destination.mkdir(parents=True, exist_ok=True)
    (destination / "nist_campaign_summary.json").write_text(
        json.dumps(aggregate, indent=2, sort_keys=True) + "\n"
    )
    with (destination / "nist_campaign_summary.csv").open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=results[0].keys())
        writer.writeheader()
        writer.writerows(results)
    return aggregate
