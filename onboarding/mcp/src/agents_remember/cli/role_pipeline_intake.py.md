# mcp/src/agents_remember/cli/role_pipeline_intake.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Enforces checked Reviewer code-PASS intake and explicit standalone-dashboard disclosure before guided curation mutates memory, opens held pipeline seats under the closing fence, delivers completed memory candidates directly to Reviewer, and verifies canonical `memoryReviewState` PASS notices.

## Code Commentary

`verify_code_pass_evidence` validates the leaf's actual code `reviewState` (`pending=False`, empty `remainingFindingIds`, latest round `kind == "code"` with `findingsRemain is False`, non-empty `verdictRef` and `candidateIdentity`), matches `candidate_identity_for_review`, verifies the latest `Round N` section of the resolved `verdictRef` file (`_latest_round_section`) explicitly declares PASS (rejecting same-round BLOCK even with zero finding IDs), and requires producer-list/`handoff-check` confirmation (plus live Reviewer sender match on held-seat wake). `determine_direct_start_intake` tags Reviewer-less Dashboard starts as `standalone-dashboard` while enforcing checked code PASS whenever a Reviewer seat exists or a parent started the seat. `preflight_held_pipeline_intake` and `open_held_pipeline_seat` refuse premature/non-Reviewer wakes before filing, check `_leaf_is_closing` under `open_held_store`, publish the detached seat idempotently to `role-agents.json` via `publish_receipt_role_agent` on `starting` and `running` transitions, stamp `apply_observed_pipeline_choices` under lock on `_spawn_opened_pipeline`, unpublish via `unpublish_receipt_role_agent` on `spawn_failed`, and settle trigger messages as `delivered-as-trigger`. `deliver_candidate_to_reviewer` reuses the shared `pipeline_receipt_environment` helper to bind the Curator sender environment, sends completed candidates directly to the leaf's live Reviewer (surfacing `pendingDelivery` and `resolve_live_manager_id` on absence/failure), and `handle_pipeline_role_message` delegates completed-seat Reviewer PASS and sealed BLOCK notices to `role_pipeline_repair.handle_pipeline_completed_message`.

## Relationships

Called by [role_pipeline_dispatch.py](role_pipeline_dispatch.py.md), [role_held_opening.py](role_held_opening.py.md), [paseo_role_tools.py](paseo_role_tools.py.md), and [curate_execution.py](curate_execution.py.md). Reads `candidate_identity_for_review` from `application/task_docs/task_doc_route_review.py` and `worktree_candidate_tree` from `worktrees/modules/git.py`.

## Evidence

- Verifies code `reviewState` closure, live `candidateIdentity`, explicit PASS verdict file, and producer-list confirmation for direct starts, held preflight, and `standalone-dashboard` classification. [1]

- Opens held pipeline seats under the held-store closing fence, delivers completed candidates to live Reviewer with `pendingDelivery`/live-Manager fallback, and verifies canonical `memoryReviewState` PASS messages once. [2]
