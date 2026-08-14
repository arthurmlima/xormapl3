from __future__ import annotations

import json
import sys
import unittest
from pathlib import Path


REPOSITORY = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPOSITORY / "software" / "xormap_streams"))

from xormap_streams.campaign import campaign_seeds, expand_spec, plan_campaign
from xormap_streams.model import MODES, XorMapModel, XorMapSetup
from xormap_streams.stream import (
    StreamSetup, _selected_bits, derive_seed, generate_packed, parse_seed,
)


class ReferenceVectorTests(unittest.TestCase):
    def test_all_k64_hardware_vectors(self) -> None:
        vectors = REPOSITORY / "results" / "vivado" / "proposals" / "vectors"
        cases = 0
        for mode in MODES:
            path = vectors / f"k64_{mode}.vec"
            self.assertTrue(path.is_file(), path)
            for line_number, line in enumerate(path.read_text().splitlines(), 1):
                fields = [int(field, 16) for field in line.split()]
                model = XorMapModel(XorMapSetup(mode, 64), fields[0])
                self.assertEqual(
                    model.clock(), fields[1], f"{mode}:{line_number}:first"
                )
                if mode == "filter":
                    self.assertEqual(
                        model.clock(), fields[2], f"{mode}:{line_number}:second"
                    )
                cases += 1
        self.assertEqual(cases, 9 * 128)


class StreamTests(unittest.TestCase):
    def test_bit_orders_selections_and_loaded_word(self) -> None:
        word = 0b11001010
        self.assertEqual(_selected_bits(word, 8, StreamSetup("msb")), (0xCA, 8))
        self.assertEqual(_selected_bits(word, 8, StreamSetup("lsb")), (0x53, 8))
        self.assertEqual(
            _selected_bits(word, 8, StreamSetup("msb", "slice:5:2")), (0b0010, 4)
        )
        self.assertEqual(
            _selected_bits(word, 8, StreamSetup("lsb", "slice:5:2")), (0b0100, 4)
        )
        self.assertEqual(
            _selected_bits(word, 8, StreamSetup("msb", "lane:1")), (1, 1)
        )

        data, metadata = generate_packed(
            XorMapSetup("baseline", 8), StreamSetup(include_loaded_word=True),
            word, 8,
        )
        self.assertEqual(data, bytes([word]))
        self.assertEqual(metadata["clock_cycles_after_load"], 0)

    def test_filter_has_no_defined_load_cycle_output(self) -> None:
        with self.assertRaises(ValueError):
            generate_packed(
                XorMapSetup("filter", 16),
                StreamSetup(include_loaded_word=True), 1, 32,
            )

    def test_seed_aliases_and_derivation(self) -> None:
        self.assertEqual(parse_seed("onehot:7", 8), 0x80)
        self.assertEqual(parse_seed("alternating-a", 8), 0xAA)
        seeds = [derive_seed("unit-test", 64, index) for index in range(100)]
        self.assertNotIn(0, seeds)
        self.assertEqual(len(set(seeds)), len(seeds))
        self.assertEqual(seeds, [derive_seed("unit-test", 64, i) for i in range(100)])


class CampaignTests(unittest.TestCase):
    def test_hardware_matrix_plan(self) -> None:
        path = (
            REPOSITORY / "software" / "xormap_streams" / "campaigns"
            / "hardware_matrix.json"
        )
        plan = plan_campaign(path, keep_individual=False)
        self.assertEqual(plan["configuration_count"], 77)
        self.assertEqual(plan["stream_count"], 7700)
        self.assertEqual(plan["bundle_bytes"], 962_500_000)
        self.assertEqual(plan["total_bitstream_bytes"], 962_500_000)

    def test_sweep_macros(self) -> None:
        spec = {
            "widths": [4],
            "modes": ["chi3"],
            "serializations": [
                {"word_order": "msb", "selection": "lanes:all"},
                {"word_order": "both", "selection": "all"},
            ],
            "seeds": {"random_start_index": 9, "random_count": 2},
        }
        configurations = expand_spec(spec)
        self.assertEqual(len(configurations), 6)
        self.assertEqual(
            [label for label, _ in campaign_seeds(spec, 4)],
            ["derived:9", "derived:10"],
        )


if __name__ == "__main__":
    unittest.main()
