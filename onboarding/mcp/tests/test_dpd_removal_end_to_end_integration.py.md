# mcp/tests/test_dpd_removal_end_to_end_integration.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Provides real-Git end-to-end integration proofs for `DPD-*` document removal across multi-write leaf curation, quality checks, coherence publication, leaf closeout, base-free integrity validation, SQLite knowledge index rebuild, master multi-leaf landing, and subsequent leaves.

## Code Commentary

### Logic

- `test_dpd_removal_multiwrite_mqc_coherence_closeout_kic_and_subsequent_leaf` drives a real Git code and external-memory repository pair through initial `DPD-*` removal with `layout.json` update, an unrelated follow-up `knowledge_write` preserving the retired `DPD-*` row, re-authoring the retired row's reason/items while preserving its `ROW-*` ID and positive integer revision, live negative-control refusals (non-retired row on removed `DPD-*`, fabricated `DPD-*`, false owner, non-`DPD` ghost, modified frozen historical leaf bytes caught by `R22.7-history-frozen`), `memory_quality_check`, `curator_coherence`, leaf closeout and integration, base-free `knowledge_integrity_check`, SQLite `knowledge_index` rebuild and `knowledge_read`, and a subsequent leaf after the `DPD-*` record is already absent.
- `test_master_multi_leaf_confirm_then_remove_integrate_dry_run_and_full_check` verifies master multi-leaf landing where an earlier closed leaf (`L1`) confirmed a `DPD-*` dependent and a later leaf (`L2`) removed its document and retired the `DPD-*` record, checking `worktree_integrate(dry_run=True)` and the `master_full_check` landing gate (`landing_gate_verdict(master_end=True)`, `integration_gate_block`, `resolve_release_intent == "final"`).

## Boundaries

Registered in the `integration` lane of `mcp/tests/test-evidence-lanes.toml`, in `mcp/tests/evidence-lifecycle.toml`, and as a source-observed consumer of `CERTIFICATION_PROFILE_PATH` in `mcp/test_support/agents_remember_test_support/code_quality/dependency_ownership.py`. Exercises real Git and worktree boundaries; exhaustive finite-table parity lives in `mcp/tests/test_dpd_removal_policy.py`.

## Evidence

- End-to-end multi-write DPD-* removal, row re-authoring, live negative controls, MQC, coherence, closeout, integrate, base-free KIC, SQLite read, and subsequent-leaf lifecycle proof. [1]
- Master multi-leaf confirm-then-remove proof through worktree_integrate(dry_run=True) and the master_full_check landing gate. [2]
- Registered in the integration lane of test-evidence-lanes.toml and declared as a certification-profile consumer in dependency_ownership.py. [3]
