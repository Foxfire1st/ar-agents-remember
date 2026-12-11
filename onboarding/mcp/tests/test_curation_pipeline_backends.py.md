# mcp/tests/test_curation_pipeline_backends.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite covering `json_extract`, `token_gate`, `OpenAICompatBackend`, `HostSeatBackend` (including real `PaseoHost().build_launch` exclusion wiring), and `factory.build_backend`.

## Code Commentary

Contains 18 tests across five classes (`TestJsonExtract`, `TestTokenGate`, `TestOpenAICompat`, `TestHostSeat`, `TestFactory`) registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as exact consumers on the settings-guard and Node-lockfile rows of `mcp/tests/evidence-lifecycle.toml`. Verifies strict-first JSON extraction without mutating `<think>` inside strings, benign repairs, exact `JSONDecodeError` diagnostics, context-aware verbatim synthesis caps with host-only overhead and offline token fallback, OpenAI-compatible 2-tier cache telemetry, pre-truncation API-key redaction, `InvalidURL`/non-2xx/transient-retry handling, idle `prompt=None` seat creation with Turn-1 `send_message`/`read_turn` and `running` `turn_id` propagation, real `PaseoHost().build_launch` exclusion behavior for curated Claude seats vs ordinary task-server-less Claude launches vs Codex refusal, permission/failed/unavailable fail-closed handling, seat/scratch retirement on close/failure/uncertain launch/`KeyboardInterrupt`/exhausted repair, scratch-file handoff, and factory profile resolution. All five fake-clocked `timeout_seconds=1.0` sites carry `# load-independent` annotations so `test_suite_load_independence.py` passes cleanly.

## Relationships

Tests `application/curation_pipeline/backends/*`, `application/agent_binding.py`, and `cli/paseo_launch.py` via `PaseoHost().build_launch`.

## Evidence

- Hermetic backend tests cover JSON extraction, token gating, OpenAI-compatible HTTP plugin, real `PaseoHost.build_launch` exclusion and fail-closed seat lifecycle, and factory construction. [1]
