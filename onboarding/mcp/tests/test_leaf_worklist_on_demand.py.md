# mcp/tests/test_leaf_worklist_on_demand.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Verifies on-demand in-memory leaf worklist resolution for `knowledge_write` and CLI `knowledge-ingest`, zero worklist persistence by writes, deferred `CodeSnapshot` capture and `preparsed_models` parity, strict proof-reference refusal wording, and CLI `knowledge-worklist --json` parity.

## Code Commentary

Proves absent, stale, and tampered worklists recompute in memory without mutating disk; current worklists reuse with zero `leaf_worklist` calls; dry-runs skip `index_before_write` while writes never call `persist_worklist`; `test_parse_refused_commit_skips_worklist_and_index_and_validate_refusal_skips_questions` proves fail-fast parse refusals skip `resolve_leaf_worklist` and `index_before_write` and validation refusals publish zero questions; strict `TEST_ID` rejects `Class.method` with explicit `<path>::<Class>::<method>` guidance; `planned_effects` and requirement manifest approvals invalidate stale worklists; non-`K_B` errors fail closed while `K_B`-only fallback requires `_matches_without_memory_base`; and Stage-1 stale-`K_C` checks skip `CodeSnapshot.capture` while `parse_tree(..., preparsed_models=...)` matches fresh parsing including canonical-format errors.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`. Targets `leaf_worklist_resolver.py`, `knowledge_write_route.py`, `handoff.py`, `cli/knowledge_worklist.py`, and `parsed.py`.

## Evidence

- Proves absent worklists recompute in memory for dry-run, refused commit, and valid commit without persisting `knowledge-worklist.json`. [1]
- Proves current persisted worklists are reused with zero recomputes while dirty code edits trigger in-memory recomputation without mutating the stale file. [2]
- Verifies `_recompute_stale` fails closed on non-`K_B` errors or `C`/`K_C` drift and retains a held worklist only on verified `K_B`-only incompleteness. [3]
- Proves Stage-1 stale-`K_C` detection skips `CodeSnapshot.capture` and `parse_tree(..., preparsed_models=...)` matches fresh parsing including canonical-format errors. [4]
