from __future__ import annotations

import csv
import importlib.util
import json
import sys
import tempfile
import unittest
from argparse import Namespace
from pathlib import Path


REPOSITORY = Path(__file__).resolve().parents[2]
MODULE_PATH = REPOSITORY / "software" / "full_evaluation.py"
SPEC = importlib.util.spec_from_file_location("full_evaluation", MODULE_PATH)
assert SPEC and SPEC.loader
full = importlib.util.module_from_spec(SPEC)
sys.modules[SPEC.name] = full
SPEC.loader.exec_module(full)


def configuration() -> full.EvaluationConfig:
    return full.EvaluationConfig(
        name="unit-evaluation",
        modes=full.MODES,
        cohorts=5,
        nist_sequences_per_cohort=100,
        nist_sequence_bits=1_000_000,
        testu01_bits=1 << 25,
        seed_master="unit-master",
        workers=24,
        hardware_jobs=3,
        vivado_threads=8,
        fpga_part="xc7z007sclg225-1",
        period_ns=10.0,
        nist_block_frequency_length=20_000,
    )


class CompleteEvaluationTests(unittest.TestCase):
    def test_new_named_campaigns_get_distinct_automatic_seed_masters(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            repository = Path(directory)
            first_paths = full.EvaluationPaths(repository, "campaign-a")
            second_paths = full.EvaluationPaths(repository, "campaign-b")
            first = full._resolve_seed_master(
                Namespace(command="run", seed_master=None, name="campaign-a"),
                first_paths,
            )
            second = full._resolve_seed_master(
                Namespace(command="run", seed_master=None, name="campaign-b"),
                second_paths,
            )
        self.assertNotEqual(first, second)
        self.assertIn(":campaign-a:", first)
        self.assertIn(":campaign-b:", second)

    def test_resume_reuses_stored_automatic_seed_master(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            paths = full.EvaluationPaths(Path(directory), "campaign-a")
            paths.inputs.mkdir(parents=True)
            (paths.inputs / "evaluation_config.json").write_text(json.dumps({
                "seed_master": "stored-master",
            }))
            resolved = full._resolve_seed_master(
                Namespace(command="run", seed_master=None, name="campaign-a"),
                paths,
            )
        self.assertEqual(resolved, "stored-master")

    def test_explicit_seed_master_overrides_automatic_selection(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            paths = full.EvaluationPaths(Path(directory), "campaign-a")
            resolved = full._resolve_seed_master(
                Namespace(
                    command="run",
                    seed_master="deliberately-reproducible",
                    name="campaign-a",
                ),
                paths,
            )
        self.assertEqual(resolved, "deliberately-reproducible")

    def test_plan_has_complete_matrix_and_five_valid_nist_cohorts(self) -> None:
        config = configuration()
        config.validate()
        plan = full.campaign_plan(config)
        self.assertEqual(plan["configuration_count"], 77)
        self.assertEqual(plan["hardware_flows"], 77)
        self.assertEqual(plan["nist_processes"], 385)
        self.assertEqual(plan["nist_independent_sequences"], 38_500)
        self.assertEqual(plan["testu01_jobs"], 770)

        cohort = full._nist_spec(config, 3)
        self.assertEqual(cohort["seeds"]["random_start_index"], 300)
        self.assertEqual(cohort["seeds"]["random_count"], 100)
        self.assertEqual(len(full.expand_spec(cohort)), 77)

    def test_chi3_only_plan_and_campaign_inputs(self) -> None:
        base = configuration()
        config = full.EvaluationConfig(**{**full.asdict(base), "modes": ("chi3",)})
        config.validate()
        plan = full.campaign_plan(config)
        self.assertEqual(plan["modes"], ["chi3"])
        self.assertEqual(plan["configuration_count"], 7)
        self.assertEqual(plan["nist_processes"], 35)
        self.assertEqual(plan["nist_independent_sequences"], 3_500)
        self.assertEqual(plan["testu01_jobs"], 70)

        cohort = full._nist_spec(config, 0)
        self.assertEqual(cohort["modes"], ["chi3"])
        self.assertEqual(len(full.expand_spec(cohort)), 7)

        generator, campaign = full._testu01_specs(config)
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "testu01_generator.json").write_text(json.dumps(generator))
            (root / "testu01_campaign.json").write_text(json.dumps(campaign))
            testu01_plan = full.plan_testu01_campaign(root / "testu01_campaign.json")
        self.assertEqual(testu01_plan["configuration_count"], 7)
        self.assertEqual(testu01_plan["job_count"], 70)

    def test_dynamic_testu01_campaign_expands_to_rabbit_and_alphabit(self) -> None:
        config = configuration()
        generator, campaign = full._testu01_specs(config)
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "testu01_generator.json").write_text(json.dumps(generator))
            (root / "testu01_campaign.json").write_text(json.dumps(campaign))
            plan = full.plan_testu01_campaign(root / "testu01_campaign.json")
        self.assertEqual(plan["configuration_count"], 77)
        self.assertEqual(plan["seed_count_per_configuration"], 5)
        self.assertEqual(plan["job_count"], 770)

    def test_hardware_report_parser_computes_requested_columns(self) -> None:
        config = configuration()
        with tempfile.TemporaryDirectory() as directory:
            paths = full.EvaluationPaths(Path(directory), config.name)
            identifier = "baseline__k64__all__msb__burn0"
            hdl = paths.hardware / "hdl"
            hdl.mkdir(parents=True)
            (hdl / "hardware_matrix_manifest.json").write_text(json.dumps({
                "configurations": [{
                    "id": identifier,
                    "mode": "baseline",
                    "K": 64,
                    "counter_width": 0,
                    "top": "Ben_xormap_64_baseline",
                    "hdl": "unused.vhd",
                }],
            }))
            output = paths.hardware / "raw" / identifier
            output.mkdir(parents=True)
            (output / "job_config.json").write_text("{}")
            (output / "timing_clean.saif").write_text("saif")
            (output / "utilization_route.rpt").write_text(
                "| Slice LUTs | 128 | 0 |\n"
                "| Slice Registers | 64 | 0 |\n"
                "| DSPs | 0 | 0 |\n"
            )
            (output / "timing_paths.rpt").write_text(
                "Data Path Delay: 5.000ns\n"
            )
            (output / "power_timing_saif.rpt").write_text(
                "| Dynamic (W) | 0.020 |\n"
                "| Total On-Chip Power (W) | 0.110 |\n"
                "| Design Nets Matched | 100% (10/10) |\n"
                "| Confidence Level | High |\n"
            )
            rows = full.collect_hardware(config, paths)
        self.assertEqual(rows[0]["LUTs"], 128)
        self.assertEqual(rows[0]["FFs"], 64)
        self.assertEqual(rows[0]["MFreq_MHz"], "200.000")
        self.assertEqual(rows[0]["Throughput_Gbps"], "12.800")
        self.assertEqual(rows[0]["Power_mW"], "20.000")
        self.assertEqual(rows[0]["Energy_pJ_per_bit"], "3.125")

    def test_statistical_join_flags_best_cohort_and_preserves_seed(self) -> None:
        base = configuration()
        config = full.EvaluationConfig(**{**full.asdict(base), "cohorts": 2})
        with tempfile.TemporaryDirectory() as directory:
            paths = full.EvaluationPaths(Path(directory), config.name)
            identifier = "baseline__k64__all__msb__burn0"
            jobs = []
            for cohort, passed in ((0, 180), (1, 181)):
                jobs.append({
                    "configuration": identifier,
                    "cohort": cohort,
                    "passed_rows": passed,
                    "failed_rows": 188 - passed,
                    "unevaluated_rows": 0,
                })
                campaign = (
                    paths.bitstreams
                    / f"{config.name}-nist-cohort-{cohort:03d}"
                )
                campaign.mkdir(parents=True)
                (campaign / "campaign_manifest.json").write_text(json.dumps({
                    "configurations": [{
                        "id": identifier,
                        "bundle_sha256": f"hash{cohort}",
                        "sequences": [
                            {"index": index, "seed_hex": f"{index + cohort:016X}"}
                            for index in range(100)
                        ],
                    }],
                }))
            paths.nist.mkdir(parents=True)
            (paths.nist / "nist_run_manifest.json").write_text(json.dumps({"jobs": jobs}))
            test_root = paths.testu01 / f"{config.name}-rabbit-alphabit"
            test_root.mkdir(parents=True)
            fields = [
                "configuration_id", "seed_id", "battery", "seed_hex",
                "ordinary_p_values", "statistic_count",
            ]
            with (test_root / "summary.csv").open("w", newline="") as handle:
                writer = csv.DictWriter(handle, fieldnames=fields)
                writer.writeheader()
                for cohort in range(2):
                    for battery, ordinary, count in (
                        ("rabbit", 38 + cohort, 39),
                        ("alphabit", 17, 17),
                    ):
                        writer.writerow({
                            "configuration_id": identifier,
                            "seed_id": f"seed-{cohort:06d}",
                            "battery": battery,
                            "seed_hex": f"SEED{cohort}",
                            "ordinary_p_values": ordinary,
                            "statistic_count": count,
                        })
            cohorts, best = full.collect_statistical(config, paths)
        self.assertEqual(len(cohorts), 2)
        self.assertEqual(best[0]["nist_best_cohort"], 1)
        self.assertEqual(best[0]["rabbit_best_seed"], 1)
        self.assertEqual(best[0]["alphabit_best_seed"], 0)
        self.assertEqual(best[0]["rabbit_seed_hex"], "SEED1")


if __name__ == "__main__":
    unittest.main()
