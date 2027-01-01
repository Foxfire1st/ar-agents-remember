# mcp/tests/test_curation_pipeline_stage2b_dependent_removal.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Unit and real-Git regression suite proving exhaustive 80-state `decide_dependent_action` table parity, fail-closed `dependent_evidence.py` classification (deletions, renames, symlinks, broken symlinks, directories, parent-symlink escapes, sparse skip-worktree, unreadable dirs/Git), worklist/gate/obligations deleted-document behavior, Stage 2B canonical removal synthesis, and Stage 3 repair patch bounds.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, `test_support/knowledge_tree_builder.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers exhaustive 80-state decision-table verification (`test_decide_dependent_action_exhaustive_80_states`), canonical removal and spoofed-`remove` helpers (`test_canonical_removal_spoof_detection_and_state_extraction`), real-Git deletion/rename/live classification (`test_classify_dependent_document_deletions_live_and_rename`), symlink/broken-symlink/directory/parent-escape fail-closed handling (`test_classify_dependent_document_symlinks_dirs_and_escapes`), sparse skip-worktree and unreadable directory/Git handling, worklist `marks.changed_document_items` and gate `predicates.changed_document_open` agreement (`test_marks_and_gate_predicate_deleted_vs_renamed_vs_directory_shadow`), Stage 2B `_run_dependents` canonical removal with zero `confirmed` injection and pre-emission authority re-check aborts, and Stage 3 `validate_patch_pre` bounds (using extracted helper functions to keep every test function within the 80-line budget).

## Relationships

Tests `application/curation_pipeline/stage2/{dependent_removal,dependent_evidence,closure,dtos,relations}.py`, `application/curation_pipeline/prompts.py`, `application/knowledge_worklist/{compute,marks}.py`, `application/knowledge_curation_bundle/{obligations,render_obligations_md}.py`, and `application/knowledge_gate/predicates.py`.

## Evidence

- Exhaustive 80-state policy parity, canonical removal shape, fail-closed Git/confined-`lstat`/sparse classification, marks/gate deleted-document handling, and Stage 2B/3 dependent removal unit regressions. [1]
