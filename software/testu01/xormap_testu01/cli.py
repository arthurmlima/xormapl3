"""Command-line interface for the XORmap TestU01 integration."""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from .aggregate import aggregate_campaign
from .runner import default_driver, plan_campaign, run_campaign


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(prog="xormap-testu01")
    commands = parser.add_subparsers(dest="command", required=True)

    plan = commands.add_parser("plan", help="validate and expand a campaign")
    plan.add_argument("campaign", nargs="?", type=Path)
    plan.add_argument("--campaign", dest="campaign_option", type=Path)

    run = commands.add_parser("run", help="run or resume a campaign")
    run.add_argument("campaign", nargs="?", type=Path)
    run.add_argument("--campaign", dest="campaign_option", type=Path)
    run.add_argument("--output-root", type=Path, required=True)
    run.add_argument(
        "--workers", type=int, default=0,
        help="parallel native processes; 0 uses all logical CPUs",
    )
    run.add_argument("--driver", type=Path, default=default_driver())
    run.add_argument(
        "--force", action="store_true",
        help="archive all existing campaign material, then run every job afresh",
    )

    aggregate = commands.add_parser("aggregate", help="rebuild campaign CSV/JSON")
    aggregate.add_argument("campaign_root", nargs="?", type=Path)
    aggregate.add_argument("--campaign-root", dest="campaign_root_option", type=Path)
    return parser


def _one_path(
    parser: argparse.ArgumentParser,
    positional: Path | None,
    option: Path | None,
    label: str,
) -> Path:
    if positional is not None and option is not None:
        parser.error(f"give {label} positionally or by option, not both")
    value = option or positional
    if value is None:
        parser.error(f"{label} is required")
    return value


def main() -> None:
    parser = build_parser()
    args = parser.parse_args()
    if args.command == "plan":
        campaign = _one_path(
            parser, args.campaign, args.campaign_option, "campaign"
        )
        plan = plan_campaign(campaign)
        print(json.dumps(
            {key: value for key, value in plan.items() if key != "jobs"},
            indent=2,
            sort_keys=True,
        ))
        return
    if args.command == "aggregate":
        campaign_root = _one_path(
            parser, args.campaign_root, args.campaign_root_option,
            "campaign root",
        )
        print(json.dumps(
            aggregate_campaign(campaign_root), indent=2, sort_keys=True
        ))
        return
    campaign = _one_path(
        parser, args.campaign, args.campaign_option, "campaign"
    )
    result = run_campaign(
        campaign, args.output_root, args.workers, args.driver, args.force
    )
    print(json.dumps({
        "campaign_root": result["campaign_root"],
        "workers": result["workers"],
        "job_count": result["job_count"],
        "completed_jobs": result["completed_jobs"],
        "failed_jobs": result["failed_jobs"],
        "resumed_jobs": result["resumed_jobs"],
        "elapsed_seconds": result["elapsed_seconds"],
    }, indent=2, sort_keys=True))
    if result["failed_jobs"]:
        raise SystemExit(1)
