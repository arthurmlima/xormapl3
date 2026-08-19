from __future__ import annotations

import importlib.util
import csv
import sys
import tempfile
import unittest
from pathlib import Path


REPOSITORY = Path(__file__).resolve().parents[2]
MODULE_PATH = REPOSITORY / "software" / "compile_nist_cohort_tables.py"
SPEC = importlib.util.spec_from_file_location("compile_nist_cohort_tables", MODULE_PATH)
assert SPEC and SPEC.loader
tables = importlib.util.module_from_spec(SPEC)
sys.modules[SPEC.name] = tables
SPEC.loader.exec_module(tables)


def report_row(
    test: str,
    passed: int,
    eligible: int,
    *,
    uniformity_star: bool = False,
    proportion_star: bool = False,
) -> str:
    return (
        " 10  10  10  10  10  10  10  10  10  10  "
        f"0.534146 {'*' if uniformity_star else ' '}   "
        f"{passed}/{eligible} {'*' if proportion_star else ' '}   {test}\n"
    )


def complete_report() -> str:
    rows = []
    for category in tables.CATEGORIES:
        eligible = 54 if category.nist_name.startswith("RandomExcursions") else 100
        passed = 53 if eligible == 54 else (95 if category.nist_name == "FFT" else 99)
        rows.append(report_row(category.nist_name, passed, eligible))
    rows.append(report_row("CumulativeSums", 97, 100))
    rows.append(report_row(
        "NonOverlappingTemplate", 95, 100, proportion_star=True
    ))
    rows.append(report_row("RandomExcursions", 52, 54))
    rows.append(report_row("Serial", 98, 100))
    return "".join(rows)


class NistCohortTableTests(unittest.TestCase):
    def test_aggregate_uses_minimum_rounded_pass_percentage(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            report = Path(directory) / "finalAnalysisReport.txt"
            report.write_text(complete_report())
            values = tables.aggregate_report(report)
        self.assertEqual(values["ApproximateEntropy"].pass_percent, 99)
        self.assertFalse(values["ApproximateEntropy"].failed)
        self.assertEqual(values["CumulativeSums"].pass_percent, 97)
        self.assertEqual(values["NonOverlappingTemplate"].pass_percent, 95)
        self.assertTrue(values["NonOverlappingTemplate"].failed)
        self.assertEqual(values["RandomExcursions"].pass_percent, 96)
        self.assertFalse(values["RandomExcursions"].failed)
        self.assertEqual(values["RandomExcursionsVariant"].pass_percent, 98)

    def test_compile_writes_three_formats_per_cohort(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory) / "nist"
            for cohort in ("cohort-000", "cohort-001"):
                for width in (64, 96):
                    result = root / cohort / f"chi3__k{width}__all__msb__burn0"
                    result.mkdir(parents=True)
                    (result / "finalAnalysisReport.txt").write_text(complete_report())
            testu01_summary = Path(directory) / "testu01_summary.csv"
            with testu01_summary.open("w", newline="") as handle:
                fields = [
                    "id", "configuration_id", "seed_id", "battery", "status",
                    "ordinary_p_values", "statistic_count",
                ]
                writer = csv.DictWriter(handle, fieldnames=fields)
                writer.writeheader()
                for cohort in range(2):
                    for width in (64, 96):
                        for battery, ordinary, total in (
                            ("alphabit", 16 if width == 96 else 17, 17),
                            ("rabbit", 37 if width == 96 else 39, 39),
                        ):
                            writer.writerow({
                                "id": f"job-{cohort}-{width}-{battery}",
                                "configuration_id": f"chi3__k{width}__all__msb__burn0",
                                "seed_id": f"seed-{cohort:06d}",
                                "battery": battery,
                                "status": "complete",
                                "ordinary_p_values": ordinary,
                                "statistic_count": total,
                            })
            output = Path(directory) / "tables"
            manifest = tables.compile_tables(
                root, output, testu01_summary=testu01_summary
            )
            self.assertEqual(manifest["mode"], "chi3")
            self.assertEqual(manifest["widths"], [64, 96])
            self.assertEqual(manifest["completed_cohorts"], ["cohort-000", "cohort-001"])
            for suffix in ("md", "tex", "csv"):
                self.assertTrue((output / f"cohort-000.{suffix}").is_file())
            self.assertIn("| Approx. Ent. | 99 | 99 |", (output / "cohort-000.md").read_text())
            self.assertIn(
                '| FFT | 95 | 95 |',
                (output / "cohort-000.md").read_text(),
            )
            self.assertIn(
                '| NonOvla. Temp.† | <span style="color: red">95*</span> |',
                (output / "cohort-000.md").read_text(),
            )
            self.assertIn("| Alphabit | 17/17 |", (output / "cohort-000.md").read_text())
            self.assertIn(
                '| Rabbit | 39/39 | 37/39 |',
                (output / "cohort-000.md").read_text(),
            )
            latex = (output / "cohort-000.tex").read_text()
            self.assertIn("\\begin{table}", latex)
            self.assertIn("final analysis report.}\n", latex)
            self.assertNotIn("final analysis report.}}", latex)
            self.assertIn(r"FFT & 95 &", latex)
            self.assertIn(r"NonOvla. Temp.\textsuperscript{\textdagger} & \textcolor{red}{95*}", latex)
            self.assertIn(r"Alphabit & 17/17 & 16/17", latex)
            self.assertIn("FFT,95,95", (output / "cohort-000.csv").read_text())
            self.assertIn(
                "NonOvla. Temp.,95*,95*",
                (output / "cohort-000.csv").read_text(),
            )
            self.assertIn(
                "Rabbit,39/39,37/39",
                (output / "cohort-000_testu01.csv").read_text(),
            )

    def test_incomplete_cohort_is_rejected_by_default(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory) / "nist"
            for cohort, widths in (("cohort-000", (64, 96)), ("cohort-001", (64,))):
                for width in widths:
                    result = root / cohort / f"chi3__k{width}__all__msb__burn0"
                    result.mkdir(parents=True)
                    (result / "finalAnalysisReport.txt").write_text(complete_report())
            with self.assertRaisesRegex(RuntimeError, "cohort-001 missing K=96"):
                tables.compile_tables(root, Path(directory) / "tables")


if __name__ == "__main__":
    unittest.main()
