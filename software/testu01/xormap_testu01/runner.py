"""Plan and execute isolated, reproducible TestU01 jobs for XORmap models.

The Python layer owns campaign expansion, seed derivation, transition-matrix
serialization, concurrency, and archival output.  Statistical testing stays
inside the native adapter linked to upstream TestU01.
"""

from __future__ import annotations

import concurrent.futures
import hashlib
import json
import math
import os
import platform
import re
import socket
import subprocess
import sys
import time
import uuid
from contextlib import contextmanager
from dataclasses import asdict, dataclass
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

from xormap_streams.campaign import expand_spec
from xormap_streams.model import XorMapModel, XorMapSetup
from xormap_streams.stream import StreamSetup, derive_seed, parse_seed


CAMPAIGN_SCHEMA = "xormap-testu01-campaign-v1"
PLAN_SCHEMA = "xormap-testu01-plan-v1"
RESULT_SCHEMA = "xormap-testu01-result-v1"
ORCHESTRATOR_VERSION = "xormap-testu01-orchestrator-v2"
PARSER_VERSION = 2
EXPECTED_TESTU01_VERSION = "1.2.3"
PINNED_TESTU01_COMMIT = "57e98bf33880daedc930739c81e39b89a8d24dba"
EXACT_DOUBLE_INTEGER_MAX = 1 << 53
BATTERIES = (
    "smallcrush",
    "crush",
    "bigcrush",
    "rabbit",
    "alphabit",
    "blockalphabit",
)
BIT_BATTERIES = frozenset(("rabbit", "alphabit", "blockalphabit"))
_SAFE_NAME = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._-]*$")
_CAMPAIGN_FIELDS = frozenset({
    "schema", "name", "generator_spec", "batteries", "seed_master",
    "seed_indices", "explicit_seeds",
})


class ArchiveMismatchError(RuntimeError):
    """An existing archive cannot be safely reused without explicit force."""


@dataclass(frozen=True)
class BatterySpec:
    """One native TestU01 battery invocation."""

    name: str
    bits: int | None = None
    r: int | None = None
    s: int | None = None

    def __post_init__(self) -> None:
        if not isinstance(self.name, str):
            raise ValueError("battery name must be a string")
        for field in ("bits", "r", "s"):
            value = getattr(self, field)
            if value is not None and (
                not isinstance(value, int) or isinstance(value, bool)
            ):
                raise ValueError(f"battery {field} must be an integer")
        if self.name not in BATTERIES:
            raise ValueError(
                f"unknown TestU01 battery {self.name!r}; choose from {BATTERIES}"
            )
        if self.name in BIT_BATTERIES:
            if self.bits is None or self.bits <= 0:
                raise ValueError(f"{self.name} requires a positive bits value")
            if self.bits > EXACT_DOUBLE_INTEGER_MAX:
                raise ValueError(
                    f"bits exceeds TestU01's exact double-integer limit "
                    f"({EXACT_DOUBLE_INTEGER_MAX})"
                )
            if self.name == "rabbit" and self.bits < 500:
                raise ValueError("rabbit requires at least 500 bits")
        elif any(value is not None for value in (self.bits, self.r, self.s)):
            raise ValueError(
                f"{self.name} does not accept bits, r, or s campaign parameters"
            )
        if (self.r is None) != (self.s is None):
            raise ValueError("r and s must be supplied together")
        if self.r is not None:
            if self.name not in ("alphabit", "blockalphabit"):
                raise ValueError(f"r and s are not supported for {self.name}")
            if not 0 <= self.r <= 31:
                raise ValueError("r must be in [0,31]")
            if not 1 <= self.s <= 32:
                raise ValueError("s must be in [1,32]")
            if self.r + self.s > 32:
                raise ValueError("r+s cannot exceed the 32-bit generator word")


def package_root() -> Path:
    return Path(__file__).resolve().parents[1]


def default_driver() -> Path:
    return package_root() / "native" / "xormap_testu01"


def _read_json(path: Path) -> dict[str, Any]:
    try:
        value = json.loads(path.read_text())
    except json.JSONDecodeError as error:
        raise ValueError(f"invalid JSON in {path}: {error}") from error
    if not isinstance(value, dict):
        raise ValueError(f"{path} must contain a JSON object")
    return value


def _safe_name(value: object, field: str) -> str:
    text = str(value)
    if text in (".", "..") or not _SAFE_NAME.fullmatch(text):
        raise ValueError(
            f"{field} must contain only letters, digits, '.', '_' and '-': {text!r}"
        )
    return text


def _parse_batteries(values: object) -> tuple[BatterySpec, ...]:
    if not isinstance(values, list) or not values:
        raise ValueError("batteries must be a non-empty list")
    batteries: list[BatterySpec] = []
    for value in values:
        if isinstance(value, str):
            battery = BatterySpec(value.lower())
        elif isinstance(value, dict):
            if "name" not in value:
                raise ValueError("each battery object requires name")
            unknown = set(value) - {"name", "bits", "r", "s"}
            if unknown:
                raise ValueError(f"unknown battery fields: {sorted(unknown)}")
            if not isinstance(value["name"], str):
                raise ValueError("battery name must be a string")
            for field in ("bits", "r", "s"):
                if value.get(field) is not None and (
                    not isinstance(value[field], int)
                    or isinstance(value[field], bool)
                ):
                    raise ValueError(f"battery {field} must be an integer")
            battery = BatterySpec(
                str(value["name"]).lower(),
                value.get("bits"), value.get("r"), value.get("s"),
            )
        else:
            raise ValueError("battery entries must be strings or objects")
        batteries.append(battery)
    names = [battery.name for battery in batteries]
    if len(set(names)) != len(names):
        raise ValueError("a campaign cannot contain a battery more than once")
    return tuple(batteries)


def _seed_requests(spec: dict[str, Any], width: int) -> list[dict[str, Any]]:
    raw_indices = spec.get("seed_indices", [])
    raw_explicit = spec.get("explicit_seeds", [])
    if not isinstance(raw_indices, list) or not isinstance(raw_explicit, list):
        raise ValueError("seed_indices and explicit_seeds must be lists")
    if any(not isinstance(value, int) or isinstance(value, bool) for value in raw_indices):
        raise ValueError("seed_indices must contain only integers")
    if any(
        not isinstance(value, (str, int)) or isinstance(value, bool)
        for value in raw_explicit
    ):
        raise ValueError("explicit_seeds must contain only strings or integers")
    indices = list(raw_indices)
    if any(index < 0 for index in indices):
        raise ValueError("seed_indices cannot contain negative values")
    if len(set(indices)) != len(indices):
        raise ValueError("seed_indices contains duplicates")
    if not indices and not raw_explicit:
        raise ValueError("campaign requires seed_indices and/or explicit_seeds")

    master = spec.get("seed_master", "xormap-testu01-v1")
    result: list[dict[str, Any]] = []
    for index in indices:
        seed = derive_seed(master, width, index)
        result.append({
            "id": f"seed-{index:06d}",
            "kind": "derived",
            "index": index,
            "label": f"derived:{index}",
            "value": seed,
        })
    for ordinal, raw in enumerate(raw_explicit):
        seed = parse_seed(str(raw), width)
        result.append({
            "id": f"seed-explicit-{ordinal:04d}",
            "kind": "explicit",
            "index": None,
            "label": str(raw),
            "value": seed,
        })
    values = [item["value"] for item in result]
    if len(set(values)) != len(values):
        raise ValueError(f"campaign resolves to duplicate seed values at K={width}")
    return result


def transition_rows(setup: XorMapSetup) -> tuple[int, ...]:
    """Return the exact linear row masks consumed by the clock-level model."""

    model = XorMapModel(setup, 0)
    if setup.mode == "baseline":
        return tuple(model.paper_matrix)
    if setup.mode == "filter":
        return tuple(model.primitive_matrix)
    return tuple(model.ranked_matrix)


def native_serialization(stream: StreamSetup) -> str:
    if stream.selection == "all":
        return f"all-{stream.word_order}"
    if stream.selection.startswith("lane:"):
        # A one-bit selection has no internal word-order distinction.
        return stream.selection
    if stream.selection.startswith("slice:"):
        _, high, low = stream.selection.split(":")
        return f"slice-{stream.word_order}:{high}:{low}"
    raise ValueError(f"unsupported serialization selection {stream.selection!r}")


def native_config_text(
    setup: XorMapSetup,
    stream: StreamSetup,
    seed: int,
) -> str:
    """Create the native V1 text configuration from the audited Python model."""

    if stream.include_loaded_word:
        raise ValueError(
            "the native TestU01 stream starts after the first enabled clock and "
            "does not support include_loaded_word"
        )
    if not 0 <= seed < (1 << setup.width):
        raise ValueError(f"seed does not fit in {setup.width} bits")
    digits = (setup.width + 3) // 4
    lines = [
        "format=xormap-testu01-v1",
        f"mode={setup.mode}",
        f"width={setup.width}",
        f"counter_width={setup.counter_width}",
        f"serialization={native_serialization(stream)}",
        f"seed=0x{seed:0{digits}X}",
        f"burn_in_cycles={stream.burn_in_cycles}",
    ]
    lines.extend(f"row={row:0{digits}X}" for row in transition_rows(setup))
    return "\n".join(lines) + "\n"


def _sha256_file(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def _sha256_text(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def _atomic_text(path: Path, value: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(f".{path.name}.tmp-{os.getpid()}")
    temporary.write_text(value)
    os.replace(temporary, path)


def _atomic_json(path: Path, value: object) -> None:
    _atomic_text(
        path,
        json.dumps(value, allow_nan=False, indent=2, sort_keys=True) + "\n",
    )


def load_campaign(campaign_path: Path) -> dict[str, Any]:
    """Load and validate a TestU01 campaign plus its referenced generator spec."""

    campaign_path = campaign_path.resolve()
    spec = _read_json(campaign_path)
    unknown = set(spec) - _CAMPAIGN_FIELDS
    if unknown:
        raise ValueError(f"unknown campaign fields: {sorted(unknown)}")
    if spec.get("schema") != CAMPAIGN_SCHEMA:
        raise ValueError(
            f"campaign schema must be {CAMPAIGN_SCHEMA!r}, got {spec.get('schema')!r}"
        )
    if "name" in spec and not isinstance(spec["name"], str):
        raise ValueError("campaign name must be a string")
    if "seed_master" in spec and not isinstance(spec["seed_master"], str):
        raise ValueError("seed_master must be a string")
    name = _safe_name(spec.get("name", campaign_path.stem), "campaign name")
    reference = spec.get("generator_spec")
    if not isinstance(reference, str) or not reference:
        raise ValueError("campaign requires a generator_spec path")
    generator_path = Path(reference)
    if not generator_path.is_absolute():
        generator_path = campaign_path.parent / generator_path
    generator_path = generator_path.resolve()
    if not generator_path.is_file():
        raise FileNotFoundError(f"generator_spec does not exist: {generator_path}")
    generator_spec = _read_json(generator_path)
    batteries = _parse_batteries(spec.get("batteries"))
    configurations = expand_spec(generator_spec)
    if not configurations:
        raise ValueError("generator_spec expands to no configurations")
    return {
        "path": campaign_path,
        "spec": spec,
        "name": name,
        "generator_path": generator_path,
        "generator_spec": generator_spec,
        "batteries": batteries,
        "configurations": configurations,
    }


def _job_records(campaign: dict[str, Any]) -> list[dict[str, Any]]:
    jobs: list[dict[str, Any]] = []
    for configuration_id, model, stream in campaign["configurations"]:
        _safe_name(configuration_id, "configuration identifier")
        for seed_record in _seed_requests(campaign["spec"], model.width):
            seed_hex = f"{seed_record['value']:0{(model.width + 3) // 4}X}"
            config_text = native_config_text(model, stream, seed_record["value"])
            for battery in campaign["batteries"]:
                relative = Path(configuration_id) / seed_record["id"] / battery.name
                identity = {
                    "configuration_id": configuration_id,
                    "seed_id": seed_record["id"],
                    "seed_hex": seed_hex,
                    "battery": asdict(battery),
                    "config_sha256": _sha256_text(config_text),
                }
                fingerprint = hashlib.sha256(
                    json.dumps(identity, sort_keys=True, separators=(",", ":")).encode()
                ).hexdigest()
                jobs.append({
                    "id": "/".join(relative.parts),
                    "configuration_id": configuration_id,
                    "model": asdict(model),
                    "stream": asdict(stream),
                    "seed": seed_record,
                    "seed_hex": seed_hex,
                    "battery": asdict(battery),
                    "relative_output": str(relative),
                    "config_text": config_text,
                    "job_fingerprint": fingerprint,
                })
    return jobs


def plan_campaign(campaign_path: Path) -> dict[str, Any]:
    campaign = load_campaign(campaign_path)
    jobs = _job_records(campaign)
    by_battery = {
        battery.name: sum(job["battery"]["name"] == battery.name for job in jobs)
        for battery in campaign["batteries"]
    }
    plan = {
        "schema": PLAN_SCHEMA,
        "name": campaign["name"],
        "campaign_spec": str(campaign["path"]),
        "campaign_spec_sha256": _sha256_file(campaign["path"]),
        "generator_spec": str(campaign["generator_path"]),
        "generator_spec_sha256": _sha256_file(campaign["generator_path"]),
        "configuration_count": len(campaign["configurations"]),
        "seed_count_per_configuration": len(
            _seed_requests(campaign["spec"], campaign["configurations"][0][1].width)
        ) if campaign["configurations"] else 0,
        "battery_count": len(campaign["batteries"]),
        "job_count": len(jobs),
        "jobs_by_battery": by_battery,
        "jobs": jobs,
    }
    identity = {
        "schema": PLAN_SCHEMA,
        "name": plan["name"],
        "campaign_spec_sha256": plan["campaign_spec_sha256"],
        "generator_spec_sha256": plan["generator_spec_sha256"],
        "jobs": [
            {"id": job["id"], "job_fingerprint": job["job_fingerprint"]}
            for job in jobs
        ],
    }
    plan["plan_fingerprint"] = hashlib.sha256(
        json.dumps(identity, sort_keys=True, separators=(",", ":")).encode()
    ).hexdigest()
    return plan


def _key_values(text: str) -> dict[str, str]:
    fields: dict[str, str] = {}
    for token in text.split():
        if "=" not in token:
            raise ValueError(f"malformed native marker token {token!r}")
        key, value = token.split("=", 1)
        if not key or key in fields:
            raise ValueError(f"invalid or duplicate native marker key {key!r}")
        fields[key] = value
    return fields


_INTEGER_MARKER_FIELDS = frozenset({
    "index", "local_index", "block", "width", "counter_width",
    "burn_in_cycles", "nbits", "r", "s", "tests", "callbacks", "bits",
    "clocks", "getbits_calls", "getu01_calls",
})
_FLOAT_MARKER_FIELDS = frozenset({"elapsed_seconds"})


def _marker_value(key: str, value: str) -> int | float | str:
    if key in _INTEGER_MARKER_FIELDS:
        try:
            return int(value, 0)
        except ValueError:
            return value
    if key not in _FLOAT_MARKER_FIELDS:
        return value
    try:
        numeric = float(value)
        return numeric if math.isfinite(numeric) else value
    except ValueError:
        return value


def classify_p_value(value: float) -> str:
    """Apply TestU01's conventional display bands without claiming a pass."""

    if not math.isfinite(value) or not 0.0 <= value <= 1.0:
        return "invalid"
    if value <= 1.0e-10 or value >= 1.0 - 1.0e-10:
        return "extreme"
    if value < 0.001 or value > 0.999:
        return "suspect"
    return "ordinary"


def parse_native_output(stdout: str) -> dict[str, Any]:
    """Parse strict machine-readable markers while leaving other output raw."""

    begins: list[dict[str, Any]] = []
    ends: list[dict[str, Any]] = []
    results: list[dict[str, Any]] = []
    for line_number, raw_line in enumerate(stdout.splitlines(), 1):
        line = raw_line.strip()
        if line.startswith("XORMAP_TESTU01_BEGIN"):
            suffix = line[len("XORMAP_TESTU01_BEGIN"):].strip()
            begins.append({
                key: _marker_value(key, value)
                for key, value in _key_values(suffix).items()
            })
        elif line.startswith("XORMAP_TESTU01_RESULT"):
            suffix = line[len("XORMAP_TESTU01_RESULT"):].strip()
            fields = _key_values(suffix)
            try:
                index = int(fields["index"], 0)
                p_value = float(fields["pvalue"])
                name_hex = fields["name_hex"]
                name = bytes.fromhex(name_hex).decode("utf-8", errors="replace")
            except (KeyError, ValueError) as error:
                raise ValueError(
                    f"malformed RESULT marker on line {line_number}: {error}"
                ) from error
            result = {
                "index": index,
                "name": name,
                "name_hex": name_hex,
                "p_value": p_value if math.isfinite(p_value) else None,
                "p_value_text": fields["pvalue"],
                "classification": classify_p_value(p_value),
            }
            optional = {
                key: _marker_value(key, value)
                for key, value in fields.items()
                if key not in {"index", "pvalue", "name_hex"}
            }
            result.update(optional)
            results.append(result)
        elif line.startswith("XORMAP_TESTU01_END"):
            suffix = line[len("XORMAP_TESTU01_END"):].strip()
            ends.append({
                key: _marker_value(key, value)
                for key, value in _key_values(suffix).items()
            })
    if len(begins) != 1:
        raise ValueError(f"expected one BEGIN marker, found {len(begins)}")
    if len(ends) != 1:
        raise ValueError(f"expected one END marker, found {len(ends)}")
    indices = [result["index"] for result in results]
    if len(set(indices)) != len(indices):
        raise ValueError("native output contains duplicate RESULT indices")
    results.sort(key=lambda result: result["index"])
    if indices and [result["index"] for result in results] != list(range(len(results))):
        raise ValueError("native RESULT indices must be contiguous from zero")
    declared_tests = ends[0].get("tests")
    if isinstance(declared_tests, int) and declared_tests != len(results):
        raise ValueError(
            f"END declares {declared_tests} tests but {len(results)} RESULT markers exist"
        )
    return {"begin": begins[0], "results": results, "end": ends[0]}


def _require_marker_value(
    marker: dict[str, Any], key: str, expected: object, marker_name: str
) -> None:
    if key not in marker:
        raise ValueError(f"{marker_name} marker is missing {key}")
    if marker[key] != expected:
        raise ValueError(
            f"{marker_name} {key} is {marker[key]!r}, expected {expected!r}"
        )


def validate_native_output(parsed: dict[str, Any], job: dict[str, Any]) -> None:
    """Bind native markers to the exact job that scheduled the process."""

    begin = parsed["begin"]
    end = parsed["end"]
    model = job["model"]
    stream = StreamSetup(**job["stream"])
    battery = job["battery"]
    expected_begin = {
        "battery": battery["name"],
        "mode": model["mode"],
        "width": model["width"],
        "counter_width": model["counter_width"],
        "serialization": native_serialization(stream),
        "burn_in_cycles": stream.burn_in_cycles,
        "nbits": battery.get("bits") or 0,
        "r": battery.get("r") if battery.get("r") is not None else 0,
        "s": battery.get("s") if battery.get("s") is not None else 32,
        "adapter_format": "xormap-testu01-native-v1",
        "config_format": "xormap-testu01-v1",
        "testu01_version": EXPECTED_TESTU01_VERSION,
        "testu01_source_commit": PINNED_TESTU01_COMMIT,
    }
    for key, expected in expected_begin.items():
        _require_marker_value(begin, key, expected, "BEGIN")
    compiler_hex = begin.get("compiler_hex")
    if not isinstance(compiler_hex, str) or not compiler_hex:
        raise ValueError("BEGIN compiler_hex must be a nonempty hexadecimal string")
    try:
        compiler = bytes.fromhex(compiler_hex)
    except ValueError as error:
        raise ValueError("BEGIN compiler_hex is not hexadecimal") from error
    if not compiler:
        raise ValueError("BEGIN compiler_hex decodes to an empty compiler identifier")
    if "seed" not in begin:
        raise ValueError("BEGIN marker is missing seed")
    try:
        observed_seed = int(str(begin["seed"]), 16)
    except ValueError as error:
        raise ValueError(f"BEGIN seed is not hexadecimal: {begin['seed']!r}") from error
    if observed_seed != job["seed"]["value"]:
        raise ValueError(
            f"BEGIN seed is {begin['seed']!r}, expected {job['seed_hex']}"
        )

    _require_marker_value(end, "battery", battery["name"], "END")
    _require_marker_value(end, "tests", len(parsed["results"]), "END")
    for key in ("callbacks", "bits", "clocks"):
        value = end.get(key)
        if not isinstance(value, int) or value < 0:
            raise ValueError(f"END {key} must be a non-negative integer")
    for result in parsed["results"]:
        for key in ("block", "local_index"):
            value = result.get(key)
            if not isinstance(value, int) or value < 0:
                raise ValueError(
                    f"RESULT index {result['index']} has invalid {key}: {value!r}"
                )


def _native_command(driver: Path, config: Path, battery: dict[str, Any]) -> list[str]:
    command = [
        str(driver), "--config", str(config), "--battery", battery["name"],
    ]
    if battery.get("bits") is not None:
        command.extend(("--nbits", str(battery["bits"])))
    if battery.get("r") is not None:
        command.extend(("--r", str(battery["r"]), "--s", str(battery["s"])))
    return command


def _summary_from_parsed(
    job: dict[str, Any],
    output: Path,
    command: list[str],
    returncode: int | None,
    elapsed_seconds: float,
    parsed: dict[str, Any] | None,
    error: str | None,
    resumed: bool,
    reparsed: bool,
) -> dict[str, Any]:
    config_path = output / "generator.conf"
    stdout_path = output / "stdout.log"
    stderr_path = output / "stderr.log"
    results = parsed["results"] if parsed is not None else []
    statistic_count = len(results)
    return {
        "schema": RESULT_SCHEMA,
        "orchestrator_version": ORCHESTRATOR_VERSION,
        "parser_version": PARSER_VERSION,
        "status": "complete" if error is None else "failed",
        "error": error,
        "id": job["id"],
        "job_fingerprint": job["job_fingerprint"],
        "configuration_id": job["configuration_id"],
        "model": job["model"],
        "stream": job["stream"],
        "seed": {
            key: value for key, value in job["seed"].items() if key != "value"
        },
        "seed_hex": job["seed_hex"],
        "battery": job["battery"],
        "driver": job["driver"],
        "driver_sha256": job["driver_sha256"],
        "command": command,
        "returncode": returncode,
        "config_path": str(config_path),
        "relative_config_path": f"{job['id']}/generator.conf",
        "config_sha256": _sha256_file(config_path),
        "stdout_path": str(stdout_path),
        "relative_stdout_path": f"{job['id']}/stdout.log",
        "stdout_sha256": _sha256_file(stdout_path),
        "stderr_path": str(stderr_path),
        "relative_stderr_path": f"{job['id']}/stderr.log",
        "stderr_sha256": _sha256_file(stderr_path),
        "relative_summary_path": f"{job['id']}/summary.json",
        "elapsed_seconds": round(elapsed_seconds, 6),
        "native_begin": parsed["begin"] if parsed is not None else None,
        "native_end": parsed["end"] if parsed is not None else None,
        "statistic_count": statistic_count,
        # Compatibility alias retained for v1 consumers.
        "test_count": statistic_count,
        "ordinary_p_values": sum(
            result["classification"] == "ordinary" for result in results
        ),
        "suspect_p_values": sum(
            result["classification"] == "suspect" for result in results
        ),
        "extreme_p_values": sum(
            result["classification"] == "extreme" for result in results
        ),
        "invalid_p_values": sum(
            result["classification"] == "invalid" for result in results
        ),
        "results": results,
        "resumed": resumed,
        "reparsed": reparsed,
    }


def _existing_result(
    output: Path,
    job: dict[str, Any],
    persist_reparse: bool = True,
) -> dict[str, Any] | None:
    """Validate every archived byte needed for safe reuse, then reparse it."""

    if not output.exists():
        return None
    if not output.is_dir():
        raise ArchiveMismatchError(f"job output is not a directory: {output}")
    summary_path = output / "summary.json"
    if not summary_path.is_file():
        if any(output.iterdir()):
            raise ArchiveMismatchError(
                f"incomplete job output has no completion summary: {output}; "
                "use --force to archive and restart"
            )
        return None
    try:
        summary = _read_json(summary_path)
    except (OSError, ValueError) as error:
        raise ArchiveMismatchError(f"cannot read {summary_path}: {error}") from error
    expected_fields = {
        "status": "complete",
        "returncode": 0,
        "job_fingerprint": job["job_fingerprint"],
        "driver_sha256": job["driver_sha256"],
    }
    for key, expected in expected_fields.items():
        if summary.get(key) != expected:
            raise ArchiveMismatchError(
                f"archived {key} mismatch for {job['id']}: "
                f"{summary.get(key)!r} != {expected!r}; use --force"
            )
    paths = {
        "config": output / "generator.conf",
        "stdout": output / "stdout.log",
        "stderr": output / "stderr.log",
    }
    if not all(path.is_file() for path in paths.values()):
        raise ArchiveMismatchError(
            f"archived job is missing config or raw logs: {output}; use --force"
        )
    expected_hashes = {
        "config_sha256": _sha256_text(job["config_text"]),
        "stdout_sha256": summary.get("stdout_sha256"),
        "stderr_sha256": summary.get("stderr_sha256"),
    }
    for field, expected in expected_hashes.items():
        if not isinstance(expected, str) or len(expected) != 64:
            raise ArchiveMismatchError(
                f"archived {field} is missing or invalid for {job['id']}; use --force"
            )
    actual_hashes = {
        "config_sha256": _sha256_file(paths["config"]),
        "stdout_sha256": _sha256_file(paths["stdout"]),
        "stderr_sha256": _sha256_file(paths["stderr"]),
    }
    for field, expected in expected_hashes.items():
        if actual_hashes[field] != expected:
            raise ArchiveMismatchError(
                f"archived {field} mismatch for {job['id']}; use --force"
            )
    try:
        parsed = parse_native_output(paths["stdout"].read_text(errors="replace"))
        validate_native_output(parsed, job)
    except ValueError as error:
        raise ArchiveMismatchError(
            f"archived native output is invalid for {job['id']}: {error}; use --force"
        ) from error
    command = _native_command(Path(job["driver"]), paths["config"], job["battery"])
    refreshed = _summary_from_parsed(
        job, output, command, summary.get("returncode"),
        float(summary.get("elapsed_seconds", 0.0)), parsed, None, True, True,
    )
    if persist_reparse:
        _atomic_json(summary_path, refreshed)
    return refreshed


def _run_job(job: dict[str, Any]) -> dict[str, Any]:
    output = Path(job["output"])
    output.mkdir(parents=True, exist_ok=True)
    summary_path = output / "summary.json"
    if not job["force"]:
        existing = _existing_result(output, job)
        if existing is not None:
            return existing

    # The summary is the completion marker.  Removing it before a forced or
    # stale rerun ensures an interruption cannot masquerade as a fresh result.
    summary_path.unlink(missing_ok=True)
    config_path = output / "generator.conf"
    stdout_path = output / "stdout.log"
    stderr_path = output / "stderr.log"
    _atomic_text(config_path, job["config_text"])
    command = _native_command(Path(job["driver"]), config_path, job["battery"])
    started = time.time()
    token = f"{os.getpid()}-{time.time_ns()}"
    stdout_temporary = output / f".stdout.log.tmp-{token}"
    stderr_temporary = output / f".stderr.log.tmp-{token}"
    returncode: int | None = None
    parsed: dict[str, Any] | None = None
    error: str | None = None
    with stdout_temporary.open("wb") as stdout_handle, stderr_temporary.open("wb") as stderr_handle:
        try:
            process = subprocess.Popen(
                command, stdout=stdout_handle, stderr=stderr_handle
            )
            returncode = process.wait()
        except OSError as run_error:
            error = f"could not execute native driver: {run_error}"
            stderr_handle.write((str(run_error) + "\n").encode())
        stdout_handle.flush()
        stderr_handle.flush()
        os.fsync(stdout_handle.fileno())
        os.fsync(stderr_handle.fileno())
    os.replace(stdout_temporary, stdout_path)
    os.replace(stderr_temporary, stderr_path)
    if error is None and returncode != 0:
        error = f"native driver exited with status {returncode}"
    if error is None:
        try:
            parsed = parse_native_output(stdout_path.read_text(errors="replace"))
            validate_native_output(parsed, job)
        except ValueError as parse_error:
            error = f"machine-marker validation failed: {parse_error}"

    elapsed = time.time() - started
    summary = _summary_from_parsed(
        job, output, command, returncode, elapsed, parsed, error, False, False
    )
    _atomic_json(summary_path, summary)
    return summary


def _utc_archive_id() -> str:
    stamp = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S.%fZ")
    return f"{stamp}-{uuid.uuid4().hex[:8]}"


def _pid_is_alive(pid: object) -> bool:
    if not isinstance(pid, int) or pid <= 0:
        return False
    try:
        os.kill(pid, 0)
    except ProcessLookupError:
        return False
    except PermissionError:
        return True
    return True


@contextmanager
def _campaign_lock(campaign_root: Path, force: bool):
    """Hold an exclusive, auditable lock for a campaign archive."""

    lock_path = campaign_root / ".campaign.lock"
    host = socket.gethostname()
    payload = {
        "schema": "xormap-testu01-lock-v1",
        "token": uuid.uuid4().hex,
        "pid": os.getpid(),
        "host": host,
        "created_utc": datetime.now(timezone.utc).isoformat(),
    }
    while True:
        try:
            descriptor = os.open(
                lock_path, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o644
            )
        except FileExistsError:
            unreadable = False
            try:
                existing = _read_json(lock_path)
            except (OSError, ValueError) as error:
                if not force:
                    raise ArchiveMismatchError(
                        f"campaign lock is unreadable: {lock_path}; use --force "
                        "only after confirming no campaign is active"
                    ) from error
                existing = {"unreadable": str(error)}
                unreadable = True
            if unreadable:
                stale_root = campaign_root / "archive" / "stale-locks"
                stale_root.mkdir(parents=True, exist_ok=True)
                os.replace(lock_path, stale_root / f"{_utc_archive_id()}.json")
                continue
            same_host = existing.get("host") == host
            if not same_host or _pid_is_alive(existing.get("pid")):
                raise ArchiveMismatchError(
                    f"campaign is locked by {existing}; refusing concurrent access"
                )
            if not force:
                raise ArchiveMismatchError(
                    f"stale campaign lock exists: {existing}; use --force to archive it"
                )
            stale_root = campaign_root / "archive" / "stale-locks"
            stale_root.mkdir(parents=True, exist_ok=True)
            os.replace(lock_path, stale_root / f"{_utc_archive_id()}.json")
            continue
        else:
            with os.fdopen(descriptor, "w") as handle:
                handle.write(json.dumps(payload, sort_keys=True) + "\n")
                handle.flush()
                os.fsync(handle.fileno())
            break
    try:
        yield payload
    finally:
        try:
            current = _read_json(lock_path)
        except (OSError, ValueError):
            current = None
        if current is not None and current.get("token") == payload["token"]:
            lock_path.unlink()


def _archive_material(
    campaign_root: Path,
    reason: str,
    previous_plan: dict[str, Any] | None,
    replacement_plan: dict[str, Any],
) -> Path | None:
    material = [
        path for path in campaign_root.iterdir()
        if path.name not in {"archive", ".campaign.lock"}
    ]
    if not material:
        return None
    destination = campaign_root / "archive" / _utc_archive_id()
    destination.mkdir(parents=True)
    for path in material:
        os.replace(path, destination / path.name)
    _atomic_json(destination / "archive_metadata.json", {
        "schema": "xormap-testu01-archive-v1",
        "reason": reason,
        "archived_utc": datetime.now(timezone.utc).isoformat(),
        "previous_plan_fingerprint": (
            previous_plan.get("plan_fingerprint") if previous_plan else None
        ),
        "replacement_plan_fingerprint": replacement_plan["plan_fingerprint"],
        "preserved_entries": sorted(path.name for path in material),
    })
    return destination


def _native_provenance(driver: Path) -> dict[str, Any]:
    provenance: dict[str, Any] = {
        "expected_testu01_version": EXPECTED_TESTU01_VERSION,
        "pinned_testu01_commit": PINNED_TESTU01_COMMIT,
        "driver": str(driver),
        "driver_sha256": _sha256_file(driver),
        "native_query": None,
    }
    attempts = []
    for option in ("--about", "--version"):
        try:
            completed = subprocess.run(
                [str(driver), option], capture_output=True, text=True,
                errors="replace", timeout=10, check=False,
            )
            attempt = {
                "command": [str(driver), option],
                "returncode": completed.returncode,
                "stdout": completed.stdout,
                "stderr": completed.stderr,
            }
        except (OSError, subprocess.TimeoutExpired) as error:
            attempt = {
                "command": [str(driver), option],
                "returncode": None,
                "stdout": "",
                "stderr": str(error),
            }
        attempts.append(attempt)
        if attempt["returncode"] == 0 and attempt["stdout"].strip():
            provenance["native_query"] = attempt
            marker = next((
                line.strip() for line in attempt["stdout"].splitlines()
                if line.strip().startswith("XORMAP_TESTU01_VERSION")
            ), None)
            if marker is not None:
                fields = _key_values(
                    marker[len("XORMAP_TESTU01_VERSION"):].strip()
                )
                compiler_hex = fields.get("compiler_hex")
                if compiler_hex is not None:
                    try:
                        fields["compiler"] = bytes.fromhex(compiler_hex).decode(
                            "utf-8", errors="replace"
                        )
                    except ValueError as error:
                        raise RuntimeError(
                            f"native --version has invalid compiler_hex: {compiler_hex}"
                        ) from error
                provenance["native_report"] = fields
                if fields.get("testu01_version") != EXPECTED_TESTU01_VERSION:
                    raise RuntimeError(
                        "native TestU01 version does not match the pinned archive: "
                        f"{fields.get('testu01_version')!r} != "
                        f"{EXPECTED_TESTU01_VERSION!r}"
                    )
                if fields.get("testu01_source_commit") != PINNED_TESTU01_COMMIT:
                    raise RuntimeError(
                        "native TestU01 source commit does not match the pin: "
                        f"{fields.get('testu01_source_commit')!r} != "
                        f"{PINNED_TESTU01_COMMIT!r}"
                    )
            break
    if provenance["native_query"] is None:
        provenance["unsupported_query_attempts"] = attempts
    return provenance


def _archival_plan(
    plan: dict[str, Any], driver: Path, provenance: dict[str, Any]
) -> dict[str, Any]:
    result = {key: value for key, value in plan.items() if key != "jobs"}
    result.update({
        "orchestrator_version": ORCHESTRATOR_VERSION,
        "parser_version": PARSER_VERSION,
        "driver": str(driver),
        "driver_sha256": provenance["driver_sha256"],
        "testu01": {
            "expected_version": EXPECTED_TESTU01_VERSION,
            "pinned_commit": PINNED_TESTU01_COMMIT,
        },
    })
    result["jobs"] = [
        {key: value for key, value in job.items() if key != "config_text"}
        for job in plan["jobs"]
    ]
    return result


def _assert_archive_identity(
    existing: dict[str, Any], expected: dict[str, Any]
) -> None:
    for key in (
        "schema", "name", "plan_fingerprint", "campaign_spec_sha256",
        "generator_spec_sha256", "driver_sha256",
    ):
        if existing.get(key) != expected.get(key):
            raise ArchiveMismatchError(
                f"existing campaign {key} mismatch: {existing.get(key)!r} != "
                f"{expected.get(key)!r}; use --force to preserve and replace it"
            )


def _preflight_jobs(campaign_root: Path, jobs: list[dict[str, Any]]) -> None:
    manifest_path = campaign_root / "campaign_manifest.json"
    manifest_jobs: dict[str, dict[str, Any]] | None = None
    if manifest_path.is_file():
        try:
            manifest = _read_json(manifest_path)
            manifest_jobs = {item["id"]: item for item in manifest["jobs"]}
        except (OSError, KeyError, TypeError, ValueError) as error:
            raise ArchiveMismatchError(
                f"campaign manifest is unreadable or malformed: {error}; use --force"
            ) from error
    for job in jobs:
        output = Path(job["output"])
        existing = _existing_result(output, job, persist_reparse=False)
        if existing is None or manifest_jobs is None:
            continue
        archived = manifest_jobs.get(job["id"])
        if archived is None:
            raise ArchiveMismatchError(
                f"campaign manifest is missing completed job {job['id']}; use --force"
            )
        actual = {
            "config_sha256": existing["config_sha256"],
            "stdout_sha256": existing["stdout_sha256"],
            "stderr_sha256": existing["stderr_sha256"],
        }
        for field, value in actual.items():
            if archived.get(field) != value:
                raise ArchiveMismatchError(
                    f"campaign manifest {field} mismatch for {job['id']}; use --force"
                )


def run_campaign(
    campaign_path: Path,
    output_root: Path,
    workers: int = 0,
    driver: Path | None = None,
    force: bool = False,
) -> dict[str, Any]:
    """Run one native subprocess per config/seed/battery using a process pool."""

    if workers < 0:
        raise ValueError("workers must be positive, or zero for all logical CPUs")
    worker_count = workers or (os.cpu_count() or 1)
    driver = (driver or default_driver()).resolve()
    if not driver.is_file():
        raise FileNotFoundError(
            f"native TestU01 driver not found: {driver}; run software/testu01/build.sh"
        )
    if not os.access(driver, os.X_OK):
        raise PermissionError(f"native TestU01 driver is not executable: {driver}")
    provenance = _native_provenance(driver)
    driver_sha256 = provenance["driver_sha256"]
    plan = plan_campaign(campaign_path)
    campaign_root = output_root.resolve() / plan["name"]
    campaign_root.mkdir(parents=True, exist_ok=True)
    expected_plan = _archival_plan(plan, driver, provenance)

    with _campaign_lock(campaign_root, force):
        plan_path = campaign_root / "plan.json"
        previous_plan: dict[str, Any] | None = None
        if plan_path.exists():
            try:
                previous_plan = _read_json(plan_path)
            except (OSError, ValueError) as error:
                if not force:
                    raise ArchiveMismatchError(
                        f"existing campaign plan is unreadable: {error}; use --force"
                    ) from error
        material = [
            path for path in campaign_root.iterdir()
            if path.name not in {"archive", ".campaign.lock"}
        ]
        archive_path: Path | None = None
        if force:
            reason = "explicit --force replacement"
            if previous_plan is not None:
                mismatches = []
                for key in (
                    "plan_fingerprint", "campaign_spec_sha256",
                    "generator_spec_sha256", "driver_sha256",
                ):
                    if previous_plan.get(key) != expected_plan.get(key):
                        mismatches.append(key)
                if mismatches:
                    reason += f"; mismatched {','.join(mismatches)}"
            archive_path = _archive_material(
                campaign_root, reason, previous_plan, expected_plan
            )
        elif previous_plan is not None:
            _assert_archive_identity(previous_plan, expected_plan)
        elif material:
            raise ArchiveMismatchError(
                f"campaign directory contains material without a valid plan: "
                f"{campaign_root}; use --force to preserve and replace it"
            )

        _atomic_json(plan_path, expected_plan)
        scheduled = [{
            **record,
            "output": str(campaign_root / record["relative_output"]),
            "driver": str(driver),
            "driver_sha256": driver_sha256,
            # Campaign-level force already moved every old leaf to archive.
            "force": False,
        } for record in plan["jobs"]]
        _preflight_jobs(campaign_root, scheduled)

        started = time.time()
        summaries: list[dict[str, Any]] = []
        with concurrent.futures.ProcessPoolExecutor(max_workers=worker_count) as executor:
            futures = [executor.submit(_run_job, job) for job in scheduled]
            for completed_count, future in enumerate(
                concurrent.futures.as_completed(futures), 1
            ):
                summaries.append(future.result())
                if (
                    completed_count % worker_count == 0
                    or completed_count == len(futures)
                ):
                    print(
                        f"completed {completed_count}/{len(futures)} TestU01 jobs",
                        flush=True,
                    )
        summaries.sort(key=lambda item: item["id"])
        manifest = {
            "schema": "xormap-testu01-run-v1",
            "orchestrator_version": ORCHESTRATOR_VERSION,
            "parser_version": PARSER_VERSION,
            "name": plan["name"],
            "plan_fingerprint": plan["plan_fingerprint"],
            "campaign_root": str(campaign_root),
            "campaign_spec": plan["campaign_spec"],
            "campaign_spec_sha256": plan["campaign_spec_sha256"],
            "generator_spec": plan["generator_spec"],
            "generator_spec_sha256": plan["generator_spec_sha256"],
            "driver": str(driver),
            "driver_sha256": driver_sha256,
            "tool_provenance": provenance,
            "workers": worker_count,
            "logical_cpus": os.cpu_count(),
            "platform": platform.platform(),
            "python": sys.version,
            "elapsed_seconds": round(time.time() - started, 6),
            "job_count": len(summaries),
            "completed_jobs": sum(
                item["status"] == "complete" for item in summaries
            ),
            "failed_jobs": sum(
                item["status"] != "complete" for item in summaries
            ),
            "resumed_jobs": sum(bool(item.get("resumed")) for item in summaries),
            "reparsed_jobs": sum(bool(item.get("reparsed")) for item in summaries),
            "force_archive": str(archive_path) if archive_path else None,
            "jobs": [],
        }
        for item in summaries:
            summary_path = campaign_root / item["id"] / "summary.json"
            manifest["jobs"].append({
                "id": item["id"],
                "status": item["status"],
                "error": item.get("error"),
                "summary": str(summary_path),
                "relative_summary_path": f"{item['id']}/summary.json",
                "summary_sha256": _sha256_file(summary_path),
                "config_sha256": item["config_sha256"],
                "stdout_sha256": item["stdout_sha256"],
                "stderr_sha256": item["stderr_sha256"],
            })
        _atomic_json(campaign_root / "campaign_manifest.json", manifest)

        # Import lazily to keep runner usable for marker/config unit tests in
        # isolation and to avoid a module cycle.
        from .aggregate import aggregate_campaign

        manifest["aggregate"] = aggregate_campaign(campaign_root)
        _atomic_json(campaign_root / "campaign_manifest.json", manifest)
        return manifest
