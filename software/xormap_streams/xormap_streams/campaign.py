"""Multicore, reproducible bitstream campaign expansion and generation."""

from __future__ import annotations

import concurrent.futures
import hashlib
import json
import math
import os
import shutil
import time
from dataclasses import asdict
from pathlib import Path

from .model import MODES, XorMapSetup
from .stream import (
    StreamSetup, bits_per_cycle, derive_seed, generate_packed, parse_seed,
)


def _configuration_id(model: XorMapSetup, stream: StreamSetup) -> str:
    pieces = [model.mode, f"k{model.width}"]
    if model.mode == "nlctr":
        pieces.append(f"ctr{model.counter_width}")
    pieces.extend([
        stream.selection.replace(":", "-"),
        stream.word_order,
        f"burn{stream.burn_in_cycles}",
    ])
    if stream.include_loaded_word:
        pieces.append("include-load")
    return "__".join(pieces)


def expand_spec(spec: dict) -> list[tuple[str, XorMapSetup, StreamSetup]]:
    widths = [int(value) for value in spec["widths"]]
    modes = spec.get("modes", list(MODES))
    serializations = spec.get(
        "serializations", [{"word_order": "msb", "selection": "all"}]
    )
    burn_ins = spec.get("burn_in_cycles", [0])
    counter_widths = spec.get("nlctr_counter_widths", [64])
    configurations: list[tuple[str, XorMapSetup, StreamSetup]] = []
    for mode in modes:
        for width in widths:
            setup_values = counter_widths if mode == "nlctr" else [64]
            for counter_width in setup_values:
                if mode == "nlctr" and counter_width > width:
                    continue
                model = XorMapSetup(mode, width, counter_width)
                for serialization in serializations:
                    order_spec = serialization.get("word_order", "msb")
                    orders = ("msb", "lsb") if order_spec == "both" else (order_spec,)
                    selection_spec = serialization.get("selection", "all")
                    if selection_spec == "lanes:all":
                        selections = tuple(f"lane:{lane}" for lane in range(width))
                    elif selection_spec == "slices:all":
                        selections = tuple(
                            f"slice:{high}:{low}"
                            for high in range(width)
                            for low in range(high + 1)
                        )
                    else:
                        selections = (selection_spec,)
                    for order in orders:
                        for selection in selections:
                            for burn_in in burn_ins:
                                stream = StreamSetup(
                                    word_order=order,
                                    selection=selection,
                                    burn_in_cycles=int(burn_in),
                                    include_loaded_word=bool(
                                        serialization.get("include_loaded_word", False)
                                    ),
                                )
                                identifier = _configuration_id(model, stream)
                                configurations.append((identifier, model, stream))
    identifiers = [item[0] for item in configurations]
    if len(set(identifiers)) != len(identifiers):
        raise ValueError("campaign expands to duplicate configuration identifiers")
    return configurations


def campaign_seeds(spec: dict, width: int) -> list[tuple[str, int]]:
    seed_spec = spec.get("seeds", {})
    seeds: list[tuple[str, int]] = []
    for text in seed_spec.get("explicit", []):
        seeds.append((str(text), parse_seed(str(text), width)))
    if seed_spec.get("onehot_all", False):
        seeds.extend((f"onehot:{bit}", 1 << bit) for bit in range(width))
    if seed_spec.get("exhaustive", False):
        maximum_width = int(seed_spec.get("exhaustive_max_width", 20))
        if width > maximum_width:
            raise ValueError(
                f"exhaustive seeds requested at K={width}; increase "
                f"exhaustive_max_width above {maximum_width} explicitly if intended"
            )
        seeds.extend((f"exhaustive:{seed}", seed) for seed in range(1 << width))
    master = str(seed_spec.get("master", "xormap-nist-default-v1"))
    random_start = int(seed_spec.get("random_start_index", 0))
    random_count = int(seed_spec.get("random_count", 0))
    if random_start < 0:
        raise ValueError("random_start_index cannot be negative")
    if random_count < 0:
        raise ValueError("random_count cannot be negative")
    for index in range(random_start, random_start + random_count):
        seeds.append((f"derived:{index}", derive_seed(master, width, index)))
    if not seeds:
        raise ValueError("campaign must request explicit seeds or random_count")
    values = [value for _, value in seeds]
    if len(set(values)) != len(values):
        raise ValueError(f"campaign contains duplicate K={width} seed values")
    return seeds


def plan_campaign(spec_path: Path, keep_individual: bool = True) -> dict:
    """Expand a campaign without writing bitstreams and estimate its cost."""

    spec_path = spec_path.resolve()
    spec = json.loads(spec_path.read_text())
    bit_count = int(spec["sequence_bits"])
    configurations = expand_spec(spec)
    records = []
    stream_count = 0
    total_cycles = 0
    for identifier, model, stream in configurations:
        seeds = campaign_seeds(spec, model.width)
        emitted = bits_per_cycle(model.width, stream.selection)
        generated_cycles = math.ceil(bit_count / emitted)
        per_sequence_cycles = stream.burn_in_cycles + generated_cycles
        if stream.include_loaded_word:
            per_sequence_cycles -= 1
        count = len(seeds)
        stream_count += count
        total_cycles += per_sequence_cycles * count
        records.append({
            "id": identifier,
            "sequence_count": count,
            "bits_per_cycle": emitted,
            "cycles_per_sequence": per_sequence_cycles,
        })
    bundle_bytes = math.ceil(bit_count / 8) * stream_count
    return {
        "name": spec.get("name", spec_path.stem),
        "spec_path": str(spec_path),
        "configuration_count": len(configurations),
        "stream_count": stream_count,
        "sequence_bits": bit_count,
        "estimated_hardware_cycles": total_cycles,
        "bundle_bytes": bundle_bytes,
        "individual_bytes": bundle_bytes if keep_individual else 0,
        "total_bitstream_bytes": bundle_bytes * (2 if keep_individual else 1),
        "configurations": records,
    }


def _generate_job(job: tuple) -> dict:
    (
        config_dir_text, sequence_index, seed_label, seed, model_dict,
        stream_dict, bit_count,
    ) = job
    config_dir = Path(config_dir_text)
    model = XorMapSetup(**model_dict)
    stream = StreamSetup(**stream_dict)
    data, metadata = generate_packed(model, stream, seed, bit_count)
    stream_dir = config_dir / "streams"
    stream_dir.mkdir(parents=True, exist_ok=True)
    output = stream_dir / f"{sequence_index:06d}.bin"
    temporary = output.with_suffix(".bin.tmp")
    temporary.write_bytes(data)
    temporary.replace(output)
    return {
        "index": sequence_index,
        "seed_label": seed_label,
        "seed_hex": metadata["seed_hex"],
        "sha256": metadata["sha256"],
        "path": str(output),
        "bytes": len(data),
        "clock_cycles_after_load": metadata["clock_cycles_after_load"],
    }


def run_campaign(
    spec_path: Path,
    output_root: Path,
    workers: int = 0,
    keep_individual: bool = True,
    force: bool = False,
) -> dict:
    spec_path = spec_path.resolve()
    output_root = output_root.resolve()
    spec = json.loads(spec_path.read_text())
    bit_count = int(spec["sequence_bits"])
    if bit_count <= 0:
        raise ValueError("sequence_bits must be positive")
    if bit_count % 32:
        raise ValueError(
            "campaign sequence_bits must be a multiple of 32 for NIST STS binary input"
        )
    name = spec.get("name", spec_path.stem)
    campaign_root = output_root / name
    if campaign_root.exists():
        if not force:
            raise FileExistsError(
                f"campaign output exists: {campaign_root}; pass --force to replace"
            )
        shutil.rmtree(campaign_root)
    campaign_root.mkdir(parents=True, exist_ok=True)
    worker_count = workers or (os.cpu_count() or 1)
    if worker_count <= 0:
        raise ValueError("workers must be positive, or zero to use all logical CPUs")
    configurations = expand_spec(spec)
    jobs = []
    configuration_records = []
    for identifier, model, stream in configurations:
        config_dir = campaign_root / identifier
        config_dir.mkdir(parents=True, exist_ok=True)
        seeds = campaign_seeds(spec, model.width)
        record = {
            "id": identifier,
            "directory": str(config_dir),
            "model": model.metadata(),
            "stream": asdict(stream),
            "sequence_bits": bit_count,
            "sequence_count": len(seeds),
        }
        configuration_records.append(record)
        for index, (label, seed) in enumerate(seeds):
            jobs.append((
                str(config_dir), index, label, seed, asdict(model), asdict(stream),
                bit_count,
            ))

    started = time.time()
    results_by_directory: dict[str, list[dict]] = {
        record["directory"]: [] for record in configuration_records
    }
    with concurrent.futures.ProcessPoolExecutor(max_workers=worker_count) as executor:
        future_to_directory = {
            executor.submit(_generate_job, job): job[0] for job in jobs
        }
        completed = 0
        for future in concurrent.futures.as_completed(future_to_directory):
            directory = future_to_directory[future]
            results_by_directory[directory].append(future.result())
            completed += 1
            if completed % max(1, worker_count) == 0 or completed == len(jobs):
                print(f"generated {completed}/{len(jobs)} streams", flush=True)

    for record in configuration_records:
        config_dir = Path(record["directory"])
        sequences = sorted(results_by_directory[record["directory"]], key=lambda x: x["index"])
        bundle = config_dir / "streams.bin"
        bundle_temporary = bundle.with_suffix(".bin.tmp")
        bundle_hash = hashlib.sha256()
        bundle_offset = 0
        with bundle_temporary.open("wb") as output:
            for sequence in sequences:
                data = Path(sequence["path"]).read_bytes()
                sequence["bundle_offset_bytes"] = bundle_offset
                output.write(data)
                bundle_hash.update(data)
                bundle_offset += len(data)
        bundle_temporary.replace(bundle)
        record["bundle"] = str(bundle)
        record["bundle_sha256"] = bundle_hash.hexdigest()
        record["individual_streams_kept"] = keep_individual
        if not keep_individual:
            for sequence in sequences:
                sequence["path"] = None
        record["sequences"] = sequences
        (config_dir / "manifest.json").write_text(
            json.dumps(record, indent=2, sort_keys=True) + "\n"
        )
        if not keep_individual:
            shutil.rmtree(config_dir / "streams")

    manifest = {
        "schema": "xormap-bitstream-campaign-v1",
        "name": name,
        "spec_path": str(spec_path),
        "spec": spec,
        "workers": worker_count,
        "logical_cpus": os.cpu_count(),
        "elapsed_seconds": round(time.time() - started, 6),
        "configuration_count": len(configuration_records),
        "stream_count": len(jobs),
        "configurations": configuration_records,
    }
    manifest_path = campaign_root / "campaign_manifest.json"
    manifest_path.write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n")
    return manifest
