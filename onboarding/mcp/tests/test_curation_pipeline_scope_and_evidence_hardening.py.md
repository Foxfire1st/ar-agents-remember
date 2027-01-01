# mcp/tests/test_curation_pipeline_scope_and_evidence_hardening.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Unit regression suite verifying BUG-R122@v1 §4 (L121 Freeze #2 Council micro-hardening): `build_repair_patch_scope` `allowed_hist`-only omitted-`invariant_id` entry bounds, contradictory cover merge and per-cover ungrounded downgrade verification against the real knowledge writer, key-only dependent alias shadowing, fail-closed `os.lstat`/`os.scandir` and contract-first dependent evidence, and causal `parent_call_ids` merging on pre-existing family provenance.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer in `mcp/tests/evidence-lifecycle.toml`. Tests `build_repair_patch_scope` directly, proves `_merge_cover_items` forbids `{id, path, remove: true}` merges and weaker `remove: true` overrides, corroborates `downgrade_incompatibility_reason` against real `write_knowledge` for both reanchored covers and mixed live-`path` + deleted-`remove: true` replies, proves key-only `kind == "dependent"` records shadow stored `DPD-*` aliases, verifies `chmod 0o000` `os.scandir` / post-`lstat` `FileNotFoundError` / `aliases_unreadable` fail-closed handling and explicit `contract_path` / `_ctx_contract` precedence over `gitMeta`, and verifies `_record_synthesized_family_prov` merges trigger `parent_call_ids` across opposite-kind and existing both-kinds family provenance (plus `entry.path` fallback).

## Relationships

Tests `application/curation_pipeline/{draft,stage2/{candidate_briefs,dependent_evidence,dependent_removal,dtos,family_history,knowledge},stage3/mqc}.py` and real `application/knowledge_writer/write_knowledge`.

## Evidence

- Scope and cover-merge tests verify `build_repair_patch_scope` `allowed_hist` bounds, `_merge_cover_items` refusal of `path`+`remove`, and per-required-cover ungrounded downgrade validation corroborated against real `write_knowledge`. [1]
- Dependent-evidence and family-provenance tests verify key-only alias shadowing, fail-closed `os.lstat`/`os.scandir` and contract precedence, and trigger `parent_call_ids` merging across opposite-kind and existing both-kinds family provenance. [2]
