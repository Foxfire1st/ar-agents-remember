# mcp/src/agents_remember/cli/role_pipeline_chat.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Owns the foreground `ar-curator-observer` Paseo chat attachment, pre-compute readback confirmation, between-round repair observer re-confirmation, receipt attachment persistence, and outer observer archival seam for `curator-pipeline` Curator seats.

## Code Commentary

`ensure_pipeline_observer` runs outside any receipt lock before the writer lease is acquired or `_curate-execution` spawns: it reserves an AR state-root journal and binding via `role_pipeline_journal`, publishes a fresh `openIntentId`-bound `observer_opening` event, creates or adopts one foreground `ar-curator-observer` Paseo agent on the same pre-minted `agentId` UUID in the exact leaf workspace alongside Worker and Reviewer, verifies exact `workspaceId`, reported `cwd`, canonical `ar.role`/document labels, and resumed open state (`_verify_observer_agent_identity`, `_ensure_observer_open_after_resume`), and reads back that exact `openIntentId`-bound `observer_opening` event through `paseo_bridge.mjs::agent-has-event` before returning. When Paseo is unconfigured or unreachable on a Local `openai_compatible` start (`profileKind != "host_seat"`), it returns a degraded headless outcome (`attached=False`, receipt warning) rather than blocking local compute; whenever Paseo is reachable or `profileKind == "host_seat"`, attachment failure fails closed via `ObserverAttachError`.

`commit_observer_attachment_to_receipt` re-checks under lock that the leaf has not closed, retired, or been superseded before writing `hostAgentExists: true` and `execution: {"kind": "paseo-agent", ...}` while preserving top-level `executionKind: "guided-curation-pipeline"`. If the leaf closed during open, it archives the just-created observer immediately, removes the refused open's journal and binding (`remove_refused_observer_artifacts`), and refuses.

`reconfirm_observer_for_repair_round` runs outside the receipt lock after canonical Reviewer BLOCK verification and before `_admit_repair_under_lock` consumes one-shot `repairTriggersHandled`: it resumes or re-confirms the same `agentId` observer (including after Paseo idle runtime cleanup) with fresh `openIntentId`-bound readiness readback. If Paseo is unreachable during a Local repair round, it sets `preserve_existing_attachment=True` on `ObserverAttachOutcome` so `apply_observer_outcome_to_receipt` preserves existing `hostAgentExists: true`, `execution` (`paseo-agent`), `journalPath`, and `observerBindingPath` while recording a warning, preventing outer observer leaks across archive routes and enabling catch-up when Paseo returns.

`preview_outer_observer_debt` inspects open outer observer debt without mutating state during archive preview, and `settle_outer_observer_seat` archives the outer observer separately from Claude `innerSeatIds` (tracking outer debt independently so step-up never double-archives) and marks the observer binding closed while preserving the append-only journal.

## Relationships

Delegates state-root journal and binding persistence to [role_pipeline_journal.py](role_pipeline_journal.py.md) (re-exporting journal helpers for CLI callers), uses `host_port()` and [paseo_bridge.mjs](paseo_bridge.mjs.md) (`agent-has-event`), and is called by [role_pipeline_dispatch.py](role_pipeline_dispatch.py.md), [role_pipeline_intake.py](role_pipeline_intake.py.md), [role_pipeline_repair.py](role_pipeline_repair.py.md), [role_pipeline_notifications.py](role_pipeline_notifications.py.md), [curate_execution.py](curate_execution.py.md), [role_retire.py](role_retire.py.md), and [role_launch_archive.py](role_launch_archive.py.md).

## Evidence

- Verifies observer workspaceId, reported cwd, canonical labels, and resumed open state before confirming attachment. [1]
- Opens or adopts the foreground observer outside locks with openIntentId-bound readback, Local Paseo-down headless fallback, and leaf-close rollback. [2]
- Re-confirms or resumes the same observer before repair admission while preserving existing attachment fields on degraded Local repair fallback. [3]
- Previews and settles outer observer archival separately from Claude innerSeatIds while preserving the append-only journal. [4]
