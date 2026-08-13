"""Bit serialization, seed derivation, and stream file production."""

from __future__ import annotations

import hashlib
import json
import math
from dataclasses import asdict, dataclass
from pathlib import Path

from .model import XorMapModel, XorMapSetup


BIT_REVERSE = bytes(
    int(f"{value:08b}"[::-1], 2) for value in range(256)
)


@dataclass(frozen=True)
class StreamSetup:
    word_order: str = "msb"
    selection: str = "all"
    burn_in_cycles: int = 0
    include_loaded_word: bool = False

    def __post_init__(self) -> None:
        if self.word_order not in ("msb", "lsb"):
            raise ValueError("word_order must be 'msb' or 'lsb'")
        if self.burn_in_cycles < 0:
            raise ValueError("burn_in_cycles cannot be negative")
        if self.include_loaded_word and self.burn_in_cycles:
            raise ValueError(
                "include_loaded_word and burn_in_cycles are mutually exclusive"
            )
        if not (
            self.selection == "all"
            or self.selection.startswith("lane:")
            or self.selection.startswith("slice:")
        ):
            raise ValueError("selection must be all, lane:N, or slice:HI:LO")


def derive_seed(master: str, width: int, index: int) -> int:
    """Derive scheduling-independent, reproducible nonzero seeds."""

    if index < 0:
        raise ValueError("seed index cannot be negative")
    material = f"xormap-seed-v1\0{master}\0K={width}\0index={index}".encode()
    shake = hashlib.shake_256(material)
    seed = int.from_bytes(shake.digest((width + 7) // 8), "big") & ((1 << width) - 1)
    return seed or 1


def parse_seed(text: str, width: int) -> int:
    aliases = {
        "zero": 0,
        "one": 1,
        "all-ones": (1 << width) - 1,
        "alternating-a": int("10" * ((width + 1) // 2), 2) & ((1 << width) - 1),
        "alternating-5": int("01" * ((width + 1) // 2), 2) & ((1 << width) - 1),
    }
    if text in aliases:
        return aliases[text]
    if text.startswith("onehot:"):
        bit = int(text.split(":", 1)[1])
        if not 0 <= bit < width:
            raise ValueError(f"onehot bit must be in [0,{width - 1}]")
        return 1 << bit
    value = int(text, 0)
    if not 0 <= value < (1 << width):
        raise ValueError(f"seed does not fit in {width} bits")
    return value


def bits_per_cycle(width: int, selection: str) -> int:
    """Return the number of stream bits emitted from one hardware word."""

    if selection == "all":
        return width
    if selection.startswith("lane:"):
        lane = int(selection.split(":", 1)[1])
        if not 0 <= lane < width:
            raise ValueError(f"lane must be in [0,{width - 1}]")
        return 1
    if selection.startswith("slice:"):
        _, high_text, low_text = selection.split(":")
        high, low = int(high_text), int(low_text)
        if not 0 <= low <= high < width:
            raise ValueError(f"slice must satisfy 0 <= LO <= HI < {width}")
        return high - low + 1
    raise ValueError("selection must be all, lane:N, or slice:HI:LO")


def _selected_bits(word: int, width: int, setup: StreamSetup) -> tuple[int, int]:
    """Return (value, bit_count), where value bit count-1 is emitted first."""

    selection = setup.selection
    if selection == "all":
        if setup.word_order == "msb":
            return word, width
        # Reverse the complete word so generic MSB-first packing emits bit 0 first.
        raw = word.to_bytes((width + 7) // 8, "little").translate(BIT_REVERSE)
        return int.from_bytes(raw, "big") >> (8 * len(raw) - width), width
    if selection.startswith("lane:"):
        lane = int(selection.split(":", 1)[1])
        if not 0 <= lane < width:
            raise ValueError(f"lane must be in [0,{width - 1}]")
        return (word >> lane) & 1, 1
    _, high_text, low_text = selection.split(":")
    high, low = int(high_text), int(low_text)
    if not 0 <= low <= high < width:
        raise ValueError(f"slice must satisfy 0 <= LO <= HI < {width}")
    count = bits_per_cycle(width, selection)
    value = (word >> low) & ((1 << count) - 1)
    if setup.word_order == "lsb":
        value = int(f"{value:0{count}b}"[::-1], 2)
    return value, count


class _BitPacker:
    def __init__(self, target_bits: int):
        self.target_bits = target_bits
        self.written = 0
        self.accumulator = 0
        self.pending = 0
        self.output = bytearray()

    def append(self, value: int, count: int) -> None:
        take = min(count, self.target_bits - self.written)
        if take <= 0:
            return
        if take < count:
            value >>= count - take
        value &= (1 << take) - 1
        self.accumulator = (self.accumulator << take) | value
        self.pending += take
        self.written += take
        while self.pending >= 8:
            shift = self.pending - 8
            self.output.append((self.accumulator >> shift) & 0xFF)
            self.accumulator &= (1 << shift) - 1 if shift else 0
            self.pending = shift

    def finish(self) -> bytes:
        if self.written != self.target_bits:
            raise AssertionError(f"generated {self.written}, expected {self.target_bits} bits")
        if self.pending:
            self.output.append((self.accumulator << (8 - self.pending)) & 0xFF)
        return bytes(self.output)


def generate_packed(
    model_setup: XorMapSetup,
    stream_setup: StreamSetup,
    seed: int,
    bit_count: int,
) -> tuple[bytes, dict]:
    if bit_count <= 0:
        raise ValueError("bit_count must be positive")
    if seed < 0 or seed >= (1 << model_setup.width):
        raise ValueError(f"seed does not fit in {model_setup.width} bits")
    model = XorMapModel(model_setup, seed)
    model.burn(stream_setup.burn_in_cycles)
    packer = _BitPacker(bit_count)
    if stream_setup.include_loaded_word:
        word = model.visible_loaded_word()
        value, count = _selected_bits(word, model_setup.width, stream_setup)
        packer.append(value, count)
    while packer.written < bit_count:
        word = model.clock()
        value, count = _selected_bits(word, model_setup.width, stream_setup)
        packer.append(value, count)
    data = packer.finish()
    metadata = {
        "model": model_setup.metadata(),
        "stream": asdict(stream_setup),
        "seed_hex": f"{seed:0{math.ceil(model_setup.width / 4)}X}",
        "bit_count": bit_count,
        "storage": "packed-msb-first",
        "padding_bits_in_last_byte": (-bit_count) % 8,
        "clock_cycles_after_load": model.cycles,
        "sha256": hashlib.sha256(data).hexdigest(),
    }
    return data, metadata


def write_stream(
    output: Path,
    model_setup: XorMapSetup,
    stream_setup: StreamSetup,
    seed: int,
    bit_count: int,
    output_format: str = "packed",
) -> dict:
    data, metadata = generate_packed(model_setup, stream_setup, seed, bit_count)
    output.parent.mkdir(parents=True, exist_ok=True)
    if output_format == "packed":
        output.write_bytes(data)
    elif output_format == "ascii":
        remaining = bit_count
        with output.open("w", encoding="ascii") as handle:
            for byte in data:
                take = min(8, remaining)
                handle.write(f"{byte:08b}"[:take])
                remaining -= take
    else:
        raise ValueError("output_format must be packed or ascii")
    metadata["format"] = output_format
    metadata["path"] = str(output)
    metadata_path = output.with_suffix(output.suffix + ".json")
    metadata_path.write_text(json.dumps(metadata, indent=2, sort_keys=True) + "\n")
    return metadata
