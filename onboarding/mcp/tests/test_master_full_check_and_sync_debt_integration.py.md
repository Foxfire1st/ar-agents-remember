# mcp/tests/test_master_full_check_and_sync_debt_integration.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Integration test module (`integration` lane) proving pure read-only standalone pull-request `worktree_integrate(dry_run=True)` previews, isolated-clone Dagger full-check attestation production with certifying manifest retention and real `git push` code/memory hook enforcement, production `leaf_worklist` propagation and pruning of sync-staled `RLZ-*`/`PRF-*` debt, and real-Git `sync-source-unpushed` refusal across ahead and diverged default branches.

## Code Commentary

- `test_r2_pre_pr_master_preview_pure_read_only_toggle_off_and_on` sets up a real standalone pull-request series, verifies zero file writes and zero `git fetch` during `worktree_integrate(dry_run=True)`, confirms `MIK-R09` stays enforced when `masterFullCheck=False`, separates `final` vs `checkpoint` release intents (including active-leaf refusal), and requires a matching full attestation when `masterFullCheck=True`.
- `test_r3_producer_isolated_clone_memory_cap_retention_and_push_hooks` exercises `cli.master_full_check` isolated-clone Dagger production with `memoryCapBytes` and certifying manifest retention, real code `.githooks/pre-push` and provisioned external-memory pre-push hook enforcement with admitted profile and profile-drift refusal, `checkpoint`-vs-`final` separation, and leaf-branch exemption.
- `test_r4_sync_rlz_prf_debt_propagation_and_followup_leaf_worklist` drives a real converted-memory `worktree_sync` that stales `RLZ-*`/`PRF-*` entries, verifies `sync-stale-entries.json` persistence and `memoryRepairDebt` output, runs production `leaf_worklist` on a follow-up leaf contract to prove ancestry-bound `stale_entry_paths_for_leaf` propagation, and confirms pruning once repaired.
- `test_r5_unpushed_default_branch_sync_guard_real_git` exercises real Git repositories with code-only ahead, memory-only ahead, 1-ahead/1-behind diverged default branches, and no-upstream repositories across both contract-line and `repository-default` syncs to confirm pre-mutation `sync-source-unpushed` refusal.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`integration`) and `mcp/tests/evidence-lifecycle.toml`; pairs with `test_master_full_check_and_sync_debt_unit.py` and proves `INV-ERVK94`, `INV-DRZP78`, `INV-HWDFV1`, and `INV-62HJRB`.

## Evidence

- `test_r2_pre_pr_master_preview_pure_read_only_toggle_off_and_on` proves zero-write/zero-fetch standalone PR previews, `MIK-R09` enforcement when disabled, `final`-vs-`checkpoint` separation, and full-attestation gating when enabled. [1]
- `test_r3_producer_isolated_clone_memory_cap_retention_and_push_hooks` proves isolated-clone Dagger full-check production with `memoryCapBytes` and manifest retention, real code and memory pre-push hooks, profile-drift refusal, and leaf-branch exemption. [2]
- `test_r4_sync_rlz_prf_debt_propagation_and_followup_leaf_worklist` proves real `worktree_sync` sidecar persistence, `memoryRepairDebt` reporting, production `leaf_worklist` propagation via `stale_entry_paths_for_leaf`, and pruning once repaired. [3]
- `test_r5_unpushed_default_branch_sync_guard_real_git` proves real-Git code-only ahead, memory-only ahead, and 1-ahead/1-behind diverged default branches refuse sync before mutation while no-upstream repos stay allowed. [4]
