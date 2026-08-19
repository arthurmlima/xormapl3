#!/usr/bin/env python3
"""Compile one width-comparison NIST table per statistical cohort."""

from __future__ import annotations

import argparse
import csv
import io
import json
import re
import sys
from dataclasses import dataclass
from pathlib import Path


SCRIPT_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(SCRIPT_DIR / "nist_sts"))

from xormap_nist.runner import parse_report  # noqa: E402


CONFIGURATION = re.compile(
    r"^(?P<mode>[a-z0-9_]+)__k(?P<width>\d+)"
    r"(?:__ctr(?P<counter_width>\d+))?__"
)
COHORT = re.compile(r"^cohort-(?P<index>\d+)$")
SEED = re.compile(r"^seed-(?P<index>\d+)$")
TESTU01_BATTERIES = (
    ("Alphabit", "alphabit"),
    ("Rabbit", "rabbit"),
)


@dataclass(frozen=True)
class Category:
    label: str
    nist_name: str
    latex_label: str
    minimum: bool = False


@dataclass(frozen=True)
class NistCell:
    pass_percent: int | None
    failed: bool


# This is the order and naming used by paper/26tcasii/Table_nist.tex.
CATEGORIES = (
    Category("Approx. Ent.", "ApproximateEntropy", "Approx. Ent."),
    Category("Block Freq.", "BlockFrequency", "Block Freq."),
    Category("Cumul. Sums", "CumulativeSums", "Cumul. Sums", True),
    Category("FFT", "FFT", "FFT"),
    Category("Frequency", "Frequency", "Frequency"),
    Category("Linear Compl.", "LinearComplexity", "Linear Compl."),
    Category("Longest Run", "LongestRun", "Longest Run"),
    Category("NonOvla. Temp.", "NonOverlappingTemplate", "NonOvla. Temp.", True),
    Category("Ovla. Temp.", "OverlappingTemplate", "Ovla. Temp."),
    Category("Universal", "Universal", "Universal"),
    Category("Rand Ex.", "RandomExcursions", "Rand Ex.", True),
    Category("Rand Ex. Var.", "RandomExcursionsVariant", "Rand Ex. Var.", True),
    Category("Rank", "Rank", "Rank"),
    Category("Runs", "Runs", "Runs"),
    Category("Serial", "Serial", "Serial", True),
)


def _atomic_text(path: Path, value: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix(path.suffix + ".tmp")
    temporary.write_text(value)
    temporary.replace(path)


def _pass_percent(passed: int, eligible: int) -> int:
    if eligible <= 0 or not 0 <= passed <= eligible:
        raise ValueError(f"invalid passing proportion {passed}/{eligible}")
    # Round half upward without binary floating-point artifacts.
    return (200 * passed + eligible) // (2 * eligible)


def _method(match: re.Match[str]) -> str:
    mode = match.group("mode")
    counter = match.group("counter_width")
    return f"{mode}-{counter}" if counter is not None else mode


def aggregate_report(report: Path) -> dict[str, NistCell]:
    rows = parse_report(report)
    if not rows:
        raise ValueError(f"no NIST result rows found in {report}")
    by_test: dict[str, list[dict]] = {}
    for row in rows:
        by_test.setdefault(row["test"], []).append(row)

    result: dict[str, NistCell] = {}
    for category in CATEGORIES:
        category_rows = by_test.get(category.nist_name)
        if not category_rows:
            raise ValueError(f"{report} has no {category.nist_name} rows")
        percentages = [
            _pass_percent(row["passed_sequences"], row["eligible_sequences"])
            for row in category_rows
            if row["passed_sequences"] is not None
            and row["eligible_sequences"] is not None
            and row["eligible_sequences"] > 0
        ]
        failed = any(
            row["uniformity_pass"] is False or row["proportion_pass"] is False
            for row in category_rows
        )
        result[category.nist_name] = NistCell(
            min(percentages) if percentages else None,
            failed,
        )
    return result


def _display(cell: NistCell) -> str:
    rendered = "--" if cell.pass_percent is None else str(cell.pass_percent)
    return rendered + ("*" if cell.failed else "")


def _markdown_display(cell: NistCell) -> str:
    rendered = _display(cell)
    if cell.failed:
        return f'<span style="color: red">{rendered}</span>'
    return rendered


def _latex_display(cell: NistCell) -> str:
    rendered = _display(cell)
    if cell.failed:
        return rf"\textcolor{{red}}{{{rendered}}}"
    return rendered


def _markdown_table(
    mode: str,
    cohort_name: str,
    widths: tuple[int, ...],
    values: dict[int, dict[str, NistCell]],
) -> str:
    heading = f"## {mode} {cohort_name}\n\n### NIST SP 800-22\n\n"
    header = "| Test / K (bits) | " + " | ".join(map(str, widths)) + " |\n"
    alignment = "|---|" + "".join("---:|" for _ in widths) + "\n"
    rows = []
    for category in CATEGORIES:
        label = category.label + ("†" if category.minimum else "")
        cells = [
            _markdown_display(values[width][category.nist_name])
            for width in widths
        ]
        rows.append("| " + label + " | " + " | ".join(cells) + " |")
    note = (
        "\n\n† The displayed value is the smallest passing percentage among "
        "the component rows in that test category. Values are rounded to the "
        "nearest integer; this matters for the data-dependent Random Excursions "
        "tests. A red `*` means at least one source row in that category was "
        "starred in `finalAnalysisReport.txt`; low pass percentage alone is not "
        "marked as a failure.\n"
    )
    return heading + header + alignment + "\n".join(rows) + note


def _latex_escape(value: str) -> str:
    return value.replace("_", r"\_")


def _latex_table(
    mode: str,
    cohort_name: str,
    widths: tuple[int, ...],
    values: dict[int, dict[str, NistCell]],
) -> str:
    columns = "l" + "c" * len(widths)
    header = "Test/\\(k\\) (bits) & " + " & ".join(map(str, widths)) + r" \\ \hline"
    rows = []
    for category in CATEGORIES:
        label = category.latex_label
        if category.minimum:
            label += r"\textsuperscript{\textdagger}"
        cells = [
            _latex_display(values[width][category.nist_name])
            for width in widths
        ]
        rows.append(f"{label} & " + " & ".join(cells) + r" \\")
    cohort_index = int(COHORT.fullmatch(cohort_name).group("index"))
    caption_mode = _latex_escape(mode)
    label_mode = mode.replace("_", "-")
    return "\n".join([
        r"\begin{table}[t]",
        (
            f"\\caption{{NIST statistical test-suite results for {caption_mode}, "
            f"cohort {cohort_index}. \\textsuperscript{{\\textdagger}} Indicates "
            "the smallest passing percentage among component rows; "
            "\\textsuperscript{*} reproduces a failure star from the NIST "
            "final analysis report.}"
        ),
        f"\\label{{tab:nist-{label_mode}-{cohort_name}}}",
        r"\centering",
        r"\renewcommand{\arraystretch}{1.15}",
        f"\\begin{{tabular}}{{{columns}}}",
        r"\hline",
        header,
        *rows,
        r"\hline",
        r"\end{tabular}",
        r"\end{table}",
        "",
    ])


def _csv_table(
    widths: tuple[int, ...], values: dict[int, dict[str, NistCell]]
) -> str:
    output = io.StringIO()
    writer = csv.writer(output, lineterminator="\n")
    writer.writerow(["test", *[f"K{width}" for width in widths]])
    for category in CATEGORIES:
        writer.writerow([
            category.label,
            *[_display(values[width][category.nist_name]) for width in widths],
        ])
    return output.getvalue()


def _testu01_display(value: tuple[int, int] | None) -> str:
    if value is None:
        return "--"
    ordinary, total = value
    return f"{ordinary}/{total}"


def _testu01_markdown_table(
    widths: tuple[int, ...],
    values: dict[int, dict[str, tuple[int, int]]],
) -> str:
    header = "### TestU01\n\n| Battery / K (bits) | " + " | ".join(map(str, widths)) + " |\n"
    alignment = "|---|" + "".join("---:|" for _ in widths) + "\n"
    rows = []
    for label, battery in TESTU01_BATTERIES:
        cells = [
            _testu01_display(values.get(width, {}).get(battery))
            for width in widths
        ]
        rows.append("| " + label + " | " + " | ".join(cells) + " |")
    note = (
        "\n\nTestU01 cells show ordinary p-values / reported statistics "
        "(`17/17` for a completely ordinary Alphabit result and `39/39` for "
        "Rabbit). This display-band summary is not an official global TestU01 "
        "pass rule.\n"
    )
    return header + alignment + "\n".join(rows) + note


def _testu01_latex_table(
    mode: str,
    cohort_name: str,
    widths: tuple[int, ...],
    values: dict[int, dict[str, tuple[int, int]]],
) -> str:
    columns = "l" + "c" * len(widths)
    header = "Battery/\\(k\\) (bits) & " + " & ".join(map(str, widths)) + r" \\ \hline"
    rows = []
    for label, battery in TESTU01_BATTERIES:
        cells = [
            _testu01_display(values.get(width, {}).get(battery))
            for width in widths
        ]
        rows.append(f"{label} & " + " & ".join(cells) + r" \\")
    cohort_index = int(COHORT.fullmatch(cohort_name).group("index"))
    caption_mode = _latex_escape(mode)
    label_mode = mode.replace("_", "-")
    return "\n".join([
        r"\begin{table}[t]",
        (
            f"\\caption{{TestU01 bit-battery results for {caption_mode}, cohort "
            f"{cohort_index}, reported as ordinary p-values/statistics.}}"
        ),
        f"\\label{{tab:testu01-{label_mode}-{cohort_name}}}",
        r"\centering",
        r"\renewcommand{\arraystretch}{1.15}",
        f"\\begin{{tabular}}{{{columns}}}",
        r"\hline",
        header,
        *rows,
        r"\hline",
        r"\end{tabular}",
        r"\end{table}",
        "",
    ])


def _testu01_csv_table(
    widths: tuple[int, ...],
    values: dict[int, dict[str, tuple[int, int]]],
) -> str:
    output = io.StringIO()
    writer = csv.writer(output, lineterminator="\n")
    writer.writerow(["battery", *[f"K{width}" for width in widths]])
    for label, battery in TESTU01_BATTERIES:
        writer.writerow([
            label,
            *[
                "--" if values.get(width, {}).get(battery) is None
                else "/".join(map(str, values[width][battery]))
                for width in widths
            ],
        ])
    return output.getvalue()


def _load_testu01(
    summary_path: Path,
    method: str,
) -> dict[int, dict[int, dict[str, tuple[int, int]]]]:
    values: dict[int, dict[int, dict[str, tuple[int, int]]]] = {}
    with summary_path.open(newline="", encoding="utf-8") as handle:
        for row in csv.DictReader(handle):
            match = CONFIGURATION.match(row.get("configuration_id", ""))
            seed = SEED.fullmatch(row.get("seed_id", ""))
            if not match or not seed or _method(match) != method:
                continue
            battery = row.get("battery")
            if battery not in {item[1] for item in TESTU01_BATTERIES}:
                continue
            if row.get("status") not in (None, "", "complete"):
                raise ValueError(f"incomplete TestU01 row in {summary_path}: {row.get('id')}")
            cohort_index = int(seed.group("index"))
            width = int(match.group("width"))
            value = (int(row["ordinary_p_values"]), int(row["statistic_count"]))
            batteries = values.setdefault(cohort_index, {}).setdefault(width, {})
            if battery in batteries:
                raise ValueError(
                    f"duplicate {method} K={width} seed={cohort_index} {battery} row"
                )
            batteries[battery] = value
    return values


def _reports_by_cohort(
    nist_root: Path, mode: str | None
) -> tuple[str, dict[Path, dict[int, Path]]]:
    discovered: dict[Path, dict[int, Path]] = {}
    modes: set[str] = set()
    for cohort in sorted(path for path in nist_root.glob("cohort-*") if path.is_dir()):
        if not COHORT.fullmatch(cohort.name):
            continue
        reports: dict[int, Path] = {}
        for report in sorted(cohort.glob("*/finalAnalysisReport.txt")):
            match = CONFIGURATION.match(report.parent.name)
            if not match:
                continue
            report_mode = _method(match)
            modes.add(report_mode)
            if mode is not None and report_mode != mode:
                continue
            width = int(match.group("width"))
            if width in reports:
                raise ValueError(
                    f"multiple {report_mode} reports for K={width} in {cohort}"
                )
            reports[width] = report
        discovered[cohort] = reports

    if mode is None:
        if len(modes) != 1:
            raise ValueError(
                f"cannot infer one mode from {sorted(modes)}; pass --mode explicitly"
            )
        mode = next(iter(modes))
        return _reports_by_cohort(nist_root, mode)
    return mode, discovered


def compile_tables(
    nist_root: Path,
    output_dir: Path,
    mode: str | None = None,
    allow_incomplete: bool = False,
    testu01_summary: Path | None = None,
) -> dict:
    nist_root = nist_root.resolve()
    if not nist_root.is_dir():
        raise FileNotFoundError(f"NIST result directory does not exist: {nist_root}")
    selected_mode, reports_by_cohort = _reports_by_cohort(nist_root, mode)
    widths = tuple(sorted({
        width for reports in reports_by_cohort.values() for width in reports
    }))
    if not widths:
        raise ValueError(f"no finalAnalysisReport.txt files found for {selected_mode}")

    incomplete = {
        cohort.name: sorted(set(widths) - set(reports))
        for cohort, reports in reports_by_cohort.items()
        if set(reports) != set(widths)
    }
    if incomplete and not allow_incomplete:
        details = "; ".join(
            f"{cohort} missing K={','.join(map(str, missing))}"
            for cohort, missing in incomplete.items()
        )
        raise RuntimeError(
            f"campaign is incomplete ({details}); wait for it to finish or pass "
            "--allow-incomplete to compile only complete cohorts"
        )

    if testu01_summary is None:
        candidate = (
            nist_root.parent
            / "testu01"
            / f"{nist_root.parent.name}-rabbit-alphabit"
            / "summary.csv"
        )
        testu01_summary = candidate if candidate.is_file() else None
    testu01_values = (
        _load_testu01(testu01_summary.resolve(), selected_mode)
        if testu01_summary is not None
        else {}
    )
    incomplete_testu01: dict[str, list[str]] = {}
    if testu01_summary is not None:
        for cohort, reports in reports_by_cohort.items():
            if set(reports) != set(widths):
                continue
            cohort_index = int(COHORT.fullmatch(cohort.name).group("index"))
            missing = []
            for width in widths:
                observed = testu01_values.get(cohort_index, {}).get(width, {})
                for _, battery in TESTU01_BATTERIES:
                    if battery not in observed:
                        missing.append(f"K={width}:{battery}")
            if missing:
                incomplete_testu01[cohort.name] = missing
        if incomplete_testu01 and not allow_incomplete:
            details = "; ".join(
                f"{cohort} missing {','.join(missing)}"
                for cohort, missing in incomplete_testu01.items()
            )
            raise RuntimeError(f"TestU01 campaign is incomplete ({details})")

    output_dir = output_dir.resolve()
    markdown_tables: list[str] = []
    latex_tables: list[str] = []
    completed: list[str] = []
    sources: dict[str, list[str]] = {}
    for cohort, reports in reports_by_cohort.items():
        if set(reports) != set(widths):
            continue
        values = {width: aggregate_report(reports[width]) for width in widths}
        markdown = _markdown_table(selected_mode, cohort.name, widths, values)
        latex = _latex_table(selected_mode, cohort.name, widths, values)
        cohort_index = int(COHORT.fullmatch(cohort.name).group("index"))
        testu01 = testu01_values.get(cohort_index, {})
        if testu01_summary is not None:
            markdown += "\n" + _testu01_markdown_table(widths, testu01)
            latex += "\n" + _testu01_latex_table(
                selected_mode, cohort.name, widths, testu01
            )
            _atomic_text(
                output_dir / f"{cohort.name}_testu01.csv",
                _testu01_csv_table(widths, testu01),
            )
        csv_text = _csv_table(widths, values)
        _atomic_text(output_dir / f"{cohort.name}.md", markdown)
        _atomic_text(output_dir / f"{cohort.name}.tex", latex)
        _atomic_text(output_dir / f"{cohort.name}.csv", csv_text)
        markdown_tables.append(markdown)
        latex_tables.append(latex)
        completed.append(cohort.name)
        sources[cohort.name] = [str(reports[width]) for width in widths]

    _atomic_text(
        output_dir / "all_cohorts.md",
        f"# NIST cohort tables: {selected_mode}\n\n" + "\n".join(markdown_tables),
    )
    _atomic_text(output_dir / "all_cohorts.tex", "\n".join(latex_tables))
    manifest = {
        "schema": "xormap-nist-cohort-tables-v1",
        "nist_root": str(nist_root),
        "mode": selected_mode,
        "widths": list(widths),
        "completed_cohorts": completed,
        "incomplete_cohorts": incomplete,
        "incomplete_testu01_cohorts": incomplete_testu01,
        "testu01_summary": str(testu01_summary.resolve()) if testu01_summary else None,
        "value": "minimum rounded passing percentage per NIST test category",
        "failure_marker": "red * iff finalAnalysisReport.txt contains a starred category row",
        "sources": sources,
    }
    _atomic_text(
        output_dir / "manifest.json",
        json.dumps(manifest, indent=2, sort_keys=True) + "\n",
    )
    return manifest


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description=(
            "Compile finalAnalysisReport.txt files into one K-comparison table "
            "per complete NIST cohort"
        )
    )
    parser.add_argument("nist_root", type=Path)
    parser.add_argument(
        "--output-dir",
        type=Path,
        help="output directory (default: NIST_ROOT/cohort_tables)",
    )
    parser.add_argument(
        "--mode",
        help="generator mode/method (for example chi3 or nlctr-64); inferred when unique",
    )
    parser.add_argument(
        "--testu01-summary",
        type=Path,
        help="TestU01 summary.csv (default: auto-detect beside the NIST directory)",
    )
    parser.add_argument(
        "--allow-incomplete",
        action="store_true",
        help="skip incomplete cohorts instead of failing",
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    output_dir = args.output_dir or args.nist_root / "cohort_tables"
    manifest = compile_tables(
        args.nist_root,
        output_dir,
        mode=args.mode,
        allow_incomplete=args.allow_incomplete,
        testu01_summary=args.testu01_summary,
    )
    print(f"Wrote {len(manifest['completed_cohorts'])} cohort tables to {output_dir.resolve()}")
    if manifest["incomplete_cohorts"]:
        print(
            "Skipped incomplete cohorts: "
            + ", ".join(manifest["incomplete_cohorts"]),
            file=sys.stderr,
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
