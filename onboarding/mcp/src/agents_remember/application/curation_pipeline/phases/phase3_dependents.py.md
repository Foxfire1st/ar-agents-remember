# mcp/src/agents_remember/application/curation_pipeline/phases/phase3_dependents.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Executes Phase 3 (`run_phase3`): merges changed-document, touched stale, and blocking deferral dependent targets, prompts for confirmation/deferral decisions, and sanitizes dependent records into canonical AR `stands_on_patch` shapes.

## Code Commentary

`collect_dependent_targets` merges `changed_document` worklist items, `touchedStaleDependents`, and standalone blocking deferrals so no blocking dependent is dropped. `_apply_dependent_call` refuses `skip_deferred_unedited` on blocking `changed_document` items (`LLM_SCHEMA_INVALID`), downgrades unedited non-blocking deferred confirms, and delegates valid confirms to `_finalize_confirm_fields` (which writes `fields.confirmed.task = run.p0.leaf_id` and populates `resolveDeferrals` when appropriate). `sanitize_dependent_record` strips writer-owned fields recursively across nested `stands_on_patch` entries and converts `unresolvableLinks` into canonical AR `{kind: "file"|"anchor"|"record", ...}` remove descriptors.

## Relationships

Uses `phase2_support.register_emitted`, `prompt_requests`, and `prompts`. Called by `orchestrator._execute_phases`.

## Evidence

- `run_phase3` and `collect_dependent_targets` merge standalone blocking deferrals and fail closed on illegal skips or malformed confirm responses. [1]
- `sanitize_dependent_record` strips writer-owned fields and emits canonical AR `stands_on_patch.remove` target descriptors for unresolvable links. [2]
