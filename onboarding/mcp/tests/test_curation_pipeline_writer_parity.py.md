# mcp/tests/test_curation_pipeline_writer_parity.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic integration and unit regression suite proving real `leaf_write_report` dry-run parity across all five handoff kinds, prompt-vs-writer schema parity, and `align_unreanchored_moved_rows` canonical invariant-row compliance.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Exercises real `leaf_write_report(commit=False)` across invariant, family, dependent (including deleted-doc canonical removal parity and refusal of `retire` on live documents), membership, and reconsideration items (including per-subject handoff cover ownership refusal parity and stored family route closure), guards prompt-vs-writer parity on `author`/`attach`/`reconsider`, and verifies `align_unreanchored_moved_rows` preserves ID covers and passes AR `InvariantRow` validation.

## Relationships

Tests `application/curation_pipeline/{draft,prompts}.py`, `stage1/cards.py` (`Stage1Result`), `stage2/{closure,knowledge,relations}.py`, and `stage3/{mqc,rejudge}.py` against `application/knowledge_write_route.leaf_write_report` using `curation_pipeline_test_support.py`.

## Evidence

- Writer-parity tests prove real `leaf_write_report` dry-run acceptance across all five kinds (including canonical deleted-doc dependent removal and live-doc `retire` refusal), prompt-vs-writer schema parity, and AR-valid `align_unreanchored_moved_rows` behavior. [1]
