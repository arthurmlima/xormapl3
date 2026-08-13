"""Command-line interface for XORmap stream generation and campaigns."""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from .campaign import plan_campaign, run_campaign
from .model import MODES, XorMapSetup
from .stream import StreamSetup, parse_seed, write_stream


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(prog="xormap-streams")
    subparsers = parser.add_subparsers(dest="command", required=True)

    generate = subparsers.add_parser("generate", help="generate one bitstream")
    generate.add_argument("--mode", choices=MODES, required=True)
    generate.add_argument("--width", type=int, required=True)
    generate.add_argument("--counter-width", type=int, default=64)
    generate.add_argument("--seed", default="one")
    generate.add_argument("--bits", type=int, default=1_000_000)
    generate.add_argument("--burn-in", type=int, default=0)
    generate.add_argument("--word-order", choices=("msb", "lsb"), default="msb")
    generate.add_argument("--selection", default="all")
    generate.add_argument("--include-loaded-word", action="store_true")
    generate.add_argument("--format", choices=("packed", "ascii"), default="packed")
    generate.add_argument("--output", type=Path, required=True)

    campaign = subparsers.add_parser("campaign", help="run a JSON campaign")
    campaign.add_argument("--spec", type=Path, required=True)
    campaign.add_argument("--output-root", type=Path, required=True)
    campaign.add_argument("--workers", type=int, default=0, help="0 uses all logical CPUs")
    campaign.add_argument("--discard-individual", action="store_true")
    campaign.add_argument("--force", action="store_true")

    plan = subparsers.add_parser("plan", help="expand and size a JSON campaign")
    plan.add_argument("--spec", type=Path, required=True)
    plan.add_argument("--discard-individual", action="store_true")
    return parser


def main() -> None:
    args = build_parser().parse_args()
    if args.command == "generate":
        model = XorMapSetup(args.mode, args.width, args.counter_width)
        stream = StreamSetup(
            args.word_order, args.selection, args.burn_in, args.include_loaded_word
        )
        seed = parse_seed(args.seed, args.width)
        metadata = write_stream(args.output, model, stream, seed, args.bits, args.format)
        print(json.dumps(metadata, indent=2, sort_keys=True))
    elif args.command == "campaign":
        manifest = run_campaign(
            args.spec, args.output_root, args.workers, not args.discard_individual,
            args.force,
        )
        print(json.dumps({
            "name": manifest["name"],
            "configuration_count": manifest["configuration_count"],
            "stream_count": manifest["stream_count"],
            "workers": manifest["workers"],
            "elapsed_seconds": manifest["elapsed_seconds"],
        }, indent=2))
    else:
        print(json.dumps(
            plan_campaign(args.spec, not args.discard_individual),
            indent=2,
            sort_keys=True,
        ))


if __name__ == "__main__":
    main()
