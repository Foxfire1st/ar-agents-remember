# mcp/tests/test_fv3_r04_formal_impact_views.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Focused unit-regression suite verifying `FV3-R04@v1` dual-view `TreeFormalGraphView` and `SqliteFormalGraphView` parity across all six staleness triggers, removed edges, explicit `incomplete` diagnostics, `FormalException` drift auto-revert, and narrow single-file SQLite queries without whole-repository deserialization.

## Code Commentary

Constructs paired base/candidate memory repositories indexed into SQLite v9 alongside `TreeFormalGraphView` snapshots and asserts exact `model_dump()` equality between both views for:
- `code_or_anchor_changed`, `guarantee_revised`, and `assumption_changed` (including assumption revision and dispute reopening a claim while `.bend` still checks).
- `formal_source_changed`, iterative `upstream_claim_changed` BFS across two hops (including conservative cascade when an upstream helper body changes `emittedBendttSha256`/`sourceClosureSha256` under identical `TYPE`), and `toolchain_changed`.
- Removed `codeScope`, assumption, and `dependsOnClaims` edges between base and candidate.
- Missing package/guarantee/assumption/source files, corrupt JSON, unavailable snapshots, and code-diff errors returning explicit `incomplete`.
- `FormalException` binding verification returning `"exception"` (never `"verified"`) and reverting to `"stale"` on `codeScope`, `assumptions`, or `targetRevision` drift.
- Narrow SQLite query spy proving `analyze_formal_paths_impact` avoids full-table `ix_formal_claim`/`ix_record` scans and unrelated record deserialization.

## Relationships

- Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.
- Companion to `mcp/tests/test_fv3_r04_formal_gates_and_bundle.py`.

## Evidence

- Proves Tree and SQLite view parity for code/anchor, guarantee, and assumption triggers including assumption drift while .bend still checks. [1]
- Proves Tree and SQLite parity for formal source, iterative 2-hop upstream BFS conservative cascade, and toolchain triggers. [2]
- Proves removed edges, explicit incomplete diagnostics, FormalException drift auto-revert, and narrow single-file SQLite queries. [3]
