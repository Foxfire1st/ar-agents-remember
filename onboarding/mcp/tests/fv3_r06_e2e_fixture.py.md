# mcp/tests/fv3_r06_e2e_fixture.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Permanent shared-support fixture module supplying paired Git code/memory repositories, uniform `FormalRunnerHandle` dispatch (real Bend2+BendTT or deterministic offline stubs), and formal package/replay/closeout helpers for both offline and real-toolchain formal-verification E2E suites.

## Code Commentary

Defines `FormalRunnerHandle` (dispatching `.check(...)` to `verification_check` with the packaged manifest when `manifest is None` or `run_verification_check` with an offline stub manifest), `make_offline_runner(tmp_path)` (executable Python stubs for `bend`/`bendtt` plus stub `base.bend`/`bendtt.lean` and valid `InstallReceipt`), `RepoFixture` / `LeafHandle`, `build_fixture(tmp_path)` (seeding `INV-FV0601..0603`, realized sidecars, saved `ASM-FV0602`, master task doc, and `McpRuntimeConfig`), and `run_and_write_formal_package`, `record_replay_and_close_history`, `read_mcp_record`, and `ensure_history_open`.

## Relationships

- Consumed by `mcp/tests/fv3_r06_e2e_support.py` for `mcp/tests/test_fv3_r06_formal_e2e_offline.py` and `mcp/tests/test_fv3_r06_real_bend2_e2e.py`; registered as permanent `shared-support` in `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- Provides paired Git/memory fixture construction, `FormalRunnerHandle`, offline runner stubs, and formal package/replay/closeout helpers. [1]
