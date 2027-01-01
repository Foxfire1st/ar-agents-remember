# mcp/tests/test_curation_pipeline_tx_gates_and_confinement.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Unit regression module split out of `test_curation_pipeline_scoped_repair.py` verifying `MemoryTransaction` scratch MQC isolation, judgment-time coherence evidence drift, live prepare drift, Round-1 admission and shared-sidecar confinement, partial brief manifests, and zero-live-write failure isolation.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer in `mcp/tests/evidence-lifecycle.toml`. Holds `TestMemoryTransactionGatesAndConfinement.test_zero_live_writes_on_failures_and_shared_publisher` (preserving proof coverage for `INV-7SXCCJ` and `INV-VXA7SZ0Z`) along with its focused helper assertions for scratch MQC isolation, mixed worklist ID deduplication, coherence binding and evidence drift, Round-1 confinement, `citation_fix` shared-sidecar confinement, and shared `Publisher` parity.

## Relationships

Tests `application/curation_pipeline/{coherence_binding,orchestrator,publication_gates,publisher,scratch_routes,worktree_tx}.py`; extracted from `mcp/tests/test_curation_pipeline_scoped_repair.py`.

## Evidence

- `TestMemoryTransactionGatesAndConfinement.test_zero_live_writes_on_failures_and_shared_publisher` verifies scratch MQC/coherence drift isolation, Round-1 and `citation_fix` confinement, partial briefs, and zero live writes on scratch-phase failures. [1]
