# mcp/src/agents_remember/application/curation_pipeline/stage2/dependent_evidence.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Fail-closed imperative Git diff-tree, sparse skip-worktree, candidate `DPD-*` current-document binding, and symlink-safe confined `lstat` evidence module classifying tracked dependent documents into `DocumentState` and computing live Stage 2B/3 dependent removal authority and bounds.

## Code Commentary

`scan_code_deletion_evidence` runs single-pass sanitized `kernel.git_command.run_git` (`GitRunnerOptions(timeout=20)`) over `observed_code_tree` (`git diff-tree -r --find-renames --find-copies --raw -z`) and `git ls-files -v -z` sparse skip-worktree scanning (handling both uppercase `S` and lowercase `s` flags plus directory prefixes via `_is_sparse_skipped`), failing closed to `git_unreadable=True` on any timeout, `SubprocessError`, `OSError`, or `WorktreeCaptureError` and admitting pure regular-file deletions (`100644`/`100755`, status `D`) only. `classify_dependent_document` combines checked Git evidence with `stage1/targets.inspect_confined_lstat`, returning `DocumentState.DELETED` strictly when checked Git reports pure regular-file deletion, the path is not sparse-skipped or renamed/copied/non-deleted, and confined `lstat` observes `ABSENT`, failing closed to `UNKNOWN` on symlinks, broken symlinks, directories, parent-symlink escapes, non-Git absent paths, or unreadable Git/filesystem state. `collect_dependent_candidates` merges open `changed_document` worklist items (`inChangedDocument=True`), `touchedStaleDependents`, blocking due deferrals from `obligations.deferrals.blocking` via `dependent_removal.merge_obligation_deferrals` (keeping warning-only deferrals non-blocking and attaching `blocking_deferral_ids`/`has_blocking_deferral` on work items), and disk `DPD-*.json` scans (`_scan_deleted_candidate_dependents`) to surface fresh-link deleted documents, hydrates deferrals (unioning stored `deferralIds` with bundle blocking IDs) and binds to the stored candidate `DPD-*.json`'s current `document` (`_hydrate_stored_dependent_facts`), and omits already-removed deleted `DPD-*` records (using `(memory_root / "knowledge").is_dir() or (memory_root / ".git").exists()` so last-DPD removal works even when `knowledge/dependents/` disappears). `verify_dependent_removal_authority` re-verifies live deletion evidence and stored candidate document binding before emission. `authorized_deleted_dependent_ids`, `stage3_dep_removal_bounds` (resolving canonical memory base via `_resolve_memory_base_ref`: `gitMeta` -> `recorded_memory_base(contract)` -> `contract.memory_base_commit` -> `HEAD`), and `guard_outgoing_draft_dependent_removals` enforce live Stage 3 repair bounds and abort `StopReason.GATE_FAILED` before dry-run or commit on any unauthorized dependent removal or unbacked `retired` row.

## Relationships

Consumed by `stage2/relations.py`, `stage3/mqc.py`, `stage3/publish.py`, and `stage3/rejudge.py`. Imports pure types/validators from `stage2/dependent_removal.py`, `inspect_confined_lstat` from `stage1/targets.py`, `observed_code_tree` from `application/worktree_code_state.py`, `recorded_memory_base` from `application/knowledge_worklist/recorded_base.py`, `run_git` from `kernel/git_command.py`, and `load_contract` from `worktrees/worktree_contract.py`.

## Evidence

- `scan_code_deletion_evidence` and `classify_dependent_document` project sanitized `run_git` diff-tree, uppercase/lowercase sparse skip-worktree, and confined `inspect_confined_lstat` fail-closed into `DocumentState`. [1]

- `collect_dependent_candidates`, `verify_dependent_removal_authority`, `authorized_deleted_dependent_ids`, `stage3_dep_removal_bounds`, and `guard_outgoing_draft_dependent_removals` join blocking due deferrals (`merge_obligation_deferrals`, exposing `blocking_deferral_ids` and `has_blocking_deferral`), surface fresh-link deleted `DPD-*` records, bind to stored candidate current documents, preserve canonical memory base across checkpoints/last-DPD removals, and guard Stage 3 dry-run/commit drafts fail-closed. [2]
