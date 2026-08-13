"""CLI for building and running the official NIST STS reference."""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from .aggregate import aggregate_campaign
from .runner import NistParameters, TESTS, build_reference, run_campaign_nist, run_nist


def _add_parameters(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("--block-frequency-length", type=int, default=128)
    parser.add_argument("--non-overlapping-template-length", type=int, default=9)
    parser.add_argument("--overlapping-template-length", type=int, default=9)
    parser.add_argument("--approximate-entropy-length", type=int, default=10)
    parser.add_argument("--serial-length", type=int, default=16)
    parser.add_argument("--linear-complexity-length", type=int, default=500)


def _parameters(args: argparse.Namespace) -> NistParameters:
    return NistParameters(
        args.block_frequency_length,
        args.non_overlapping_template_length,
        args.overlapping_template_length,
        args.approximate_entropy_length,
        args.serial_length,
        args.linear_complexity_length,
    )


def _tests(text: str) -> list[str] | None:
    if text == "all":
        return None
    values = [value.strip() for value in text.split(",") if value.strip()]
    unknown = set(values) - set(TESTS)
    if unknown:
        raise argparse.ArgumentTypeError(f"unknown tests: {sorted(unknown)}")
    return values


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(prog="xormap-nist")
    commands = parser.add_subparsers(dest="command", required=True)
    build = commands.add_parser("build")
    build.add_argument("--workers", type=int, default=0)

    run = commands.add_parser("run")
    run.add_argument("--input", type=Path, required=True)
    run.add_argument("--sequence-bits", type=int, required=True)
    run.add_argument("--sequences", type=int, required=True)
    run.add_argument("--output", type=Path, required=True)
    run.add_argument("--tests", default="all")
    run.add_argument("--force", action="store_true")
    _add_parameters(run)

    campaign = commands.add_parser("campaign")
    campaign.add_argument("--manifest", type=Path, required=True)
    campaign.add_argument("--output-root", type=Path, required=True)
    campaign.add_argument("--workers", type=int, default=0)
    campaign.add_argument("--tests", default="all")
    campaign.add_argument("--force", action="store_true")
    _add_parameters(campaign)

    aggregate = commands.add_parser("aggregate")
    aggregate.add_argument("--campaign-root", type=Path, required=True)
    return parser


def main() -> None:
    args = build_parser().parse_args()
    if args.command == "build":
        print(build_reference(args.workers))
        return
    if args.command == "aggregate":
        result = aggregate_campaign(args.campaign_root)
        print(json.dumps(result["overview"], indent=2, sort_keys=True))
        return
    tests = _tests(args.tests)
    if args.command == "run":
        result = run_nist(
            args.input, args.sequence_bits, args.sequences, args.output,
            _parameters(args), tests, args.force,
        )
        print(json.dumps({
            "report_rows": result["report_rows"],
            "passed_rows": result["passed_rows"],
            "failed_rows": result["failed_rows"],
            "unevaluated_rows": result["unevaluated_rows"],
            "elapsed_seconds": result["elapsed_seconds"],
        }, indent=2))
    else:
        result = run_campaign_nist(
            args.manifest, args.output_root, args.workers, _parameters(args),
            tests, args.force,
        )
        print(json.dumps({
            "campaign": result["campaign"],
            "workers": result["workers"],
            "configurations": len(result["configurations"]),
            "elapsed_seconds": result["elapsed_seconds"],
        }, indent=2))


if __name__ == "__main__":
    main()
