# mcp/tests/test_sync_git_hygiene_and_recovery.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Real-Git integration regression suite proving B4a–e sync Git hygiene and crash-recovery guarantees: rename-preserving parked inventories (`--no-renames`), raw binary CRLF/bare-CR save-first patch capture, user merge-config immunity and plan-strict `exact_created_head`, proven plan/generation/skip/owned-contract-undo and partial-pin save-first + owned-untracked discard recovery, and executable mode (`100644`/`100755`) preservation across cancel and forward sync.

## Code Commentary

- `test_b4a_dirty_rename_preserves_both_paths_across_park_restore_and_cancel`: verifies `git mv` preserves both source and destination paths across park, restore, and cancel.
- `test_b4b_crlf_and_bare_cr_files_survive_save_first_cancel_byte_for_byte`: verifies `run_git_bytes` patch capture preserves CRLF and bare-CR payloads byte-for-byte and applies cleanly via `git apply`.
- `test_b4c_user_merge_configs_do_not_break_ff_or_merge_sync_and_exact_head_enforces_plan`: verifies `merge.ff=only`, `merge.ff=false`, and `merge.commit=no` user Git configs do not break sync and `exact_created_head` enforces `side.plan`.
- `test_b4d_*`: verifies post-`write_contract` ref recovery (proven plan, skip state, non-colliding generation, contract undo), refusal on indeterminate finalization ownership, and partial-pin cancel recovery with orphan adoption, save-first `later_work`, and owned-untracked reapply discard before `rollback_side`.
- `test_b4e_chmod_mode_only_parked_edit_survives_cancel_and_forward_sync`: verifies mode-only executable bit edits survive cancel restoration and forward sync proof.

## Evidence

- B4a and B4b tests verify `--no-renames` dual-path preservation and raw-byte CRLF/bare-CR save-first patch capture. [1]
- B4c and B4e tests verify user merge-config immunity, plan-strict `exact_created_head`, and executable mode-bit preservation. [2]
- B4d tests verify ref-based plan/generation/skip/owned-undo recovery, indeterminate-ownership refusal, and single-call partial-pin cancel with orphan adoption, save-first, and owned-untracked discard. [3]
