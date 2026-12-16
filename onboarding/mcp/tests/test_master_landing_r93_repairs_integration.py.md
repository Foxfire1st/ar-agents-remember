# mcp/tests/test_master_landing_r93_repairs_integration.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Integration test module (`integration` lane) proving route-level crossing enforcement, `inheritedOpenHistory` surfacing on landing payloads, refusal overflow/large-detail delivery, post-fetch `worktree_sync` unrecorded-landing enforcement, clean final debt clearing, and checkpoint merge crash/promotion/attestation edge cases over real Git repositories.

## Code Commentary

- `test_r3_integrate_checkpoint_refusal_delivery_and_large_validator_detail` verifies inline `detail`, `summary`, `code="knowledge-gate-refused"`, and `ruleTotals` on `worktree_integrate` and `worktree_checkpoint_landing` plus >8,192-char validator `fullDetail` persistence without Pydantic `ValidationError`.
- `test_r4_sync_post_fetch_refuses_newly_fetched_unrecorded_completed_master` proves `_sync_live` re-checks `unrecorded_landing_refusal` after `fetch_source_upstreams` updates `origin/<default>`.
- `test_r4_clean_final_landing_clears_stale_sidecar_and_prevents_phantom_debt` verifies clean final landings unlink stale `.ar-sidecars/post-landing-debt.json` (and legacy copies), clear `contract.stale_entries`, omit `postLandingDebt` from `MasterRetirementProof`, and never stage final debt on `checkpoint=True`.
- `test_r4_checkpoint_merge_crash_same_pair_promotion_and_symbolic_ref_rejection` covers pre-publication `.ar-sidecars/partial-landings.json` staging on merge-commit crashes, same-pair `checkpointed -> completed` promotion once final-completed, and rejection of symbolic refs in pre-PR attestations.
- `test_r1_parked_sync_knowledge_write_and_two_parent_merge_close`, `test_r1_fail_closed_kic_leaf_closeout_direct_and_checkpoint_routes`, and `test_r2_corrupt_history_excluded_and_inherited_open_surfaces_on_landings` exercise real parked `.sync/memory` `knowledge_write`, 2-parent merge `continue_side_merge`, fail-closed `knowledge_integrity_check_payload`, leaf closeout/direct/checkpoint R1 routes, corrupt-JSON exclusion (`is_open_history`), and `inheritedOpenHistory` on `integrate_result` / `record_landing_result` payloads.
- `test_r96_master_sync_leaf_closeout_review_bound_and_finalize_pass` exercises end-to-end master `worktree_sync` (persisting `.ar-sidecars/sync-stale-entries.json`) followed by leaf closeout with bound `review` fact and `lifecycle_finalize_task` PASS.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`integration`) and `mcp/tests/evidence-lifecycle.toml`; pairs with `test_master_landing_retirement_r93_integration.py` and `test_landing_debt_and_crossing_unit.py`.

## Evidence

- The module provides eight Git-backed integration proofs covering refusal delivery, post-fetch unrecorded-landing enforcement, clean debt clearing, checkpoint crash/promotion, parked-sync and commit-route crossing checks, `inheritedOpenHistory` landing payloads, and end-to-end `.ar-sidecars/` sync/closeout/finalize review-fact binding. [1]
