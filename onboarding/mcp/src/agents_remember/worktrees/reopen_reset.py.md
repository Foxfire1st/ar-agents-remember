# mcp/src/agents_remember/worktrees/reopen_reset.py

## Governing Overview

[mcp/src/agents_remember/worktrees/overview.md](overview.md)

## Purpose

Reset support for a reopened worktree.

## Code Commentary

The owner restores a reopened worktree's candidate state from its recorded base so a reopened attempt starts from a known tree, and `_reopened_contract` resets `stale_entries=()` so prior-generation debt never carries into a reopened contract.

## Evidence

- The file realizes its current contract at the corrected candidate, resetting `stale_entries=()` in `_reopened_contract`. [1]
