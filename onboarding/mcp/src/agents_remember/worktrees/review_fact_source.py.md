# mcp/src/agents_remember/worktrees/review_fact_source.py

## Governing Overview

[Governing overview](overview.md)

## Purpose

Selects the exact passed memory review fact for closeout and direct landing, mapping `verdictRef` to `notes/reports/<rel>` through `collected_verdict_ref` when the bound contract proves the relative path, while failing closed on invalid, ambiguous, outside-root, or vanishing task documents instead of silently returning `None`.

## Code Commentary

- `owner_review_fact` resolves the owner's document through `TaskDocumentTopology.ref_for_id` and returns `None` **only** when `TaskDocumentRefError.status == "task-document-not-found"` (completed zero-match search). Every other `TaskDocumentRefError` (`task-document-invalid`, `task-document-id-ambiguous`, `task-document-outside-root`, `task-document-vanished`) propagates.
- `_review_fact` propagates a second-read `FileNotFoundError` from `read_task_doc(leaf_json)` as `TaskDocumentRefError("task-document-vanished", ...)` and other `(OSError, ValueError)` failures as `TaskDocumentRefError("task-document-invalid", ...)` rather than swallowing them into `None`. When the passed memory `ReviewRound` carries `formalReplay`, `_review_fact` serializes and includes `formalReplay` in the durable `ReviewFact` (omitted when `None` so older review facts stay byte-identical).

## Evidence

- The last recorded memory round must be a pass with a usable reference and the exact pre-closeout memory tree. [1]

- `_review_fact` fails closed on second-read disappearance (`task-document-vanished`) or read/parse failure (`task-document-invalid`), maps usable `verdictRef` through `collected_verdict_ref`, preserves recorded attribution, and carries `round_.formalReplay` onto `ReviewFact` when present. [2]

- `owner_review_fact` returns `None` solely on `task-document-not-found`, propagates all other `TaskDocumentRefError` failures, and forwards `worktree_group` and `task_root` into `_review_fact` for both closeout and direct landing. [3]
