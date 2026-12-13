# mcp/src/agents_remember/cli/role_launch_outcome.py

## Purpose

Publish host launch results while preserving recoverable empty step-up seats.

## Governing Overview

[MCP package overview](../../../overview.md)

## Current Contract

Created results publish execution/applied choices and any observed workspace preparation, after `_apply_confirmation_fields` records `bindingConfirmation` and (when `switch_agent=True`) any retried `agentId`/`applied_to_agent` fields from `effective_launch_call` onto the receipt. `_created_outcome` commits via `role_held_migration.commit_retried_launch_migration(old_ref, receipt)` so `start-unfinished` rows in `<old_id>.json` migrate receipt-first to `<new_id>.json` (appending `MigrationPostWork` to the optional `post_work` list for unlocked execution in `role_launch_receipts._run_prepared_launch`). Held creation retains `replayRequest` (using `effective_call`) when no prompt was sent; ordinary running creation drops it. Host warnings and observed choice metadata remain separate from AR acceptance. On a created running Leaf, Reviewer or Curator seat, `publish_launch_outcome` asks `second_copy_loaded(receipt)` whether the launch may also load the user's registered AR server and appends `SECOND_COPY_WARNING`; the warning advises removal and never refuses the start.

A refused launch preserves `old_ref` store ownership (`switch_agent=False`) and records lost-agent or unsettled-predecessor archival debt: `_settle_refused_retry_debt` folds any unsettled `pendingRetryAgentId` into the 2-target archive ceiling alongside existing predecessor debt, sets `hostAgentExists` whenever owed debt remains, clears folded retry fields, and settles via `old_ref`. An empty step-up may retain its saved call when the predecessor settled and the refusal reports no lost agent and is not `BINDING_CONFIRMATION_FAILED_CODE`. A `BINDING_CONFIRMATION_FAILED_CODE` refusal with no lost agent surfaces the confirmation refusal detail directly and drops `replayRequest`. A missing recorded native Antigravity agent settles the refusal and drops `replayRequest`, including for an empty step-up.

Unanswered outcomes (`no-answer` at `create_unopened` or `open_confirmed`) remain unknown with HTTP 202 and preserve `agentId=old_id` and `<old_id>.json` ownership while recording `pendingRetryAgentId` + `pendingRetry` alongside the retried `replayRequest` when `effective_launch_call` carries a retried agent ID (never fabricating `bindingConfirmation`). Ordinary rejected creation returns HTTP 502. A saved native Antigravity launch whose recorded agent is absent returns HTTP 409 with ACP guidance and hostAgentExists=false. The receipt owner delegates publication here and performs task-decision reconciliation and unlocked migration post-work outside this projection.

## Evidence

- Test source checks rejected empty seat and successful same-ID retry. [4]

- `_created_outcome` and `publish_launch_outcome` commit retried ordinary launches via `commit_retried_launch_migration` and preserve `old_ref` ownership plus `pendingRetryAgentId` on `no-answer` outcomes. [1]
- `_refused_outcome` and `_settle_refused_retry_debt` preserve original store ownership, fold unsettled retry debt within the 2-target archive ceiling, retain eligible settled empty step-ups, and close absent native Antigravity agents with HTTP 409. [2]
- The receipt owner records the task step-up decision before running the saved call, reconciles pending ordinary retries, and runs decision reconciliation and migration post-work after publishing the host outcome. [3]
