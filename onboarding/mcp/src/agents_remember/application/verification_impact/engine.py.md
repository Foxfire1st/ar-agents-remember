# mcp/src/agents_remember/application/verification_impact/engine.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Single shared formal dependency-impact engine operating over any base and candidate `FormalGraphView` pair across all six staleness triggers, iterative upstream BFS cascade, exception verification, and explicit `incomplete` reporting.

## Code Commentary

`analyze_formal_impact()` loads the packaged toolchain manifest (emitting `incomplete` on `VerificationError`), collects explicit snapshot and parse problems via `_snapshot_problems` (matching `_FORMAL_PROBLEM_PREFIXES`, including `"knowledge/proof-packages/"` so corrupt proof packages surface `incomplete`), gathers full or scoped claims (expanding downstream along `dependsOnClaims` iteratively via `deque`), runs triggers 1–4 and 6 from `_triggers.py`, propagates `upstream_claim_changed` via `_propagate_upstream_bfs` (iterative `deque` over the union of base and candidate edges with cycle guard `seen_pairs`, removed-edge flagging via `_flag_removed_dep_edges`, and conservative cascade whenever upstream `declarationDigest`, `emittedBendttSha256`, or `sourceClosureSha256` changes without a newer downstream re-check), runs `eval_exception_binding()`, and finalizes each claim in `_finalize_claim` (`incomplete` takes precedence; valid exceptions resolve to `"exception"`, never `"verified"`, and drifted exceptions revert to `"stale"`). `analyze_formal_paths_impact()` seeds narrow single-snapshot analysis from `view.claims_for_code_paths(changed_code_paths)`.

## Relationships

- Consumes `FormalGraphView` implementations (`TreeFormalGraphView` and `SqliteFormalGraphView`) identically.
- Called by `application/knowledge_gate/formal.py`, `application/knowledge_curation_bundle/builder.py`, and `application/verification_impact/reader_status.py`.

## Evidence

- Surfaces unavailable snapshots and formal/knowledge parse problems as explicit FormalIncompleteDiagnostic entries. [1]
- Performs iterative BFS propagation along dependsOnClaims with removed-edge detection and conservative upstream artifact-digest cascade. [2]
- Assigns explicit incomplete, exception, failed, stale, or verified status per claim without promoting valid exceptions to verified. [3]
- Orchestrates full base-vs-candidate 6-trigger analysis and narrow path-seeded analysis over any FormalGraphView. [4]
