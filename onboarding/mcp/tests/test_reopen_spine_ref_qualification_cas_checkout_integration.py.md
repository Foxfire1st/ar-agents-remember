# mcp/tests/test_reopen_spine_ref_qualification_cas_checkout_integration.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Real-Git integration regression suite proving series reopen re-cut spine closure and OID-bound rollback, `local_branch_ref` tag/branch collision qualification and OID-bound branch deletion, retained-code checkout refresh and `INV-0T84PZ` CAS failure classification, and narrow fail-closed Git hardening across worktree operations.

## Code Commentary

### Logic

Uses a module-local `_RealGitWorld` helper to construct isolated real code and external-memory Git repositories and exercise production entry points end to end:

- **Reopen re-cut spine and OID-bound rollback:** `test_c1_recut_spine_closure_later_drift_and_deterministic_tombstone` proves that reopening a cleaned atomic series after source advancement advances the contract's base commits, appends one deterministic `reopen-recut` `sync_log` entry (never inventing sync for `reconstructed` legs), passes `terminal_cleanup_contract_authority` as `reopen-reset` while refusing tampered OIDs, and keeps `landed_chain_refusal(..., require_all=True)` green after later source drift and a second leaf landing. `test_c1_recut_and_reconstructed_oid_bound_rollback` (parametrized across `re-cut` and `reconstructed`) proves OID-bound rollback removes only the created OID and preserves a concurrently moved branch with return code 2.
- **Ref qualification and OID-bound branch deletion:** `test_c2_colliding_tags_cannot_spoof_retirement_landing_worktree_or_abandon` proves colliding tags named after work or source branches cannot spoof `delete_branch_if_merged_into`, `record_landing_result`, `ensure_worktree`, `_commit_missing_from_source`, `pr_landed_standalone_blockers`, or `abandon_result`. `test_c2_oid_bound_branch_delete_refuses_concurrent_move_and_checked_out` proves `delete_local_branch_at_oid` refuses concurrent tip movement and checked-out worktrees.
- **Retained-code checkout refresh and CAS refusal classification:** `test_c3_memory_cas_race_refreshes_code_checkout_and_preserves_unrelated_edit` proves a memory CAS race retains the landed `code` ref (no reverse-CAS), leaves the owned code checkout clean at the landed commit, preserves unrelated edits with `codeCheckoutRefreshed=False`, and surfaces `codeRefLanded`. `test_c3_hook_refusal_surfaces_git_refusal_without_claiming_moved` proves a refusing hook surfaces `state="integration-ref-update-refused"`, `failureKind="git-refusal"`, and verbatim Git stderr without claiming branch movement.
- **Narrow Git hardening:** `test_c4a_unreadable_git_repo_and_objects_fail_closed`, `test_c4b_show_untracked_files_no_still_detects_untracked_and_preserves_memory_exclusion`, `test_c4c_unrecorded_checks_both_origin_source_and_origin_default`, `test_c4d_bypass_to_main_sprint_pr_finalize_and_carryover_parity`, and `test_c4e_uncleaned_standalone_pr_master_reopens_and_propagates_preview_failure` cover fail-closed rc-128 handling, `--untracked-files=all`, dual upstream candidate checks, bypass-to-`main` PR finalize/carryover parity, and uncleaned standalone PR master reopen admission.

### Invariants And Boundaries

- Registered in `mcp/tests/test-evidence-lanes.toml` (`integration`) and derived in `mcp/tests/evidence-lifecycle.toml` (`_user_settings_guard.py` and portable Node `package-lock.json` consumer rows); module registration selects evidence and does not certify execution.

## Evidence

- The integration suite exercises real-Git regressions for series reopen re-cut spine closure, OID-bound rollback, `local_branch_ref` ref qualification, OID-bound branch deletion, retained-code checkout refresh, CAS refusal classification, fail-closed Git probes, `--untracked-files=all`, dual upstream unrecorded checks, bypass-to-`main` PR finalize/carryover parity, and uncleaned standalone PR master reopen. [1]



- The module is registered in the integration evidence lane and in the settings-guard and Node-lockfile exact consumer lists of the lifecycle catalog. The consumer row text now occurs more than once in that catalog, so the membership is cited against the whole catalog file rather than one ambiguous line. [2]

