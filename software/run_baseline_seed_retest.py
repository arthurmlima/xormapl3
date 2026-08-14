#!/usr/bin/env python3
"""Generate and run eight baseline seed cohorts across all available cores."""

from __future__ import annotations

import argparse
import json
import os
import sys
from pathlib import Path


REPOSITORY = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPOSITORY / "software" / "xormap_streams"))
sys.path.insert(0, str(REPOSITORY / "software" / "nist_sts"))

from xormap_nist.runner import run_campaign_nist  # noqa: E402
from xormap_nist.seed_dependence import analyze_default  # noqa: E402
from xormap_streams.campaign import run_campaign  # noqa: E402


def _parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--workers", type=int, default=os.cpu_count() or 1)
    parser.add_argument("--results-root", type=Path, default=REPOSITORY / "results")
    parser.add_argument("--force", action="store_true")
    return parser


def main() -> None:
    args = _parser().parse_args()
    results = args.results_root.resolve()
    bitstream_root = results / "bitstreams"
    nist_root = results / "nist_sts"
    spec_dir = (
        REPOSITORY / "software" / "xormap_streams" / "campaigns"
        / "baseline_seed_dependence"
    )
    manifests = []
    for spec_path in sorted(spec_dir.glob("cohort_*.json")):
        spec = json.loads(spec_path.read_text())
        manifest_path = bitstream_root / spec["name"] / "campaign_manifest.json"
        if manifest_path.exists() and not args.force:
            manifest = json.loads(manifest_path.read_text())
            print(f"reusing {manifest_path}", flush=True)
        else:
            manifest = run_campaign(
                spec_path, bitstream_root, args.workers,
                keep_individual=False, force=args.force,
            )
        manifests.append(manifest)

    combined_name = "baseline-seed-dependence-retest"
    combined_path = bitstream_root / f"{combined_name}-manifest.json"
    configurations = []
    for cohort_number, manifest in enumerate(manifests, start=1):
        for configuration in manifest["configurations"]:
            merged = dict(configuration)
            merged["source_configuration_id"] = configuration["id"]
            merged["cohort"] = f"retest-{cohort_number:02d}"
            merged["id"] = configuration["id"] + f"__cohort{cohort_number:02d}"
            configurations.append(merged)
    combined = {
        "schema": "xormap-bitstream-campaign-v1",
        "name": combined_name,
        "configuration_count": len(configurations),
        "stream_count": sum(item["sequence_count"] for item in configurations),
        "configurations": configurations,
        "source_campaigns": [manifest["name"] for manifest in manifests],
    }
    combined_path.parent.mkdir(parents=True, exist_ok=True)
    combined_path.write_text(json.dumps(combined, indent=2, sort_keys=True) + "\n")

    nist_campaign_summary = nist_root / combined_name / "nist_campaign_summary.json"
    if nist_campaign_summary.exists() and not args.force:
        print(f"reusing {nist_campaign_summary}", flush=True)
    else:
        run_campaign_nist(
            combined_path, nist_root, args.workers, force=args.force,
        )

    analysis = analyze_default(REPOSITORY, results / "baseline_seed_dependence")
    print(json.dumps(analysis["overview"], indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
