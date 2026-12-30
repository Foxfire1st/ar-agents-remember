# mcp/src/agents_remember/worktrees/activation/sync_activation_policy.py

## Governing Overview

[activation overview](overview.md)

## Purpose

Pure, zero-IO policy core owning the closed enum vocabularies, fail-closed string parsers, and total decision functions for atomic-series cancel release (`evaluate_series_cancel_release`, B2), adopted-merge validation admission and `validationRefusal` clearing (`evaluate_adopted_merge_admission` and `can_clear_validation_refusal`, B3), and incomplete-series lagging-leg classification and summary formatting (`classify_incomplete_series_lag` and `format_incomplete_series_summary`, B1 narrowed per `INV-STH8F0`). Contains zero Git, filesystem, Pydantic, or application-layer imports so production callers and the Bend2 formal proof package (`knowledge/formal-sources/sync_activation_policy/PROOF.bend`) share one single source of truth.

## Code Commentary

- `evaluate_series_cancel_release` transitions `reconciling -> vacant` (`RELEASE_TO_VACANT`) ONLY when `activation_state == ActivationState.RECONCILING`, `exact_selected_owner` is true, `sync_result_state` is one of the four settled cancel/absent/prior-completed outcomes (`SYNC_CANCELLED`, `SYNC_CANCELLED_NO_AUTHORITY`, `SYNC_RESOLUTION_NOT_ACTIVE`, `SYNC_ALREADY_COMPLETED`), and all four safety guards are false (`has_active_transaction`, `has_active_pins`, `has_orphaned_work`, `has_unresolved_conflict`). Otherwise it returns `KEEP_STATE`.
- `evaluate_adopted_merge_admission` refuses any committed head whose parents do not match the admitted plan (`REFUSE_PARENT_MISMATCH`). For `MEMORY` + `MERGE`, it refuses tracked `memory.md` (`REFUSE_MEMORY_TRACKED_LEDGER`), conflict or crossing markers (`REFUSE_MEMORY_CONFLICT_MARKERS`), or a failed MIK-R22 validator (`REFUSE_MEMORY_VALIDATION`). For `MEMORY` + `FAST_FORWARD`, it refuses a failed validator (`REFUSE_MEMORY_VALIDATION`). For `CODE` + `MERGE`, it refuses when `hooks_runnable` is true and `code_commit_check_verified` is false (`REFUSE_CODE_COMMIT_CHECK`), preserving valid hookless repos and genuine crash adoption.
- `can_clear_validation_refusal` returns `True` iff `obs.side is SyncSideKind.MEMORY` and `evaluate_adopted_merge_admission(obs) is AdoptedMergeAdmission.ADMIT_COMPLETED`.
- `classify_incomplete_series_lag` classifies lagging code and external-memory bases into `NONE`, `CODE_ONLY`, `MEMORY_ONLY`, or `BOTH`; `format_incomplete_series_summary` names the exact lagging leg(s), notes when a `sync_source='repository-default'` pass leaves recorded contract bases unchanged by design, and directs the caller to the follow-up `nextArgs` without `sync_source`.

## Relationships

Consumed directly by `worktrees/activation/atomic_series_activation_transaction.py` (`_cancelled_series_release`, `_incomplete_series_result`) and `worktrees/sync_transaction_git/_merge.py` (`validate_adopted_side_merge`, invoked by `_existing_side_merge`, `continue_side_merge`, and `worktrees/sync_transaction.py::_reconcile_completed_sides`). Exercised exhaustively by `mcp/tests/test_sync_activation_policy.py` and mirrored 1-to-1 by `knowledge/formal-sources/sync_activation_policy/PROOF.bend`.

## Evidence

- `evaluate_series_cancel_release` releases `reconciling -> vacant` only for the exact selected reconciling owner on one of the four settled cancel/absent/prior-completed outcomes with zero active transaction, pins, orphaned work, or unresolved conflicts. [1]
- `evaluate_adopted_merge_admission` and `can_clear_validation_refusal` refuse parent mismatches, tracked `memory.md`, conflict markers, failed memory validation, and unverified runnable-hook code merges, clearing `validationRefusal` only on admitted memory completion. [2]
- `classify_incomplete_series_lag` and `format_incomplete_series_summary` classify and report exact lagging `code`, `memory`, or both contract base legs while preserving `sync_source='repository-default'` base immutability. [3]
