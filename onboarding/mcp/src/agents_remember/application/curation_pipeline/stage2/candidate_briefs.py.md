# mcp/src/agents_remember/application/curation_pipeline/stage2/candidate_briefs.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Builds deterministic, zero-regex Tier-1/Tier-2 candidate briefs bounded to at most `MAX_CANDIDATE_BRIEF_CHARS` (24,000 UTF-8 JSON bytes) for Stage 2A unexplained-hunk invariant attachment and Stage 2B family triage, merges duplicate invariant source rows, and owns per-required-cover ungrounded invariant downgrade guards (`DowngradeGuard`, `downgrade_incompatibility_reason`, `clean_downgraded_covers`).

## Code Commentary

`_build_tiered` filters duplicate IDs and retired records (`state`/`status == "retired"`), sorts entries deterministically by `(tier, sort_key)`, serializes via stdlib `json.dumps(..., sort_keys=True, separators=(",", ":"))` (whose default `ensure_ascii=True` escaping affects the byte budget), enforces `max(512, max_chars)` on serialized UTF-8 JSON bytes, and reserves 42 bytes for a trailing `{"_truncated": True, "omitted_count": omitted}` sentinel when entries are omitted. `build_invariant_candidate_briefs` promotes flagged IDs, exact touched files, and parent route-prefix overlaps (`_route_prefixes`) to Tier 1 with full invariant statements and trims Tier-2 statements to `_TIER2_CAP = 220` chars (`_trim`). `build_family_candidate_briefs` promotes families with active invariant members or touched route prefixes (expanding `touched_routes` via `_route_prefixes` plus root route `"."`) to Tier 1 with full guarantees and trims Tier-2 guarantees. `measure_candidate_briefs_chars`, `record_brief_telemetry`, and `brief_chars_for_prompt` measure serialized rendered briefs via `prompts.compact_json`, record `max_brief_chars_observed` and `max_single_brief_chars_observed` on `Stage2Result`, and emit `candidate_briefs_measured` telemetry events. `load_same_file_live_invariants` reads non-retired `INV-*.json` records and onboarding `realizes` sidecars via `bundle_gate.load_confined_onboarding_sidecar_json` (skipping absent sidecars and failing closed on symlink escapes or malformed JSON) for non-test changed files to build per-file live invariant candidate lists for Stage 2A `_run_same_file`. `strip_stage2_internal`, `build_same_file_items`, and `merge_invariant_source_rows` (with `_merge_into_bucket`, `_merge_anchor_rows`, and `_merge_kc_groups`) strip internal diff and downgrade-guard metadata keys before LLM prompts, build same-file triage rows, and merge all open `linkedItems` and worklist rows per `INV-*` (preserving `stale_invariant` precedence across duplicate `stale_invariant` + `touched_invariant` rows), unioning anchors, `owned_entry_ids` (including `knowledge_change_anchor_ids`), per-row `required_cover_ids`, hunks, and `knowledgeChanges` paths in 1:1 parity with `knowledge_gate.predicates.required_covers`.

`DowngradeGuard`, `classify_fact_cover_changes`, `sidecar_entry_present`, `_non_removing_path_covers`, `_path_cover_resolvable`, `downgrade_incompatibility_reason`, and `clean_downgraded_covers` govern ungrounded `changed`/`extended` invariant downgrades: `downgrade_incompatibility_reason` verifies every required cover ID individually against added/retired entry-set changes, candidate-memory sidecar presence, membership in `reanchored_cover_ids` or its own resolvable non-removing `path` cover under `code_root`, plus at least one real reanchor before permitting `moved` downgrade, and `clean_downgraded_covers` strips `remove: true` and `handoff` cover edits while preserving required covers on `moved`.

## Relationships

Consumed by `stage2/knowledge.py` (`build_invariant_candidate_briefs`, `load_same_file_live_invariants`, `record_brief_telemetry`, `brief_chars_for_prompt`, `DowngradeGuard`, `downgrade_incompatibility_reason`, `clean_downgraded_covers`, re-exported there) and `stage2/relations.py` (`build_family_candidate_briefs`, `record_brief_telemetry`). Uses `draft.py`, `config.py`, `stage0/prep.py::is_test_file`, `prompts.compact_json`, and stdlib `json.dumps(..., sort_keys=True, separators=(",", ":"))`.

## Evidence

- `_build_tiered` filters retired and duplicate records, sorts deterministically by `(tier, sort_key)`, enforces the `MAX_CANDIDATE_BRIEF_CHARS` (24,000-byte) budget, and appends a `_truncated`/`omitted_count` sentinel on overflow. [1]
- `build_invariant_candidate_briefs` promotes flagged, touched-file, and route-overlapping invariants to Tier 1 with full statements and trims Tier-2 statements to 220 characters. [2]

- `build_family_candidate_briefs` expands `touched_routes` via `_route_prefixes` (plus root route `"."`) to promote families with active invariant members or touched routes to Tier 1 with full guarantees and trims Tier-2 guarantees. [3]

- `measure_candidate_briefs_chars`, `record_brief_telemetry`, and `brief_chars_for_prompt` measure rendered candidate brief sizes and record telemetry on `Stage2Result` and `PipelineEventSink`. [4]

- `load_same_file_live_invariants`, `strip_stage2_internal`, `build_same_file_items`, `merge_invariant_source_rows`, `DowngradeGuard`, `downgrade_incompatibility_reason`, and `clean_downgraded_covers` merge duplicate invariant rows preserving `stale_invariant` precedence and verify every required cover individually (reanchor or own resolvable non-removing `path` cover under `code_root`, plus `>= 1` real reanchor) before permitting ungrounded `moved` downgrades. [5]
