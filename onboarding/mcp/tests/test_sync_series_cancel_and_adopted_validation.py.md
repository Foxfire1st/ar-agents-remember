# mcp/tests/test_sync_series_cancel_and_adopted_validation.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Real-Git integration regression suite proving narrowed B1 incomplete-series summary reporting (preserving `INV-STH8F0`), B2 atomic-series cancel release and fail-closed permanent-leaf missing checkout behavior, and B3 committed adopted-merge validation across memory and runnable-hook code legs.

## Code Commentary

- B1 (`test_b1_incomplete_series_result_names_exact_lagging_legs`): proves `_incomplete_series_result` accurately names code-only, memory-only, and both lagging legs while leaving `INV-STH8F0` `repository-default` contract bases unchanged and omitting `sync_source` from follow-up `nextArgs`.
- B2 (`test_b2_*`): proves `worktree_sync(resolution_action="cancel")` releases `reconciling -> vacant` after preflight refusal with absent temporary `.sync/*` checkouts and after a prior `sync-already-completed` generation without rollback, refuses release on active pins or wrong owner, and fails closed with `SyncGitProofError` on missing permanent leaf checkouts or unreadable stash lists.
- B3 (`test_b3_*`): proves manual `git commit --no-verify` with `crossing-conflict` markers, tracked `memory.md`, or unverified runnable-hook code commits is refused on resume/continue while preserving `validationRefusal`, and confirms genuine crash adoption of valid memory, stamped code, and hookless code commits still succeeds cleanly.

## Evidence

- B1 real-Git test verifies exact lagging-leg naming and `INV-STH8F0` two-pass `repository-default` preservation. [1]
- B2 real-Git tests verify reconciling-to-vacant release on absent `.sync/*` and prior completed generations, refusal on active pins or wrong owner, and fail-closed missing permanent checkouts. [2]
- B3 real-Git tests verify adopted-merge validation refuses invalid/crossing/tracked-ledger memory commits and unverified runnable-hook code commits while admitting valid crash recovery and hookless repos. [3]
