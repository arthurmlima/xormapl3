from __future__ import annotations

import json
import os
import re
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path


REPOSITORY = Path(__file__).resolve().parents[2]
TESTU01_ROOT = REPOSITORY / "software" / "testu01"
CAMPAIGN_ROOT = TESTU01_ROOT / "campaigns"
sys.path.insert(0, str(REPOSITORY / "software" / "xormap_streams"))
sys.path.insert(0, str(REPOSITORY / "software" / "testu01"))

from xormap_streams.campaign import expand_spec
from xormap_streams.model import XorMapModel, XorMapSetup
from xormap_streams.stream import StreamSetup, derive_seed, generate_packed
from xormap_testu01.runner import native_config_text, plan_campaign


EXPECTED_JOBS = {
    "smoke.json": 36,
    "hardware_matrix_smallcrush_cohort_01.json": 77,
    "hardware_matrix_smallcrush_cohort_02.json": 77,
    "hardware_matrix_smallcrush_10_seed_screen.json": 770,
    "hardware_matrix_smallcrush_corner_seeds.json": 616,
    "hardware_matrix_crush.json": 154,
    "hardware_matrix_bigcrush.json": 154,
    "hardware_matrix_bit_batteries.json": 462,
    "baseline_rabbit_alphabit_20_seeds.json": 280,
    "baseline_rabbit_alphabit_100_seeds.json": 1400,
    "nlctr_low_width_blockalphabit_followup.json": 48,
    "setup_sweep_alphabit.json": 70,
    "lane_sweep_k64_alphabit.json": 576,
    "bit_windows/alphabit_r0_s1.json": 77,
    "bit_windows/alphabit_r0_s8.json": 77,
    "bit_windows/alphabit_r8_s8.json": 77,
    "bit_windows/alphabit_r16_s8.json": 77,
    "bit_windows/alphabit_r24_s8.json": 77,
    "bit_windows/alphabit_r31_s1.json": 77,
}

VALUE_BATTERIES = {"smallcrush", "crush", "bigcrush"}
BIT_BATTERIES = {"rabbit", "alphabit", "blockalphabit"}


def _load(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8"))


def _battery_name(battery: object) -> str:
    return battery if isinstance(battery, str) else str(battery["name"])


class TestU01CampaignSpecificationTests(unittest.TestCase):
    def test_predeclared_campaign_names_are_unique(self) -> None:
        names = [
            _load(path)["name"]
            for path in CAMPAIGN_ROOT.rglob("*.json")
        ]
        self.assertEqual(len(names), len(set(names)))

    def test_all_predeclared_campaigns_parse_and_expand(self) -> None:
        self.assertEqual(
            {
                path.relative_to(CAMPAIGN_ROOT).as_posix()
                for path in CAMPAIGN_ROOT.rglob("*.json")
            },
            set(EXPECTED_JOBS),
        )
        for filename, expected_jobs in EXPECTED_JOBS.items():
            with self.subTest(campaign=filename):
                path = CAMPAIGN_ROOT / filename
                campaign = _load(path)
                self.assertEqual(campaign["schema"], "xormap-testu01-campaign-v1")
                self.assertRegex(campaign["name"], r"^[a-z0-9][a-z0-9-]*$")

                generator_path = (path.parent / campaign["generator_spec"]).resolve()
                self.assertTrue(generator_path.is_file(), generator_path)
                configurations = expand_spec(_load(generator_path))
                ids = [identifier for identifier, _, _ in configurations]
                self.assertEqual(len(ids), len(set(ids)))

                indices = campaign.get("seed_indices", [])
                explicit = campaign.get("explicit_seeds", [])
                self.assertTrue(indices or explicit)
                self.assertTrue(all(isinstance(index, int) and index >= 0 for index in indices))
                self.assertEqual(len(indices), len(set(indices)))

                batteries = campaign["batteries"]
                self.assertTrue(batteries)
                self.assertEqual(
                    len(configurations) * (len(indices) + len(explicit)) * len(batteries),
                    expected_jobs,
                )

                # Planning validates seed aliases/ranges and the complete runner
                # schema, but does not require a TestU01 installation.
                plan = plan_campaign(path)
                self.assertEqual(plan["configuration_count"], len(configurations))
                self.assertEqual(plan["job_count"], expected_jobs)

                for battery in batteries:
                    name = _battery_name(battery)
                    self.assertIn(name, VALUE_BATTERIES | BIT_BATTERIES)
                    if name in BIT_BATTERIES:
                        self.assertIsInstance(battery, dict)
                        self.assertGreater(battery["bits"], 0)
                        r = battery.get("r", 0)
                        s = battery.get("s", 32)
                        self.assertGreaterEqual(r, 0)
                        self.assertLessEqual(r, 31)
                        self.assertGreaterEqual(s, 1)
                        self.assertLessEqual(s, 32)
                        self.assertLessEqual(r + s, 32)

    def test_hardware_matrix_has_all_77_unique_configurations(self) -> None:
        campaign_path = CAMPAIGN_ROOT / "hardware_matrix_crush.json"
        campaign = _load(campaign_path)
        generator_path = (campaign_path.parent / campaign["generator_spec"]).resolve()
        configurations = expand_spec(_load(generator_path))
        self.assertEqual(len(configurations), 77)
        self.assertEqual(len({item[0] for item in configurations}), 77)

    def test_predeclared_cohorts_are_distinct_and_reproducible(self) -> None:
        first = _load(CAMPAIGN_ROOT / "hardware_matrix_smallcrush_cohort_01.json")
        second = _load(CAMPAIGN_ROOT / "hardware_matrix_smallcrush_cohort_02.json")
        self.assertEqual(first["seed_master"], second["seed_master"])
        self.assertEqual(first["seed_indices"], [0])
        self.assertEqual(second["seed_indices"], [1])
        for width in (64, 96, 128, 160, 192, 224, 256):
            seed_0 = derive_seed(first["seed_master"], width, 0)
            seed_1 = derive_seed(first["seed_master"], width, 1)
            self.assertNotEqual(seed_0, 0)
            self.assertNotEqual(seed_1, 0)
            self.assertNotEqual(seed_0, seed_1)
            self.assertEqual(seed_0, derive_seed(first["seed_master"], width, 0))

    def test_full_bit_campaign_uses_documented_initial_screen_length(self) -> None:
        campaign = _load(CAMPAIGN_ROOT / "hardware_matrix_bit_batteries.json")
        self.assertEqual(
            {_battery_name(item) for item in campaign["batteries"]},
            BIT_BATTERIES,
        )
        self.assertTrue(
            all(item["bits"] == 2**25 for item in campaign["batteries"])
        )

    def test_ten_seed_screen_is_predeclared_and_reproducible(self) -> None:
        campaign = _load(
            CAMPAIGN_ROOT / "hardware_matrix_smallcrush_10_seed_screen.json"
        )
        self.assertEqual(campaign["seed_indices"], list(range(10)))
        self.assertEqual(
            campaign["seed_master"], "xormap-testu01-hardware-matrix-v1"
        )
        for width in (64, 96, 128, 160, 192, 224, 256):
            seeds = [
                derive_seed(campaign["seed_master"], width, index)
                for index in campaign["seed_indices"]
            ]
            self.assertEqual(len(seeds), len(set(seeds)))
            self.assertNotIn(0, seeds)

    def test_corner_seed_screen_includes_zero_and_onehot_cases(self) -> None:
        campaign = _load(
            CAMPAIGN_ROOT / "hardware_matrix_smallcrush_corner_seeds.json"
        )
        self.assertEqual(
            campaign["explicit_seeds"],
            [
                "zero", "one", "all-ones", "alternating-a",
                "alternating-5", "onehot:1", "onehot:31", "onehot:63",
            ],
        )
        plan = plan_campaign(
            CAMPAIGN_ROOT / "hardware_matrix_smallcrush_corner_seeds.json"
        )
        self.assertEqual(plan["seed_count_per_configuration"], 8)
        self.assertEqual(
            {job["seed"]["label"] for job in plan["jobs"]},
            set(campaign["explicit_seeds"]),
        )

    def test_setup_and_lane_sweeps_cover_declared_interfaces(self) -> None:
        setup_campaign_path = CAMPAIGN_ROOT / "setup_sweep_alphabit.json"
        setup_campaign = _load(setup_campaign_path)
        setup_generator = _load(
            (setup_campaign_path.parent / setup_campaign["generator_spec"]).resolve()
        )
        self.assertEqual(
            setup_generator["serializations"],
            [
                {"word_order": "msb", "selection": "all"},
                {"word_order": "lsb", "selection": "all"},
                {"word_order": "msb", "selection": "lane:0"},
                {"word_order": "msb", "selection": "lane:31"},
                {"word_order": "msb", "selection": "lane:63"},
            ],
        )
        self.assertEqual(setup_generator["burn_in_cycles"], [0, 1000])
        self.assertEqual(plan_campaign(setup_campaign_path)["job_count"], 70)

        lane_campaign_path = CAMPAIGN_ROOT / "lane_sweep_k64_alphabit.json"
        lane_campaign = _load(lane_campaign_path)
        lane_generator = _load(
            (lane_campaign_path.parent / lane_campaign["generator_spec"]).resolve()
        )
        lane_configurations = expand_spec(lane_generator)
        self.assertEqual(len(lane_configurations), 9 * 64)
        self.assertEqual(
            {stream.selection for _, _, stream in lane_configurations},
            {f"lane:{index}" for index in range(64)},
        )

    def test_bit_window_campaigns_cover_byte_and_edge_windows(self) -> None:
        expected = {
            "alphabit_r0_s1.json": (0, 1),
            "alphabit_r0_s8.json": (0, 8),
            "alphabit_r8_s8.json": (8, 8),
            "alphabit_r16_s8.json": (16, 8),
            "alphabit_r24_s8.json": (24, 8),
            "alphabit_r31_s1.json": (31, 1),
        }
        observed: dict[str, tuple[int, int]] = {}
        for path in (CAMPAIGN_ROOT / "bit_windows").glob("*.json"):
            battery = _load(path)["batteries"][0]
            self.assertEqual(battery["name"], "alphabit")
            self.assertEqual(battery["bits"], 2**20)
            observed[path.name] = (battery["r"], battery["s"])
        self.assertEqual(observed, expected)


_NATIVE_OVERRIDE = os.environ.get("XORMAP_TESTU01_BINARY")
if _NATIVE_OVERRIDE:
    NATIVE_BINARY: Path | None = Path(_NATIVE_OVERRIDE).expanduser().resolve()
else:
    _built_native = TESTU01_ROOT / "native" / "xormap_testu01"
    NATIVE_BINARY = (
        _built_native.resolve()
        if _built_native.is_file() and os.access(_built_native, os.X_OK)
        else None
    )


@unittest.skipUnless(
    NATIVE_BINARY,
    "build the native adapter or set XORMAP_TESTU01_BINARY for dump equivalence",
)
class TestU01NativeDumpEquivalenceTests(unittest.TestCase):
    def _dump_words(
        self,
        setup: XorMapSetup,
        stream: StreamSetup,
        seed: int,
        word_count: int = 257,
    ) -> list[str]:
        self.assertIsNotNone(NATIVE_BINARY)
        binary = NATIVE_BINARY
        self.assertTrue(binary.is_file(), binary)
        with tempfile.TemporaryDirectory() as directory:
            config_path = Path(directory) / "generator.conf"
            config_path.write_text(
                native_config_text(setup, stream, seed), encoding="ascii"
            )
            completed = subprocess.run(
                [
                    str(binary), "--config", str(config_path),
                    "--battery", "dump", "--dump-words", str(word_count),
                ],
                check=True,
                capture_output=True,
                text=True,
            )
        observed: list[str] = []
        pattern = re.compile(
            r"^XORMAP_TESTU01_DUMP index=([0-9]+) value=([0-9A-Fa-f]{8})$"
        )
        for line in completed.stdout.splitlines():
            match = pattern.fullmatch(line.strip())
            if match:
                self.assertEqual(int(match.group(1)), len(observed))
                observed.append(match.group(2).upper())
        self.assertEqual(len(observed), word_count, completed.stdout)
        return observed

    def _assert_dump_matches(
        self,
        setup: XorMapSetup,
        stream: StreamSetup,
        seed: int,
        word_count: int = 257,
    ) -> None:
        expected_bytes, _ = generate_packed(
            setup, stream, seed, 32 * word_count
        )
        expected = [
            expected_bytes[offset:offset + 4].hex().upper()
            for offset in range(0, len(expected_bytes), 4)
        ]
        self.assertEqual(
            self._dump_words(setup, stream, seed, word_count), expected
        )

    def test_all_77_hardware_configurations_match_python_model(self) -> None:
        spec_path = REPOSITORY / "software" / "xormap_streams" / "campaigns" / "hardware_matrix.json"
        for identifier, setup, stream in expand_spec(_load(spec_path)):
            with self.subTest(configuration=identifier):
                self._assert_dump_matches(
                    setup, stream, derive_seed("testu01-native-equivalence-v1", setup.width, 0)
                )

    def test_setup_serializations_and_burn_in_match_python_model(self) -> None:
        spec_path = REPOSITORY / "software" / "xormap_streams" / "campaigns" / "setup_sweep.json"
        for identifier, setup, stream in expand_spec(_load(spec_path)):
            with self.subTest(configuration=identifier):
                self._assert_dump_matches(setup, stream, 1, word_count=65)

    def test_slice_serializations_match_python_model(self) -> None:
        setup = XorMapSetup("nlmap", 64, 64)
        for order in ("msb", "lsb"):
            stream = StreamSetup(
                word_order=order, selection="slice:45:7", burn_in_cycles=7
            )
            with self.subTest(word_order=order):
                self._assert_dump_matches(
                    setup, stream, 0x123456789ABCDEF0, word_count=65
                )


if __name__ == "__main__":
    unittest.main()
