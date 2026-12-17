# mcp/tests/test_curator_pipeline_observer_integration.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Integration test suite (`@pytest.mark.integration`) proving end-to-end foreground `ar-curator-observer` attachment, between-round repair resume, 3-route outer observer archival, live `PipelineEventSink` streaming, catalog/refusal isolation, security invariants, and real Node bridge `{epoch, seq}` object-cursor pagination.

## Code Commentary

Registered in `integration` (`mcp/tests/test-evidence-lanes.toml`) and declared in `mcp/tests/evidence-lifecycle.toml` (keeping `+0` net collected Python unit cases). Exercises six integration tests:
- `test_observer_attach_confirm_degraded_local_and_leaf_close_rollback`: direct/held open attachment with `observer_opening` readback, preserved `executionKind="guided-curation-pipeline"` + `execution.kind="paseo-agent"` through PID publication, Paseo-down Local headless fallback with zero stranded lease, and leaf-close rollback removing refused-open journal artifacts.
- `test_repair_round_reconfirms_idle_reaped_observer_and_preserves_budget_on_host_down`: idle-reaped observer resume on the same `agentId` before consuming `repairTriggersHandled`, retryable `host_seat` failure without spending round budget, and degraded Local repair preserving existing `hostAgentExists: true` + `execution` (`paseo-agent`) + `journalPath`.
- `test_outer_observer_archive_tracks_debt_separately_and_preserves_journal`: 3-route retirement/replacement/leaf-archive settling outer observer separately from Claude `innerSeatIds` while preserving the append-only journal.
- `test_batch_client_emits_live_call_started_before_completion_and_catalog_hides_observer`: nonterminal `call_started` emitted before model completion, catalog/picker exclusion of `ar-curator-observer`, and dedicated `curator-observer-role-start-refused` error ahead of Antigravity refusal.
- `test_observer_identity_symlink_open_intent_and_no_autodelete`: `workspaceId`/cwd/label/post-resume open-state verification, fresh per-attempt `openIntentId` event IDs, symlink/`O_NOFOLLOW`/safe-ID refusal, and absence of archival auto-deletion.
- `test_bridge_agent_has_event_multipage_object_cursor_pagination`: invokes real `paseo_bridge.mjs::agentHasEvent` over Node proving 3-page `{epoch, seq}` object-cursor traversal and duplicate-cursor loop protection.

## Relationships

Tests [role_pipeline_chat.py](../src/agents_remember/cli/role_pipeline_chat.py.md), [role_pipeline_journal.py](../src/agents_remember/cli/role_pipeline_journal.py.md), [paseo_bridge.mjs](../src/agents_remember/cli/paseo_bridge.mjs.md), [paseo_catalog.py](../src/agents_remember/cli/paseo_catalog.py.md), [role_launch_preparation.py](../src/agents_remember/cli/role_launch_preparation.py.md), [role_pipeline_dispatch.py](../src/agents_remember/cli/role_pipeline_dispatch.py.md), [role_pipeline_intake.py](../src/agents_remember/cli/role_pipeline_intake.py.md), [role_pipeline_repair.py](../src/agents_remember/cli/role_pipeline_repair.py.md), [role_retire.py](../src/agents_remember/cli/role_retire.py.md), [role_launch_archive.py](../src/agents_remember/cli/role_launch_archive.py.md), and [batching.py](../src/agents_remember/application/curation_pipeline/batching.py.md).

## Evidence

- Proves observer attach/confirm, Local Paseo-down fallback, leaf-close rollback, between-round repair resume, and 3-route outer observer archive preserving the journal. [1]
- Proves live pre-completion call_started streaming, catalog/refusal isolation, identity/symlink/openIntentId/no-autodelete invariants, and real Node bridge {epoch, seq} cursor pagination. [2]
