# mcp/tests/test_master_landing_retirement_r93_integration.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

End-to-end integration test module (`integration` lane) proving Day-0 crossing enforcement, base-unchanged foreign open history exclusion, rule-grouped refusal log round-trips, post-merge mixed debt staging and crash recovery, pre-PR attestation verification, final-vs-standing master unrecorded-landing policy, leaf hard-refusal preservation, and standalone/sprint `retire_master` `postLandingDebt` carryover over real Git repositories.

## Code Commentary

- `test_r1_routes_fast_forward_parked_sync_and_no_base_kic` proves fast-forward open-crossing refusal, parked `.sync/memory` journal-owned exemption vs unrelated open crossing, and no-base KIC Day-0 refusal.
- `test_r2_base_unchanged_foreign_open_history_excluded_and_surfaced` proves base-unchanged foreign `closed: false` files are excluded from rule-5 refusal and surfaced in `inheritedOpenHistory` while modified foreign open history remains refused.
- `test_r4_post_merge_mixed_debt_and_pre_pr_attestation` and `test_r4_post_merge_crash_recovery_on_both_sides_of_landing_record` verify dual reachability, `STALE_AT_LANDING` + `DEPENDENTS_STALE` staging with `verify_pre_pr_attestation` (`passed` vs `bypassed`, rejecting first-parent base spoofing), and interruption recovery on both sides of `record_landed_integration`.
- `test_r4_retire_master_carries_post_landing_debt_standalone_and_sprint` proves `postLandingDebt` survives into `MasterRetirementProof`, preview/apply/retry answers, and archived reports without forging debt on clean retirements.
- `test_r3_non_silent_rule_grouped_refusal_and_log_round_trip`, `test_r4_final_master_unrecorded_landing_policy`, `test_r4_standing_master_partial_releases_and_checkpoint_ack`, and `test_r4_leaf_record_landing_still_hard_refuses_stale_entries` prove durable full findings logging, final-vs-standing master enforcement (including leaf integration refusal and repeatable standing-master partial releases), and unchanged leaf hard refusal.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`integration`) and `mcp/tests/evidence-lifecycle.toml`; pairs with `test_landing_debt_and_crossing_unit.py` and `test_master_landing_r93_repairs_integration.py`.

## Evidence


- The module covers end-to-end Git integration proofs for crossing routes, `inheritedOpenHistory`, post-merge mixed debt and crash recovery, `retire_master` `postLandingDebt` carryover, rule-grouped log round-trips, final-vs-standing master unrecorded-landing policy, and leaf hard-refusal preservation. [1]
