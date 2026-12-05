# mcp/tests/test_l2_it2_writer_shorthand.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Verifies byte-identical parity and fail-closed validation for dependent `fields.stands_on_patch` and explicit additive `keep: [...]` on existing invariant and family updates.

## Code Commentary

Proves `stands_on_patch` re-captures changed blobs and same-handoff record revisions byte-identically to full `stands_on`, supports `add`/`remove`/`update` operations with headings and `handoff:` handles, composes with dependent deferrals, and refuses malformed parse-time shapes or authoring errors without mutating memory. Proves explicit `keep` on `records[]` (invariants and families) and `entries[]` (scope, partial scope, statement) expands byte-identically to full restatement with zero silent inheritance, refuses silently dropping non-`None` optional base fields while preserving explicit empty `supersedes`, refuses every unkeepable field and missing base records/fields, and fails fast before `resolve_leaf_worklist` and `index_before_write`.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`. Targets `record_keep.py`, `stands_on_patch.py`, `handoff.py`, `authoring.py`, `deferrals.py`, and `knowledge_write_route.py`.

## Evidence

- Proves `stands_on_patch` re-captures changed blobs byte-identically to full `stands_on`. [1]
- Proves `records[] + keep` refuses dropping optional base fields while preserving explicit empty `supersedes`. [2]
- Proves `entries[] + keep` matches full restatement for scope, partial scope, and statement. [3]
- Proves malformed shorthands fail fast before `resolve_leaf_worklist` and `index_before_write`. [4]

## Citations

- Proves `stands_on_patch` re-captures changed blobs byte-identically to full `stands_on`. \[1] [1]
- Proves `records[] + keep` refuses dropping optional base fields while preserving explicit empty `supersedes`. \[2] [2]
- Proves `entries[] + keep` matches full restatement for scope, partial scope, and statement. \[3] [3]
- Proves malformed shorthands fail fast before `resolve_leaf_worklist` and `index_before_write`. \[4] [4]
