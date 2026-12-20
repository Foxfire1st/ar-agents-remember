# mcp/tests/test_master_full_check_and_sync_debt_unit.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Unit test module (`unit` lane) proving `orchestration.qualityGate.masterFullCheck` strict boolean parsing and user-layer-only enforcement, `memoryCapBytes` full-mode wiring, outside-scratch attestation lifecycle and `final`-vs-`checkpoint` separation, `verify_master_push` coordination-root precedence and fail-closed profile enforcement, local closed-series gate parity (`INV-F029P2`), atomic sync-stale sidecar preservation and `Classifier.is_stale_at_base` pruning, `unpushed_default_source_refusal` policy, and non-string `code` narrowing in the landing-answer and memory-quality projections.

## Code Commentary

- `TestMasterFullCheckAndSyncDebtUnit.test_r1_master_full_check_settings_validation_and_user_layer_only` verifies `masterFullCheck` defaults to `false`, rejects non-boolean values (`0`, `1`, strings, `null`), refuses repository-layer declarations before merge while keeping `default_agentic_settings_seed()` and `KNOWN_ROLE_KNOB_FIELDS` unchanged, and wires `memoryCapBytes` into full-mode `QualityGatePlan`.
- `test_r2_r3_attestation_verification_intent_separation_and_answer_shapes` delegates to six assertion helpers covering outside-scratch attestation write/verify/mismatch/symlink refusal (`_assert_attestation_lifecycle`), `project_landing_answer` pre-PR keys (`_assert_landing_answer_shapes`), `verify_pre_pr_attestation` `releaseIntent=="final"` and retained-manifest integrity (`_assert_sidecar_pre_pr_final_and_manifest_integrity`), `_resolve_runtime_inputs` precedence and fail-closed `master-full-check-unconfigured` (`_assert_cli_verify_precedence_and_profile_fail_closed`), `local_series_master_full_check_gate` refusal/exception/disabled-parity rules (`_assert_local_series_gate_behaviors`), and non-string `code` projection narrowing (`_assert_non_string_code_answer_projection`).
- `test_r4_sync_stale_entries_sidecar_completion_debt_and_pruning` exercises `.ar-sidecars/sync-stale-entries.json` atomic no-symlink writes, `os.lstat` ENOENT-only legacy fallback (refusing `ENOTDIR`, symlinks on canonical/legacy parents and files, and malformed/wrong-schema canonical files), crash-safe legacy write migration, unreadable evaluation distinction, prior-debt preservation across already-current syncs, 10-entry inline bounding in `_name_memory_repair_debt`, and `Classifier.is_stale_at_base` pruning once repaired.
- `test_r5_unpushed_default_source_refusal_policy` verifies `unpushed_default_source_refusal` across `repository-default`, contract-line default, non-default, memory-skipped, diverged, and no-upstream configurations.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit`) and `mcp/tests/evidence-lifecycle.toml`; pairs with `test_master_full_check_and_sync_debt_integration.py` and proves `INV-V0BQ4S`, `INV-DRZP78`, `INV-HWDFV1`, and `INV-62HJRB`.

## Evidence

- `test_r1_master_full_check_settings_validation_and_user_layer_only` verifies strict boolean user-layer-only `masterFullCheck` parsing and full-mode `memoryCapBytes` wiring. [1]


- `test_r2_r3_attestation_verification_intent_separation_and_answer_shapes` and its six helpers verify attestation lifecycle, pre-PR answer shapes, `verify_pre_pr_attestation` final/manifest integrity, CLI coordination-root precedence and fail-closed profile refusal, and local closed-series gate parity. [2]





- `test_r4_sync_stale_entries_sidecar_completion_debt_and_pruning` verifies atomic no-symlink sidecar persistence, unreadable-evaluation distinction, inline bounding, and `Classifier.is_stale_at_base` pruning. [3]

- `test_r5_unpushed_default_source_refusal_policy` verifies `unpushed_default_source_refusal` across repository-default, contract-line, non-default, memory-skipped, diverged, and no-upstream cases. [4]

- `_assert_non_string_code_answer_projection` pins that dict, list and `None` `code` values pass through `project_landing_answer` without a `TypeError`, that `detail` is dropped on non-gate refusals while `state == "knowledge-gate-refused"` keeps it, and that `_is_worklist_quality_failure` narrows non-string codes before the set lookup. [5]
