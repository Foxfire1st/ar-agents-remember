# mcp/src/agents_remember/cli/role_pipeline_intake.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Enforces checked Reviewer code-PASS intake and explicit standalone-dashboard disclosure before guided curation mutates memory, opens held pipeline seats under the closing fence, delivers completed memory candidates directly to Reviewer, and verifies canonical `memoryReviewState` PASS notices.

## Code Commentary

`verify_code_pass_evidence` validates the leaf's actual code `reviewState` (`pending=False`, empty `remainingFindingIds`, latest round `kind == "code"` with `findingsRemain is False`, non-empty `verdictRef` and `candidateIdentity`), matches `candidate_identity_for_review`, verifies the latest `Round N` section of the resolved `verdictRef` file (`_latest_round_section`) explicitly declares PASS (rejecting same-round BLOCK even with zero finding IDs), and requires producer-list/`handoff-check` confirmation (plus live Reviewer sender match on held-seat wake). `determine_direct_start_intake` tags Reviewer-less Dashboard starts as `standalone-dashboard` while enforcing checked code PASS whenever a Reviewer seat exists or a parent started the seat. `preflight_held_pipeline_intake` and `open_held_pipeline_seat` refuse premature/non-Reviewer wakes before filing, check `_leaf_is_closing` under `open_held_store`, publish the detached seat idempotently to `role-agents.json` via `publish_receipt_role_agent` on `starting` and `running` transitions, register the recovery path via `register_pipeline_recovery_path`, validate live held/starting occupancy via `same_live_pipeline_execution` + `pipelineProcess is None`, stamp `apply_observed_pipeline_choices` under lock on `_spawn_opened_pipeline`, delegate `spawn_failed` settlement, unpublish, and failure notification to `commit_and_notify_spawn_failure`, and settle trigger messages as `delivered-as-trigger`. `resolve_live_manager_id` delegates to `role_pipeline_notifications.resolve_live_manager_recipient`. `CandidateArtifacts` carries optional `message_id`; `deliver_candidate_to_reviewer` delegates to `deliver_candidate_artifacts_to_reviewer`, which reuses `pipeline_receipt_environment` to bind the Curator sender env, returns `deliveryState="not-applicable"` for standalone receipts without a Reviewer (`is_standalone_pipeline_receipt`), passes `message_id=artifacts.message_id` to `send_role_message`, records `deliveryState="uncertain"` on transport exceptions, and classifies `status == "permission-pending"` or `heldReason == "permission-pending"` distinctly from `"queued"` in `_interpret_delivery_answer`. `handle_pipeline_role_message` delegates completed-seat Reviewer PASS and sealed BLOCK notices to `role_pipeline_repair.handle_pipeline_completed_message`.

## Relationships

Called by [role_pipeline_dispatch.py](role_pipeline_dispatch.py.md), [role_held_opening.py](role_held_opening.py.md), [paseo_role_tools.py](paseo_role_tools.py.md), [curate_execution.py](curate_execution.py.md), and [role_pipeline_notifications.py](role_pipeline_notifications.py.md). Delegates foreground observer attachment and journal emission to [role_pipeline_chat.py](role_pipeline_chat.py.md), and Manager lookup, spawn-failure settlement, and standalone classification to [role_pipeline_notifications.py](role_pipeline_notifications.py.md). Reads `candidate_identity_for_review` from `application/task_docs/task_doc_route_review.py` and `worktree_candidate_tree` from `worktrees/modules/git.py`.

## Evidence

- Verifies code `reviewState` closure, live `candidateIdentity`, explicit PASS verdict file, and producer-list confirmation for direct starts, held preflight, and `standalone-dashboard` classification. [1]


- Opens held pipeline seats under the held-store closing fence, attaches the foreground `ar-curator-observer` before spawning while preserving `execution.kind='paseo-agent'` during PID publication (`_spawn_opened_pipeline`) and open return (reverting to `held` on `ObserverAttachError`), emits `message_received` journal rows, delivers completed candidates to live Reviewer with stable `message_id`, and verifies canonical `memoryReviewState` PASS messages once. [2]
