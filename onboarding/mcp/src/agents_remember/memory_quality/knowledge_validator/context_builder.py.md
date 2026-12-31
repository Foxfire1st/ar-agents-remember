# mcp/src/agents_remember/memory_quality/knowledge_validator/context_builder.py

## Governing Overview

[memory_quality route overview](../overview.md)

## Purpose

Assembles immutable `ValidationContext` instances with upfront candidate-first `ValidationArtifacts` so each comparison base is parsed at most once per call through `CallParsePool` and only when candidate-side predicates require it.

## Code Commentary

`build_validation_context` parses `candidate` once via `pool.parsed_tree`, evaluates censuses once upfront (`read_censuses` + `_census_findings_by_rule`, replacing module-global weakref caching in `rules_census.py`), computes `family_route_states`, and gates expensive base scans strictly on candidate conditions. Full base parsing (`parsed_bases`) runs only when `_has_absent_link_targets` or `_has_live_unassessed` is true. Lenient base sidecar parsing (`lenient_bases`) runs only when `_raw_absent_sidecar_anchors`, `_has_unresolved_targets`, or multi-base `_raw_history_mismatches` is non-empty, staying strictly separate from full base parsing so mislocated base sidecars are preserved for carried-anchor checks. `_base_sidecars_without_markdown` reuses cached base trees via `pool.peek_parsed_tree` when present and otherwise runs targeted per-path checks (`_collect_targeted_base_missing_md`) without full base parsing. Also computes `checked_histories` (honoring `leaf_publication` and `frozen` trees), `absent_routes` / `base_routeless_family_ids`, `overview_scans` (leaf publication only), and `reference_observations` via `pool.observations_for`, with a per-build `_CodePathMemo` over `code.has_file` and `code.has_directory`. `_retired_record_ids(parsed)` delegates to `models.knowledge_files.history_writer_checks.retired_dependent_ids`, populating `ValidationArtifacts.retired_record_ids` strictly with exact `DPD-` IDs backed by a valid `RecordRow(disposition="retired", effect="retire")` so retired non-dependent rows never leak into dependent-removal lookups. `build_validation_context` also accepts `exempt_open_crossing: str | None = None`; when omitted, `_parked_sync_crossing_path(candidate.source_directory)` checks whether the candidate is a parked `<worktree_group>/.sync/memory` directory whose active `SyncOperationStore` record is in `memory-resolution-required` phase with a `crossing_history_owner`, populating `ValidationContext.exempt_open_crossing` for that single journal-owned crossing file only (failing closed to `None` on missing/unreadable journals or commit-backed trees).

## Relationships

Invoked by `validator.py::validate_tree`; consumes `shared_parses.py::CallParsePool`, `registry.py`, and rule helpers. Verified by `mcp/tests/test_validator_single_parse_parity.py`.

## Evidence

- `build_validation_context` assembles frozen `ValidationContext` and `ValidationArtifacts` upfront, gating full and lenient base parses strictly on candidate-side predicates. [1]

- `_base_sidecars_without_markdown` reuses cached base trees when present and otherwise runs targeted per-path checks (`_collect_targeted_base_missing_md`) without parsing whole base trees. [2]
- `_census_findings_by_rule` runs `check_censuses` once upfront and groups findings by rule ID for `rules_census.py`, replacing module-global weakref caching. [3]
- `_build_absent_sidecar_anchors` and `_build_history_mismatches` derive carried-anchor and moved-history verdicts strictly from `lenient_bases`. [4]

- `_retired_record_ids` delegates to `retired_dependent_ids` so only exact `DPD-` retiring `RecordRow` subjects enter `ValidationArtifacts.retired_record_ids`. [5]
