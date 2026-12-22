# mcp/src/agents_remember/cli/pipeline/memory_pass.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns zero-regex canonical memory-review PASS verification and one-shot acknowledgement (`verify_memory_pass_round`, `acknowledge_memory_pass`), live completed-Reviewer sender checks (`require_completed_reviewer_sender`), and candidate/live memory tree matching (`live_memory_tree_for_receipt`, `verify_memory_tree_match`).

## Code Commentary

- **Zero-regex canonical memory PASS (`verify_memory_pass_round`, `acknowledge_memory_pass`):** Contains zero regexes and no `re` import (enforced by `PROHIBITED_CLI_REGEX_MODULES`). Authenticates live Reviewer sender, canonical `memoryReviewState` (`verdict in ('pass', 'pass-with-notes')`, `not pending`, `not remainingFindingIds`, honoring legal same-round corrections), and exact candidate plus live memory tree SHA match; records one-shot acknowledgement via `PipelineSeatStore` and appends to the canonical report while leaving closeout-ready reporting strictly to Reviewer.
- **Shared tree/sender guards (`require_completed_reviewer_sender`, `verify_memory_tree_match`):** Shared with `cli/pipeline/repair.py` for memory BLOCK authentication.

## Relationships

- **Callers:** `cli/pipeline/repair.py`.
- **Tests:** `mcp/tests/test_curation_pipeline_rails.py`, `mcp/tests/test_curator_pipeline_routing.py`, `mcp/tests/test_curation_pipeline_review_repair.py`.

## Evidence

- `verify_memory_pass_round` authenticates canonical `memoryReviewState` PASS rounds against exact candidate and live memory trees with zero regexes. [1]
- `acknowledge_memory_pass` consumes verified memory PASS once through `PipelineSeatStore` and appends to the report without claiming closeout-ready. [2]
