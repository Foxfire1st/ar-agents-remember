# mcp/src/agents_remember/application/curation_pipeline/apply.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Executes Stage 1 `CardApplyPlan` disk mutations, Stage 1 card-failure/diff helpers, and low-level card/sidecar file operations inside scratch `memory_root` (while Stage 0 `R80.7` overview relocation calls `write_card_markdown`, `citation_fix` has its own write path, and `MemoryTransaction` protects live memory), rolling back `create`/`update` pairs individually via `restore_card_pair_bytes` on specified errors or new unresolved targets while delegating disk note immutability to `card_authoring.revise_reference_note` and shielding pending note-revised reference numbers via `card_authoring.protected_note_refs`.

## Code Commentary

`apply_card_plan` returns early on `unchanged` or unchanged plans. When `plan.note_only` is set, it rejects any action other than `update` as well as any `rendered_markdown`, `add_citations`, or `withdraw_refs` up front. For `action == "delete"`, `apply_card_plan` calls `delete_card_pair` directly before snapshotting or entering the rollback `try` block; `delete_card_pair` unlinks the card `.md` and `.json` sequentially in scratch (so a second unlink error leaves the first file deleted in scratch, while live memory remains protected by `MemoryTransaction`). For `create` and `update`, `apply_card_plan` snapshots the existing `(markdown, sidecar)` byte pair (`read_card_pair_bytes`) and unresolved target set (`sidecar_unresolved_targets`) before `_run_card_writes` writes markdown (`write_card_markdown`), compiles `add_citations`/`withdraw_refs` through `card_authoring.author_structured_references` wrapped inside `card_authoring.protected_note_refs(prot)` so pending note-revised reference numbers are never conflicted with or pruned, and runs `_apply_note_revisions` (which enforces `allowed_note_refs` and sidecar existence, hashes live sidecar bytes, and routes every `revise_notes` entry to `card_authoring.revise_reference_note` for disk non-note immutability). Any `(CardAuthoringError, NoteRevisionRefused, ValueError, OSError)` or new unresolved target (`post_unresolved - pre_unresolved`) restores the two files individually via `restore_card_pair_bytes` and records a classified `error_kind` (`_apply_error_kind`). Module helpers also provide `is_counted_card_change`, `summarize_oversized_diff`, `collect_card_source_diffs`, `format_card_failures_detail`, `abort_on_card_failures` (raising `LLM_SCHEMA_INVALID` when all card failures are `"schema"`, else `GATE_FAILED`), and `shared_card_authoring_scope` (wrapping `card_authoring.authoring_code_scope` so callers reuse one lazy code-tree inventory across a stage or repair run).

## Relationships

Invoked by `stage1/cards.py` (`apply_card_plan`, `read_card_pair_bytes`, `shared_card_authoring_scope`) and `stage0/prep.py` (`write_card_markdown`). Delegates structured citation compilation and in-place note revisions to `memory/conversion/card_authoring.py`, path confinement and plans to `stage1/renderer.py`, atomic individual file writes to `kernel/atomic_write.py`, and effect tracking to `worktree_tx.MemoryTransaction`.

## Evidence

- `apply_card_plan` delegates `delete` sequentially to `delete_card_pair` before snapshotting, and for `create`/`update` snapshots card and sidecar bytes and unresolved targets, runs `_run_card_writes` with `card_authoring.protected_note_refs`, and restores individual files via `restore_card_pair_bytes` on specified errors or new unresolved targets. [1]

- `_apply_note_revisions` enforces `allowed_note_refs` and sidecar presence, hashes current sidecar bytes, delegates each edit to `card_authoring.revise_reference_note`, and records written paths on `MemoryTransaction`. [2]

- `_run_card_writes`, `_apply_error_kind`, `abort_on_card_failures`, `is_counted_card_change`, and `collect_card_source_diffs` coordinate protected structured writes, classified failure aborts (`LLM_SCHEMA_INVALID`/`GATE_FAILED`), counted-change checks, and diff collection. [3]

- `shared_card_authoring_scope`, `write_card_markdown`, and `delete_card_pair` share one lazy `authoring_code_scope` inventory and execute confined atomic Markdown writes and sequential pair unlinks in scratch with transaction effect recording. [4]
