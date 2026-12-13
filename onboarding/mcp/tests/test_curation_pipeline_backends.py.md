# mcp/tests/test_curation_pipeline_backends.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite covering `json_extract`, `token_gate`, `OpenAICompatBackend`, `HostSeatBackend` (including real `PaseoHost().build_launch` exclusion wiring and single reusable scratch space hardening), and `factory.build_backend`.

## Code Commentary

Contains 29 tests across five classes (`TestJsonExtract`, `TestTokenGate`, `TestOpenAICompat`, `TestHostSeat`, `TestFactory`) registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as exact consumers on the settings-guard and Node-lockfile rows of `mcp/tests/evidence-lifecycle.toml`. Verifies strict-first JSON extraction without mutating `<think>` inside strings, depth-zero outer scanning and unclosed-object retry, benign repairs, exact `JSONDecodeError` + bracket-stack diagnostics, fail-closed `compute_prompt_budget` (no arbitrary 160K ceiling, host-only overhead, `< 8,192` refusal) and over-budget `slice_overflow` refusal without sending or truncating, OpenAI-compatible 2-tier cache telemetry and `profile.max_tokens` pass-through, pre-truncation API-key redaction, `InvalidURL`/non-2xx/transient-retry handling, idle `prompt=None` seat creation with Turn-1 `send_message`/`read_turn` and `running` `turn_id` propagation, `reuse_session=True` prefix deduplication with dual retained/billed counters and proactive pre-turn rotation, mid-leaf `later_turn`/`unavailable` seat rotation with prefix re-send, real `PaseoHost().build_launch` exclusion behavior for curated Claude seats vs ordinary task-server-less Claude launches vs Codex refusal, permission/failed/unavailable fail-closed handling, single reusable `0o700` scratch folder (`<state>/agents-remember/ar-curation-pipeline`, verifying `remove_scratch` and `SCRATCH_PREFIX` removal, relative `XDG_STATE_HOME` refusal, reuse across rotations and backends, concurrent interleaved backends with exclusive `O_EXCL`/`0o600` prompt files and zero cross-deletion, symlink/non-dir/wrong-uid/loose-mode-without-chmod/forbidden-root refusals before `mkdir`, `>24h` stale `prompt-*.txt` startup sweep preserving `<24h`/unrelated/symlink entries, and per-seat prompt-file unlink + seat archival on close/rotation/failure/uncertain launch/`KeyboardInterrupt`/exhausted repair while the shared folder persists cleanly), and factory profile resolution. Fake-clocked short-timeout sites carry `# load-independent` annotations so `test_suite_load_independence.py` passes cleanly.

## Relationships

Tests `application/curation_pipeline/backends/*`, `application/agent_binding.py`, and `cli/paseo_launch.py` via `PaseoHost().build_launch`.

## Evidence

- Hermetic backend tests (29 cases) cover JSON extraction (depth-zero outer scan and unclosed-object retry), fail-closed prompt budgeting and over-budget refusal, OpenAI-compatible HTTP plugin, real `PaseoHost.build_launch` exclusion, session reuse with prefix deduplication/proactive rotation, single reusable `0o700` scratch folder hardening/concurrency/sweep/per-seat prompt-file cleanup, and factory construction. [1]
