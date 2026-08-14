"""Reproducible TestU01 orchestration for the XORmap RTL models."""

from .aggregate import aggregate_campaign
from .runner import (
    BATTERIES,
    BIT_BATTERIES,
    EXPECTED_TESTU01_VERSION,
    EXACT_DOUBLE_INTEGER_MAX,
    ORCHESTRATOR_VERSION,
    PINNED_TESTU01_COMMIT,
    ArchiveMismatchError,
    BatterySpec,
    classify_p_value,
    load_campaign,
    native_config_text,
    parse_native_output,
    plan_campaign,
    run_campaign,
    transition_rows,
    validate_native_output,
)

__all__ = [
    "BATTERIES",
    "BIT_BATTERIES",
    "EXPECTED_TESTU01_VERSION",
    "EXACT_DOUBLE_INTEGER_MAX",
    "ORCHESTRATOR_VERSION",
    "PINNED_TESTU01_COMMIT",
    "ArchiveMismatchError",
    "BatterySpec",
    "aggregate_campaign",
    "classify_p_value",
    "load_campaign",
    "native_config_text",
    "parse_native_output",
    "plan_campaign",
    "run_campaign",
    "transition_rows",
    "validate_native_output",
]
