# mcp/tests/test_knowledge_read_fast_dependent.py

## Governing Overview

[MCP Tests](overview.md)

## Purpose

Deterministic unit-regression suite guarding the read-cost, pre-filtering, caching, and compact-parity contracts of `dependent_list`, `weakness_list`, and `knowledge_impact._scope_dependents` without wall-clock timing thresholds.

## Code Commentary

- `_world` constructs a disposable Git code/memory repository pair containing nine dependent records (`DPD-FA0001` through `DPD-FA0009`: current, stale file, product-version-only file, stale anchor, stale record, unverifiable anchor, deferred with `DFR-FA0001`, second stale file, and unconfirmed file without `codeTree`), one invariant (`INV-FA0001` at revision 2), and two open weaknesses (`WKN-FA0001`, `WKN-FA0002`).
- Spy-based assertions check that:
  - compact `dependent_list` opens the selected code tree once and preserves every dependent state;
  - full `dependent_list` opens `selection.code_tree` once while historical commit opens still attribute stale anchors to the selected commit;
  - an unconfirmed changed file link (`codeTree` absent, `uncommitted=True`) reports `stale` with zero `_product_version` calls;
  - `weakness_list` opens the selected tree once and `WeaknessRead(paths=...)` filters before calling `_anchor_observation`;
  - `compact_dependent_rows` output and `(id, state, stalenessState)` tuples are identical whether `include_moving_commit` is `True` or `False`;
  - `_scope_dependents` evaluates `dependent_state` only for dependents matching `scope_paths` OR `matched_invs`, preserves document/id ordering, and returns `[]` on an empty scope without evaluating any dependent;
  - `dependent_list(..., include_moving_commit=False)` runs zero `git log` subprocesses while full mode exercises the walk;
  - current file links trigger zero `_product_version` calls while a version-only change evaluates `_product_version` and stays `current`;
  - `_selected_commit` runs once across two stale file links in one `dependent_list` call.
- These are source-declared unit assertions; registration and source inspection do not establish test execution.

## Relationships

- Tests `mcp/src/agents_remember/application/knowledge_reader/marks.py` (`DependentRead`, `WeaknessRead`, `dependent_list`, `weakness_list`, `compact_dependent_rows`) and `mcp/src/agents_remember/application/knowledge_impact.py` (`_scope_dependents`).
- Declared in the `unit-regression` lane of `mcp/tests/test-evidence-lanes.toml` and as an exact consumer of `mcp/tests/_user_settings_guard.py` and `mcp/tests/fixtures/repository_profiles/node/package-lock.json` in `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- Fixture world builds all nine dependent states and two open weaknesses across a v1-to-v2 Git pair. [1]
- Tree-open, weakness-pre-filter, and unconfirmed-file version-skip spy assertions guard the single-open and provenance contracts. [2]
- Compact-parity, impact union-scope, zero-git-log, lazy-version, and single-selected-commit tests guard caching and history-walk opt-out. [3]
