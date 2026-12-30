# mcp/src/agents_remember/worktrees/reopen_reset.py

## Governing Overview

[mcp/src/agents_remember/worktrees/overview.md](overview.md)

## Purpose

Reset support for a reopened worktree.

## Code Commentary

The owner restores a reopened worktree's candidate state from its recorded base so a reopened attempt starts from a known tree, and `_reopened_contract` resets `stale_entries=()` so prior-generation debt never carries into a reopened contract.

For series reopens whose retired branch was re-cut onto an advanced source tip, `_series_recut_reopened_contract` advances `code_base_commit` and/or `memory_base_commit` and appends one deterministic `reopen-recut` `sync_log` step (`codeBaseFrom`/`To`, `memoryBaseFrom`/`To`, `code`/`memory`, `codeHeadTo`/`memoryHeadTo`, with no wall-clock timestamp) for re-cut legs only — never inventing sync for reconstructed or retained legs. `_is_sanctioned_reopen_reset` preserves the zero-Git-I/O exact equality fast path against `_reopened_contract(archived)` for leaf and non-advancing reopens, and verifies advanced series re-cut tombstones via `_recut_reset_changes` exact structural equality plus `_verify_recut_leg_ancestry` immutable archived-landing-to-new-base commit ancestry (reading no live refs and failing closed on Git errors).

## Evidence

- The file realizes its current contract at the corrected candidate, resetting `stale_entries=()` in `_reopened_contract`, building deterministic re-cut base/`sync_log` tombstones in `_series_recut_reopened_contract`, and verifying sanctioned reopen resets in `_is_sanctioned_reopen_reset`. [1]
