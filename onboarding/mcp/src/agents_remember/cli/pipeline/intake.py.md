# mcp/src/agents_remember/cli/pipeline/intake.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns zero-regex canonical code-PASS verification (`validate_canonical_code_pass_state`, `verify_code_pass_evidence`), direct-start vs held-reservation intake decisions (`determine_direct_start_intake`, `preflight_held_pipeline_intake`), held-seat opening (`open_held_pipeline_seat`), and inbound `role_message` routing (`handle_pipeline_role_message`).

## Code Commentary

- **Zero-regex canonical code-PASS predicate (`validate_canonical_code_pass_state`, `verify_code_pass_evidence`):** Contains zero regexes and no `re` import (enforced by `PROHIBITED_CLI_REGEX_MODULES`). `validate_canonical_code_pass_state` validates canonical `TaskDocument.reviewState` (`recordedRounds[-1].verdict in PASSING_VERDICTS`, `producerChecksConfirmed is True`, `not pending`, `not remainingFindingIds`, honoring legal same-round corrections and rejecting absent/withdrawn confirmation or zero-finding BLOCKs), validates optional `workerAssumptions` and `latest.assumptions` via `_validate_assumption_account`, and checks `routeReview.verdict in PASSING_VERDICTS` when `routeReview` is present. Live `candidateIdentity` comparison against the recorded round and canonical `verdictRef` file resolution are performed by `verify_code_pass_evidence` (which also populates `worker_assumptions_state`, `reviewer_assumptions_state`, `worker_assumptions`, and `reviewer_assumptions` on `CodePassEvidence` independently of `producer_list_checked`, while `_verify_reviewer_trigger_messages` verifies live Reviewer sender identity without requiring message prose to cite `verdictRef`).
- **Direct-start vs held-seat opening (`determine_direct_start_intake`, `preflight_held_pipeline_intake`, `open_held_pipeline_seat`):** Standalone-dashboard mode on Reviewer-less vacant leaves is a direct-start decision in `determine_direct_start_intake` (`:414-470`), which calls `formal_routing.require_no_formal_surface_for_task` (`:426`) to refuse formal leaves read-only with HTTP 409 before receipt creation, never a held-seat opening path. Held-seat wakes enter through `preflight_held_pipeline_intake` (`:387-411`, delegating to `formal_routing.held_preflight_refusal` after `_verify_held_trigger`) and `paseo_role_tools.py` -> `role_held_opening.py` -> `open_held_pipeline_seat` (`:520-614`, re-checking `formal_routing.refuse_held_open_if_formal` at `:532-534` and releasing the held claim before observer attach or `process_control.spawn_pipeline_worker`).
- **Non-held inbound message dispatch (`handle_pipeline_role_message`):** Handles non-held guided-pipeline messages (`:601-615`), forwarding them to `repair.handle_pipeline_completed_message` (which routes memory `PASS` to `memory_pass.py` and memory `BLOCK` to `repair.py`).

## Relationships

- **Direct callers:** `cli/paseo_role_tools.py`, `cli/role_held_opening.py`, `cli/pipeline/dispatch.py`, `cli/pipeline/repair.py`, `cli/pipeline/delivery_handoff.py`, `cli/pipeline/memory_pass.py`.
- **Tests:** `mcp/tests/test_curation_pipeline_rails.py`, `mcp/tests/test_curator_pipeline_routing.py`, `mcp/tests/test_curation_pipeline_review_repair.py`, `mcp/tests/curator_pipeline_audit_support.py`.

## Evidence


- `validate_canonical_code_pass_state` enforces the zero-regex canonical `reviewState` code-PASS predicate (verdict, `producerChecksConfirmed`, optional assumption account validation, closure, and `routeReview` when present). [1]

- `verify_code_pass_evidence` and `determine_direct_start_intake` compare live `candidateIdentity`, read canonical `workerAssumptions` and `ReviewRound.assumptions` into `CodePassEvidence` with 3-state gap visibility, or admit explicit direct-start standalone-dashboard mode without Markdown scraping. [2]

- `open_held_pipeline_seat` validates checked Reviewer evidence on held wakes, attaches the foreground observer, and spawns the detached worker via `spawn_pipeline_worker`. [3]
