from __future__ import annotations

import sys
import tempfile
import unittest
from pathlib import Path


REPOSITORY = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPOSITORY / "software" / "nist_sts"))

from xormap_nist.runner import (
    NistParameters, _stdin_script, parse_report, validate_run,
)
from xormap_nist.aggregate import _configuration_fields
from xormap_nist.seed_dependence import _test_layout


class ReportParserTests(unittest.TestCase):
    def test_pass_fail_and_unevaluated_rows(self) -> None:
        report_text = """\
 10  10  10  10  10  10  10  10  10  10  0.534146     99/100      Frequency
 10  10  10  10  10  10  10  10  10  10  0.000001 *   90/100 *    Runs
  1   0   1   1   0   1   0   0   0   0     ----        4/4       FFT
"""
        with tempfile.TemporaryDirectory() as directory:
            report = Path(directory) / "report.txt"
            report.write_text(report_text)
            rows = parse_report(report)
        self.assertEqual(len(rows), 3)
        self.assertIs(rows[0]["overall_pass"], True)
        self.assertIs(rows[1]["overall_pass"], False)
        self.assertIs(rows[2]["overall_pass"], None)

    def test_parser_trusts_unrounded_uniformity_star(self) -> None:
        report_text = """\
 10  10  10  10  10  10  10  10  10  10  0.000100 *   99/100      Frequency
"""
        with tempfile.TemporaryDirectory() as directory:
            report = Path(directory) / "report.txt"
            report.write_text(report_text)
            rows = parse_report(report)
        self.assertEqual(rows[0]["uniformity_p_value"], 0.0001)
        self.assertIs(rows[0]["uniformity_pass"], False)
        self.assertIs(rows[0]["overall_pass"], False)

    def test_menu_script_has_all_six_parameters(self) -> None:
        script = _stdin_script(
            Path("/tmp/input.bin"), 100, tuple([
                "BlockFrequency", "NonOverlappingTemplate",
                "OverlappingTemplate", "ApproximateEntropy", "Serial",
                "LinearComplexity",
            ]), NistParameters(),
        )
        for value in ("128", "9", "10", "16", "500"):
            self.assertIn(f"\n{value}\n", script)

    def test_parameter_validation(self) -> None:
        warnings = validate_run(
            1_000_000, 100, ("Frequency", "RandomExcursions"), NistParameters()
        )
        self.assertTrue(any("data-dependent" in warning for warning in warnings))
        with self.assertRaises(ValueError):
            validate_run(
                32_768, 10, ("Serial",), NistParameters(serial_length=16)
            )
        legacy = validate_run(
            1_000_000, 100, ("BlockFrequency",), NistParameters()
        )
        self.assertTrue(any("N=floor(n/M)<100" in warning for warning in legacy))
        compliant = validate_run(
            1_000_000,
            100,
            ("BlockFrequency",),
            NistParameters(block_frequency_length=20_000),
        )
        self.assertFalse(any("BlockFrequency" in warning for warning in compliant))

    def test_configuration_name_parser(self) -> None:
        self.assertEqual(
            _configuration_fields("chi3__k64__all__msb__burn0"),
            ("chi3", 64, None, "chi3"),
        )
        self.assertEqual(
            _configuration_fields("nlctr__k256__ctr32__all__msb__burn0"),
            ("nlctr", 256, 32, "nlctr-32"),
        )

    def test_seed_dependence_layout_has_all_188_component_rows(self) -> None:
        templates = REPOSITORY / "software" / "nist_sts" / "vendor" / "templates" / "template9"
        layout = _test_layout(templates)
        self.assertEqual(sum(len(subtests) for subtests in layout.values()), 188)


if __name__ == "__main__":
    unittest.main()
