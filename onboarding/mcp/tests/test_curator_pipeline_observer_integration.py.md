# mcp/tests/test_curator_pipeline_observer_integration.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Integration test suite (`@pytest.mark.integration`) proving foreground `ar-curator-observer` attachment/readback, Local `DAEMON_UNREACHABLE` degraded fallback, between-round repair resume, outer observer leaf-archive debt tracking, live `PipelineEventSink` streaming, catalog/refusal isolation, security invariants, closing-safe `create_uncertain` rollback, direct-archive settle write-error recovery, and real Node bridge `{epoch, seq}` object-cursor pagination.

## Code Commentary

Registered in `integration` (`mcp/tests/test-evidence-lanes.toml`) and declared in `mcp/tests/evidence-lifecycle.toml` (keeping `+0` net collected Python unit cases). Exercises eight integration tests:
- `test_observer_attach_confirm_degraded_local_and_leaf_close_rollback`: exercises attachment with a fake host (`:242-329`), verifying `observer_opening` readback, `executionKind="guided-curation-pipeline"` + `execution.kind="paseo-agent"` on attached receipts, Paseo-down Local headless fallback via injected `DAEMON_UNREACHABLE` at attachment commit, and leaf-close rollback removing refused-open journal artifacts (without spawning a real PID, opening a held batch, or probing a writer lease).
- `test_repair_round_reconfirms_idle_reaped_observer_and_preserves_budget_on_host_down`: idle-reaped observer resume on the same `agentId` before consuming `repairTriggersHandled`, retryable `host_seat` failure without spending round budget, and degraded Local repair preserving existing `hostAgentExists: true` + `execution` (`paseo-agent`) + `journalPath`.
- `test_outer_observer_archive_tracks_debt_separately_and_preserves_journal`: exercises `LeafAgentArchive` preview and apply (`:559-629`) with empty `innerSeatIds` (preserving the append-only journal and asserting the absence of double-lock `*.lock.lock` files at `:629`, rather than all three teardown routes or positive normal-lock existence).
- `test_batch_client_emits_live_call_started_before_completion_and_catalog_hides_observer`: nonterminal `call_started` emitted before model completion, catalog/picker exclusion of `ar-curator-observer`, and dedicated `curator-observer-role-start-refused` error ahead of Antigravity refusal.
- `test_observer_identity_symlink_open_intent_and_no_autodelete`: `workspaceId`/cwd/label/post-resume open-state verification, fresh per-attempt `openIntentId` event IDs, safe-ID refusal, pre-open rejection of an existing symlink before `os.open(..., O_NOFOLLOW)` in `observer_journal.py:506` (`:719-739`), and absence of archival auto-deletion (journal `0o600` mode is asserted separately in `test_curation_pipeline_review_repair.py::_assert_observer_unit_invariants`).
- `test_bridge_agent_has_event_multipage_object_cursor_pagination`: invokes real `paseo_bridge.mjs::agentHasEvent` over Node proving 3-page `{epoch, seq}` object-cursor traversal and duplicate-cursor loop protection.
- `TestObserverClosingRollbackUncertainDebt::test_thrown_readback_during_leaf_close_persists_uncertain_debt_and_settles_exact_id`: proves post-create thrown readback during concurrent `leafArchive.closing=True` persists `create_uncertain` debt without reopening closing state and clears only after exact-ID archive proof.
- `TestDirectArchiveWriteErrorRecovery::test_direct_archive_settle_error_retains_registry_and_index_until_replay`: proves direct `LeafAgentArchive` `settle_retirement` write errors (without prior `retireIntent`) retain both role-registry and recovery-index entries across due ticks and direct drains with zero sends until replay records `retiredBy` and releases both.

## Relationships

Tests [observer_session.py](../src/agents_remember/cli/pipeline/observer_session.py.md), [observer_settlement.py](../src/agents_remember/cli/pipeline/observer_settlement.py.md), [observer_journal.py](../src/agents_remember/cli/pipeline/observer_journal.py.md), [recovery_index.py](../src/agents_remember/cli/pipeline/recovery_index.py.md), [paseo_bridge.mjs](../src/agents_remember/cli/paseo_bridge.mjs.md), [paseo_catalog.py](../src/agents_remember/cli/paseo_catalog.py.md), [role_launch_preparation.py](../src/agents_remember/cli/role_launch_preparation.py.md), [dispatch.py](../src/agents_remember/cli/pipeline/dispatch.py.md), [intake.py](../src/agents_remember/cli/pipeline/intake.py.md), [repair.py](../src/agents_remember/cli/pipeline/repair.py.md), [role_retire.py](../src/agents_remember/cli/role_retire.py.md), [role_launch_archive.py](../src/agents_remember/cli/role_launch_archive.py.md), and [batching.py](../src/agents_remember/application/curation_pipeline/batching.py.md).

## Evidence


- Proves observer attach/confirm with fake host, injected `DAEMON_UNREACHABLE` Local fallback, leaf-close rollback, between-round repair resume, leaf-archive preview/apply preserving the journal and asserting no `*.lock.lock` double-lock files, closing-safe uncertain debt persistence, and direct-archive settle write-error recovery retention across ticks/drains until replay. [1]

- Proves live pre-completion call_started streaming, catalog/refusal isolation, identity/symlink/openIntentId/no-autodelete invariants, and real Node bridge {epoch, seq} cursor pagination. [2]
