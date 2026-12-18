# mcp/src/agents_remember/worktrees/direct_history_closing.py

## Governing Overview

[Governing overview](overview.md)

## Purpose

Prepares the selected owner's reviewed history closing before direct landing changes the worktree, converting any `TaskDocumentRefError` from `owner_review_fact` into `DirectLandingError` (`code="direct-landing-review-fact-unreadable"`) before writes so existing `direct_landing_execution.py` recovery handles it cleanly without editing `direct_landing.py`.

## Evidence

- `reviewed_closing` resolves `owner_review_fact` before any writes, converts `TaskDocumentRefError` into `DirectLandingError("direct-landing-review-fact-unreadable", ...)`, and returns a deferred `close_owner_history` closure. [1]
