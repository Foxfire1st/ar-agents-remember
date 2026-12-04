# mcp/tests/test_mqc_route_a_parity.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Golden parity suite proving `memory_quality_check` Route A optimizations (`CallParsePool` shared parsing across gate, converted check, and proof coverage; `invariants_without_proof_from_parsed` in-memory parity with SQLite; `net_stale_entries` side reuse; and mid-run candidate mutation guards) produce identical results to uncached execution.

## Code Commentary

Verifies `invariants_without_proof_from_parsed` against SQLite `invariants_without_proof` across legacy statuses, non-canonical JSON, corrupt JSON, filename-ID mismatches, duplicate record/entry IDs, bad UTF-8 `.md`, dirty/untracked/gitignored files, and non-Git directories; checks cross-`CodeTree` `MIK-R212` parity (ignored, binary, oversized, symlink, absent) and `reference_anchors.census` parity; asserts zero redundant `parse_tree`, `_definitions`, or `build_index` calls in `converted_knowledge_check` and `without_proof` after `evaluate_leaf_gate`; proves independent verdicts (`LeafCommit` vs `leaf_publication=False`) share one pool without conflation, `GATE_MEMO` retains no pool, and publishing candidate guards refuse mid-run mutations before `_without_proof`.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`. Targets `shared_parses.py`, `knowledge_proofs.py`, `application/memory_quality/controller.py`, `knowledge_inputs.py`, `converted_check.py`, `knowledge_gate/gate.py`, and `knowledge_gate/landing.py`.

## Evidence

- Proves `invariants_without_proof_from_parsed` matches SQLite `invariants_without_proof` across legacy statuses, corrupt/duplicate/mismatch/non-canonical files, and unconverted trees. [1]
- Verifies cross-`CodeTree` `observations_for` and `reference_anchors.census` parity across gitignored, binary, oversized, symlink, absent, and corrupt-sidecar cases. [2]
- Proves shared `CallParsePool` gives byte-identical gate, `net_stale_entries`, `converted_knowledge_check`, and `without_proof` results with zero redundant parses or SQLite builds. [3]
- Verifies independent `LeafCommit` vs non-publication verdicts share a pool without conflation and publishing candidate guards refuse mid-run mutations before `_without_proof`. [4]
