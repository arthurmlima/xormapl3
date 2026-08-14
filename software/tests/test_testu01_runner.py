from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path


REPOSITORY = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPOSITORY / "software" / "xormap_streams"))
sys.path.insert(0, str(REPOSITORY / "software" / "testu01"))

from xormap_streams.model import XorMapModel, XorMapSetup
from xormap_streams.stream import StreamSetup
from xormap_testu01.runner import (
    EXACT_DOUBLE_INTEGER_MAX, ArchiveMismatchError, BatterySpec, _campaign_lock,
    _run_job, _sha256_file, classify_p_value, load_campaign,
    native_config_text, parse_native_output, plan_campaign, run_campaign,
)


class TestU01RunnerTests(unittest.TestCase):
    @staticmethod
    def _fake_campaign(root: Path) -> tuple[Path, Path]:
        generator = root / "generator.json"
        generator.write_text(json.dumps({
            "name": "fake-generator",
            "widths": [4],
            "modes": ["baseline"],
            "serializations": [{"word_order": "msb", "selection": "all"}],
            "burn_in_cycles": [0],
        }))
        campaign = root / "campaign.json"
        campaign.write_text(json.dumps({
            "schema": "xormap-testu01-campaign-v1",
            "name": "fake-campaign",
            "generator_spec": str(generator),
            "batteries": ["smallcrush"],
            "seed_master": "fake-master",
            "seed_indices": [0],
        }))
        driver = root / "fake-driver"
        driver.write_text("""\
#!/usr/bin/env python3
import pathlib
import sys
args = sys.argv[1:]
if "--version" in args:
    print("XORMAP_TESTU01_VERSION adapter_format=xormap-testu01-native-v1 config_format=xormap-testu01-v1 testu01_version=1.2.3 testu01_source_commit=57e98bf33880daedc930739c81e39b89a8d24dba compiler_hex=66616b65")
    raise SystemExit(0)
if "--about" in args:
    raise SystemExit(2)
config = pathlib.Path(args[args.index("--config") + 1]).read_text()
fields = dict(line.split("=", 1) for line in config.splitlines() if not line.startswith("row="))
battery = args[args.index("--battery") + 1]
print("XORMAP_TESTU01_BEGIN battery={battery} mode={mode} width={width} counter_width={counter_width} serialization={serialization} seed={seed} burn_in_cycles={burn_in_cycles} nbits=0 r=0 s=32 adapter_format=xormap-testu01-native-v1 config_format=xormap-testu01-v1 testu01_version=1.2.3 testu01_source_commit=57e98bf33880daedc930739c81e39b89a8d24dba compiler_hex=66616b65".format(battery=battery, **fields))
print("raw streamed output")
print("XORMAP_TESTU01_RESULT index=0 block=0 local_index=0 pvalue=0.5 name_hex=46616b65")
print("XORMAP_TESTU01_END battery={0} tests=1 callbacks=2 bits=64 clocks=16".format(battery))
""")
        driver.chmod(0o755)
        return campaign, driver

    def test_strict_campaign_types_and_bit_limits(self) -> None:
        BatterySpec("rabbit", 500)
        BatterySpec("alphabit", EXACT_DOUBLE_INTEGER_MAX, 0, 32)
        with self.assertRaisesRegex(ValueError, "at least 500"):
            BatterySpec("rabbit", 499)
        with self.assertRaisesRegex(ValueError, "exact double-integer"):
            BatterySpec("alphabit", EXACT_DOUBLE_INTEGER_MAX + 1)
        with self.assertRaisesRegex(ValueError, "must be an integer"):
            BatterySpec("alphabit", True)

        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            campaign, _ = self._fake_campaign(root)
            spec = json.loads(campaign.read_text())
            spec["unexpected"] = 1
            campaign.write_text(json.dumps(spec))
            with self.assertRaisesRegex(ValueError, "unknown campaign fields"):
                load_campaign(campaign)

    def test_campaign_lock_refuses_concurrent_owner(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            with _campaign_lock(root, False):
                with self.assertRaisesRegex(
                    ArchiveMismatchError, "refusing concurrent access"
                ):
                    with _campaign_lock(root, True):
                        self.fail("a concurrent lock was incorrectly acquired")

    def test_run_resume_hash_verification_and_force_archive(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            campaign, driver = self._fake_campaign(root)
            output_root = root / "results"
            first = run_campaign(campaign, output_root, workers=1, driver=driver)
            self.assertEqual(first["completed_jobs"], 1)
            self.assertEqual(first["resumed_jobs"], 0)
            job_root = output_root / "fake-campaign" / first["jobs"][0]["id"]
            self.assertFalse(any(job_root.glob("*.tmp-*")))
            summary = json.loads((job_root / "summary.json").read_text())
            self.assertEqual(summary["statistic_count"], 1)
            self.assertEqual(summary["test_count"], 1)
            self.assertEqual(len(summary["stdout_sha256"]), 64)

            resumed = run_campaign(campaign, output_root, workers=1, driver=driver)
            self.assertEqual(resumed["resumed_jobs"], 1)
            self.assertEqual(resumed["reparsed_jobs"], 1)

            original_driver = driver.read_text()
            driver.write_text(original_driver + "\n# distinct driver build\n")
            with self.assertRaisesRegex(ArchiveMismatchError, "driver_sha256"):
                run_campaign(campaign, output_root, workers=1, driver=driver)
            driver.write_text(original_driver)
            driver.chmod(0o755)

            original_campaign = campaign.read_text()
            campaign.write_text(original_campaign + "\n")
            with self.assertRaisesRegex(
                ArchiveMismatchError, "plan_fingerprint|campaign_spec_sha256"
            ):
                run_campaign(campaign, output_root, workers=1, driver=driver)
            campaign.write_text(original_campaign)

            with (job_root / "stdout.log").open("a") as handle:
                handle.write("tampered\n")
            with self.assertRaisesRegex(ArchiveMismatchError, "stdout_sha256"):
                run_campaign(campaign, output_root, workers=1, driver=driver)

            replaced = run_campaign(
                campaign, output_root, workers=1, driver=driver, force=True
            )
            archive = Path(replaced["force_archive"])
            self.assertTrue(archive.is_dir())
            archived_logs = list(archive.glob("*/seed-*/*/stdout.log"))
            self.assertEqual(len(archived_logs), 1)
            self.assertIn("tampered", archived_logs[0].read_text())

    def test_job_output_is_complete_and_resumable(self) -> None:
        plan = plan_campaign(
            REPOSITORY / "software" / "testu01" / "campaigns" / "smoke.json"
        )
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            driver = root / "fake-driver"
            driver.write_text("""\
#!/usr/bin/env python3
import pathlib
import sys
args = sys.argv[1:]
config = pathlib.Path(args[args.index("--config") + 1]).read_text()
fields = dict(line.split("=", 1) for line in config.splitlines() if not line.startswith("row="))
print("XORMAP_TESTU01_BEGIN battery=smallcrush mode={mode} width={width} counter_width={counter_width} serialization={serialization} seed={seed} burn_in_cycles={burn_in_cycles} nbits=0 r=0 s=32 adapter_format=xormap-testu01-native-v1 config_format=xormap-testu01-v1 testu01_version=1.2.3 testu01_source_commit=57e98bf33880daedc930739c81e39b89a8d24dba compiler_hex=66616b65".format(**fields))
print("raw output remains available")
print("XORMAP_TESTU01_RESULT index=0 block=0 local_index=0 pvalue=0.5 name_hex=46616b65")
print("XORMAP_TESTU01_END battery=smallcrush tests=1 callbacks=2 bits=64 clocks=1")
""")
            driver.chmod(0o755)
            output = root / "result"
            job = {
                **plan["jobs"][0],
                "output": str(output),
                "driver": str(driver),
                "driver_sha256": _sha256_file(driver),
                "force": False,
            }
            first = _run_job(job)
            second = _run_job(job)
            self.assertEqual(first["status"], "complete")
            self.assertFalse(first["resumed"])
            self.assertTrue(second["resumed"])
            self.assertTrue((output / "summary.json").is_file())
            self.assertTrue((output / "generator.conf").is_file())
            self.assertIn("raw output", (output / "stdout.log").read_text())
            self.assertTrue((output / "stderr.log").is_file())

    def test_pvalue_classification_boundaries_and_nonfinite_values(self) -> None:
        self.assertEqual(classify_p_value(0.5), "ordinary")
        self.assertEqual(classify_p_value(0.001), "ordinary")
        self.assertEqual(classify_p_value(0.999), "ordinary")
        self.assertEqual(classify_p_value(0.000999), "suspect")
        self.assertEqual(classify_p_value(0.999001), "suspect")
        self.assertEqual(classify_p_value(1.0e-10), "extreme")
        self.assertEqual(classify_p_value(1.0 - 1.0e-10), "extreme")
        self.assertEqual(classify_p_value(float("nan")), "invalid")
        self.assertEqual(classify_p_value(float("inf")), "invalid")

    def test_plan_expands_generator_spec_seed_and_batteries(self) -> None:
        plan = plan_campaign(
            REPOSITORY / "software" / "testu01" / "campaigns" / "smoke.json"
        )
        self.assertEqual(plan["configuration_count"], 9)
        self.assertEqual(plan["job_count"], 36)
        self.assertEqual(plan["jobs_by_battery"]["smallcrush"], 9)
        self.assertEqual(
            plan["jobs"][0]["relative_output"],
            "baseline__k64__all__msb__burn0/seed-000000/smallcrush",
        )

    def test_native_configuration_rows_come_from_python_model(self) -> None:
        setup = XorMapSetup("filter", 64)
        config = native_config_text(setup, StreamSetup(), 1).splitlines()
        rows = [int(line.split("=", 1)[1], 16) for line in config if line.startswith("row=")]
        self.assertEqual(rows, list(XorMapModel(setup, 0).primitive_matrix))
        self.assertEqual(len(rows), 64)
        self.assertIn("serialization=all-msb", config)
        self.assertIn("seed=0x0000000000000001", config)

    def test_marker_parser_preserves_block_metadata_and_pvalue_text(self) -> None:
        output = """\
ordinary TestU01 text
XORMAP_TESTU01_BEGIN battery=blockalphabit mode=baseline width=64
XORMAP_TESTU01_RESULT index=0 local_index=1 block=4 pvalue=1.25e-05 name_hex=5465737420702d76616c7565
XORMAP_TESTU01_END tests=1 callbacks=12 bits=384 clocks=6 checksum32=ABCDEF00 elapsed_seconds=0.25
"""
        parsed = parse_native_output(output)
        self.assertEqual(parsed["begin"]["battery"], "blockalphabit")
        self.assertEqual(parsed["end"]["tests"], 1)
        self.assertEqual(parsed["results"][0]["index"], 0)
        self.assertEqual(parsed["results"][0]["local_index"], 1)
        self.assertEqual(parsed["results"][0]["block"], 4)
        self.assertEqual(parsed["results"][0]["p_value_text"], "1.25e-05")
        self.assertEqual(parsed["results"][0]["name"], "Test p-value")
        self.assertEqual(parsed["results"][0]["classification"], "suspect")

        nonfinite = parse_native_output("""\
XORMAP_TESTU01_BEGIN battery=rabbit
XORMAP_TESTU01_RESULT index=0 block=0 local_index=0 pvalue=nan name_hex=4E614E
XORMAP_TESTU01_END tests=1
""")
        self.assertIsNone(nonfinite["results"][0]["p_value"])
        self.assertEqual(nonfinite["results"][0]["p_value_text"], "nan")
        self.assertEqual(nonfinite["results"][0]["classification"], "invalid")

    def test_marker_parser_rejects_incomplete_and_inconsistent_output(self) -> None:
        with self.assertRaisesRegex(ValueError, "END marker"):
            parse_native_output("XORMAP_TESTU01_BEGIN battery=rabbit\n")
        with self.assertRaisesRegex(ValueError, "declares 2 tests"):
            parse_native_output("""\
XORMAP_TESTU01_BEGIN battery=rabbit
XORMAP_TESTU01_RESULT index=0 pvalue=0.5 name_hex=41
XORMAP_TESTU01_END tests=2
""")
        with self.assertRaisesRegex(ValueError, "duplicate RESULT"):
            parse_native_output("""\
XORMAP_TESTU01_BEGIN battery=rabbit
XORMAP_TESTU01_RESULT index=0 pvalue=0.5 name_hex=41
XORMAP_TESTU01_RESULT index=0 pvalue=0.6 name_hex=42
XORMAP_TESTU01_END tests=2
""")
        with self.assertRaisesRegex(ValueError, "contiguous from zero"):
            parse_native_output("""\
XORMAP_TESTU01_BEGIN battery=rabbit
XORMAP_TESTU01_RESULT index=1 pvalue=0.5 name_hex=41
XORMAP_TESTU01_END tests=1
""")


if __name__ == "__main__":
    unittest.main()
