# mcp/src/agents_remember/worktrees/review/directives.py

## Governing Overview

[worktrees overview](../overview.md)

## Purpose

Performs fail-closed grammar and Git `candidateTree` validation of Reviewer-to-Curator `RepairDirective` items on newly submitted blocking memory review findings.

## Code Commentary

- `validate_memory_block_directives` requires every supplied finding to carry non-empty `directives`, validates every directive's target syntax before reading Git, requires an explicit `candidate_tree` and `memory_root`, and verifies `git cat-file -t <candidateTree> == "tree"` (rejecting commit, blob, and tag OIDs) via `_load_tree`.
- Action grammars enforced in `_check_grammar`: `edit_card`/`delete_card`/`revise_note` require repo-normalized `onboarding/**/*.md` paths without traversal or outer slashes; `update_record` requires canonical `INV`/`FAM`/`DPD`/`DEC`/`WKN`/`ASM`/`CST`/`PPK`/`FCL` Crockford IDs; `rejudge_invariant` requires canonical `INV-*` IDs; `update_history` requires a canonical `ROW-*` ID or a non-empty `onboarding:`, `hunk:`, `file:`, `reconsider:`, or `planned:` subject; `refresh_route_index` accepts `*` or `onboarding/**/overview.index.json`.
- `_check_tree` batches blob reads once per call via `read_git_blobs_bytes`, verifies `delete_card` and `revise_note` card existence, caches parsed sidecar `references` per sidecar path so repeated `revise_note` directives on one card decode its JSON once, verifies every `refNumber` exists in `<card>.json["references"]`, and verifies `ROW-*` IDs exist in candidate `knowledge/history/*.json` files (excluding `converted-reviews`).
- All refusals raise typed `DirectiveValidationError`.

## Relationships

Invoked by `worktrees/review_history.py::record_task_review` on newly submitted blocking memory baseline findings and memory amendments. Uses `models/curation_pipeline/contracts.py::RepairDirective`, `tasks/route_review.py`, `errors.py::DirectiveValidationError`, and `kernel/git_command.py`.

## Evidence

- `validate_memory_block_directives` requires non-empty directives per finding, checks all seven action grammars, loads an exact Git tree object, and verifies referenced targets fail-closed. [1]
- `_check_tree` batches Git blob reads, caches parsed sidecar references per card, and validates `delete_card`, `revise_note` reference keys, and candidate `ROW-*` history rows. [2]
