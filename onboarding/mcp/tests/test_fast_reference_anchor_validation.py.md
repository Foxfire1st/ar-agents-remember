# mcp/tests/test_fast_reference_anchor_validation.py

## Governing Overview

[mcp tests overview](overview.md)

## Purpose

Deterministic regression and call-count proofs for fast reference-anchor validation and resolution across `anchor_content.blob_lines`, `language_cache.select_platform_wheel`, `reference_anchors.observations_of`, and `reference_state.check_references` / `fix_references`.

## Code Commentary

The suite constructs in-memory converted sidecar trees via `knowledge_validator_test_support` (`tree`, `encode`) and temporary code/memory directories without brittle wall-clock assertions.

- `test_blob_lines_matches_reference_rejoin_across_edge_cases` verifies byte-for-byte parity between `anchor_content.blob_lines` and `_reference_blob_lines` across 14 edge-case payloads covering empty input, `\n`, `\n\n`, missing trailing newline, `\r`, `\r\n`, `\v`, `\f`, `\x85`, and non-UTF-8 raw byte sequences.
- `test_select_platform_wheel_memoizes_sys_tags_and_reacts_to_inputs` clears `_supported_platform_tags` and `_select_platform_wheel_cached`, spies on `language_cache.sys_tags`, verifies at most one `sys_tags()` scan across repeated and distinct wheel-list calls (including `InvalidWheelFilename` skipping), and confirms `resolve_language_cache_root` stays dynamic across `AR_LANGUAGE_CACHE` environment changes.
- `test_observations_of_bounds_per_file_work_and_scope_entries_across_anchor_counts` scales anchor counts (`repeat_factor` 1 and 3) over one file containing `file`, `line_range`, `symbol`, `stale:blob`, `moved:range`, and same-blob wrong-content (`stale:content`) anchors, proving `git_blob_id`, `blob_lines`, `extents.definitions`, and `grammars.repository_language_set_scope` each run exactly once per traversal while `extents._definitions_in_call` resets to `None` on exit and same-blob wrong-content anchors still refuse.
- `test_observations_of_preserves_unavailable_absent_and_unsupported_grammar_paths` verifies that multiple anchors sharing a `SourceFileUnavailableError` path each receive `not-indexed` with the exact error text, absent paths receive `stale:path-absent`, unsupported-grammar symbol anchors return `stale:unresolved` with zero `extents.definitions` calls, and `source.read` runs once per distinct path.
- `test_repeated_calls_stay_independent_across_mutations_and_reuse_within_call` mutates a Python file between successive `check_references` calls and runs `fix_references`, confirming single-parse reuse within a call, immediate visibility of between-call edits, `extents._definitions_in_call` cleanup, and exact parity between default and explicit `lines`/`bound` keyword calls to `located` and `refreshed_anchor`.

## Relationships

Registered in the `unit-regression` lane of `mcp/tests/test-evidence-lanes.toml` and listed on its source-derived consumer rows in `mcp/tests/evidence-lifecycle.toml`. Uses `knowledge_validator_test_support` (`encode`, `tree`) and complements `test_language_catalog_and_lazy_cache.py`, `test_reference_anchor_guard.py`, `test_reference_anchors_census.py`, `test_definition_scope.py`, and `test_suite_load_independence.py`.

## Evidence

- `blob_lines` matches the reference LF-only splitlines+rejoin behavior byte-for-byte across empty, CR, CRLF, VT, FF, NEL, missing-newline, and non-UTF-8 inputs. [1]
- `select_platform_wheel` invokes `sys_tags()` at most once across repeated and distinct wheel tuples, ignores invalid wheel names, and leaves `resolve_language_cache_root` dynamic across `AR_LANGUAGE_CACHE` overrides. [2]
- `observations_of` bounds `git_blob_id`, `blob_lines`, `extents.definitions`, and `repository_language_set_scope` to one call per unique file across scaling anchor counts while still refusing same-blob wrong-content anchors and clearing `_definitions_in_call`. [3]
- `observations_of` caches per-path `SourceFileUnavailableError` (`not-indexed`) and absent (`stale:path-absent`) reads once and skips `extents.definitions` on unsupported-grammar symbol anchors. [4]
- Repeated `check_references` and `fix_references` calls stay independent across file mutations while reusing definitions within one call and preserving default vs explicit `lines`/`bound` parity in `located` and `refreshed_anchor`. [5]





- Registered in the `unit-regression` lane of `test-evidence-lanes.toml` and in the `evidence-lifecycle.toml` consumer catalog. [6]

