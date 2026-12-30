# mcp/src/agents_remember/worktrees/modules/quality/master_full_check.py

## Governing Overview

[Worktree modules overview](../overview.md)

## Purpose

Owns the pure read-only pre-PR master preview (`worktree_integrate` `dry_run=True` on standalone `pull-request` series), local closed-series `masterFullCheck` gating, isolated-clone Dagger full-mode attestation production, and mechanical `pre-push` target verification.

## Code Commentary

- **Intent and pair resolution:** `resolve_release_intent` derives `"final"` (every canonical non-abandoned leaf `Completed`) vs `"checkpoint"` (open backlog leaves remain) identically across preview, producer, and push hooks. `active_unintegrated_leaf_enclosures`, `dirty_series_worktrees` (which passes explicit `--untracked-files=all` to `git status --porcelain` while preserving the `memory.md` exclusion so `status.showUntrackedFiles=no` cannot hide untracked files), and `resolve_master_pair` check clean state and exact local/remote-tracking tips read-only with zero `git fetch`.
- **Standalone PR preview (`pre_pr_master_preview`):** Routed from `integrate.py:integrate_result` via `should_route_standalone_pr_preview` only for authorized standalone `pull-request` series `dry_run=True` calls (never authorizing `dry_run=False`). Always enforces `MIK-R09` (`landed_chain_refusal(require_all=master_end, checkpoint=(pair.release_intent == "checkpoint"))` + `landing_gate_verdict(LandingGateRequest(..., master_end=master_end, ...))`) regardless of toggle; when `masterFullCheck` is `False`, reports `masterFullCheck: {"enabled": False, "state": "disabled"}`; when `True`, verifies `certificationProfile` admission first (`master-full-check-unconfigured`) and validates a matching outside-scratch attestation read-only (`master-full-check-not-attested` on absence/drift, naming `producer_command_for`).
- **Local closed-series gate (`local_series_master_full_check_gate`):** Enforces the same toggle on non-checkpoint local series integrations; reports disabled state on `dry_run=True` (and returns `None` on `dry_run=False` to preserve `INV-F029P2` baseline parity), strips `prePrPreview` via `_without_pre_pr_flag`, stops immediately on `master-full-check-unconfigured`, and converts producer/Dagger errors into `master-full-check-failed` inside `_produce_local_series_attestation`.
- **Isolated producer (`produce_master_full_check` & `_run_isolated_dagger_full_check`):** Runs `MIK-R09` first, then when `masterFullCheck=True` clones `codeCommit` into a fresh temporary clone with private Git and report roots, invokes `run_strict_code_quality_gate` with `QualityGatePlan(mode="full", memory_cap_bytes=settings.quality_gate.memory_cap_bytes)` (zero host fallback), retains verified certifying manifests under `outside_scratch.root/master-full-check/` before `finally:` cleanup, and writes the attestation atomically.
- **Push verification (`verify_master_push_target` & `_resolve_push_profile_expectation`):** Matches pushed `refs/heads/ar/*` code or memory commits against live series contracts and paired local branch tips (leaving leaf branches untouched), fails closed with `master-full-check-unconfigured` when `masterFullCheck=True` lacks an admitted repo profile, and requires a verified matching attestation (`mode="full"` when enabled; `MIK-R09` always required).

## Invariants And Boundaries

- Zero writes and zero `git fetch` in `pre_pr_master_preview` and `verify_master_push_target`.
- Strictly Dagger-only for `mode="full"` with zero non-Dagger host fallback; a `checkpoint` attestation never satisfies a `final` release.

## Evidence

- `pre_pr_master_preview` runs the pure read-only standalone PR gate separating `final` vs `checkpoint`, enforcing `MIK-R09` and `masterFullCheck` attestation. [1]
- `_run_isolated_dagger_full_check` forwards `settings.quality_gate.memory_cap_bytes` into `QualityGatePlan(mode="full")` inside an isolated clone and retains certifying artifacts before cleanup. [2]
- `produce_master_full_check` runs `MIK-R09`, optional isolated Dagger certification, and atomic attestation persistence. [3]
- `local_series_master_full_check_gate` enforces `masterFullCheck` on local closed series integrations while preserving disabled-mode parity and stripping `prePrPreview`. [4]
- `_resolve_push_profile_expectation` and `verify_master_push_target` fail closed without an admitted profile and verify paired branch tips and attestations. [5]

- `_run_master_mik_r09` threads explicit `checkpoint=(pair.release_intent == "checkpoint")` into `landed_chain_refusal` alongside `require_all=master_end`. [6]

- `dirty_series_worktrees` passes `--untracked-files=all` to `git status --porcelain` while keeping the `memory.md` cache exclusion so `status.showUntrackedFiles=no` cannot hide dirty untracked files. [7]
