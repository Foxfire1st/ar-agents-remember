# mcp/tests/test_curation_pipeline_tx_promotion.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Unit regression module split out of `test_curation_pipeline_scoped_repair.py` verifying `MemoryTransaction` parity, CAS promotion safety, staged raise flushing and rollback, busy-lease exclusion, `fsync`/`renameat2` race handling, SIGTERM deferral, and live route-index refresh/rollback.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer in `mcp/tests/evidence-lifecycle.toml`. Holds `TestMemoryTransactionPromotion.test_transaction_parity_id_preservation_cas_pruning_and_guards` (preserving proof coverage for `INV-7SXCCJ`) along with helper assertions for scratch-vs-live parity, CAS pruning, atomic raise + coherence end-to-end flows, writer-lease contention, `renameat2` race and `ENOSYS` fallbacks, post-commit SIGTERM retention, and dirty-onboarding route-index refresh and rollback.

## Relationships

Tests `application/curation_pipeline/{lease,publication_fs,publication_gates,publisher,scratch_routes,worktree_tx}.py`; extracted from `mcp/tests/test_curation_pipeline_scoped_repair.py`.

## Evidence

- `TestMemoryTransactionPromotion.test_transaction_parity_id_preservation_cas_pruning_and_guards` verifies `MemoryTransaction` parity, CAS pruning, staged raise flush/rollback, busy-lease exclusion, `renameat2` races, SIGTERM deferral, and live route-index refresh/rollback. [1]
