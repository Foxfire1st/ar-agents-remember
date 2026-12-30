# mcp/tests/test_checkpoint_base_cutoff_integration.py

## Governing Overview

[Test suite overview](overview.md)

## Purpose

End-to-end integration tests in the `integration` lane exercising the explicit checkpoint verified-official-base cutoff `B` across `master_full_check --intent checkpoint`, read-only `worktree_integrate` preview, `verify_master_push`, `integration_gate_check`, and `worktree_record_landing`, while verifying that `final` and recorded-final (`checkpoint=False`) routes remain strictly unchanged.

## Code Commentary

`_init_reopened_l10_repos` and `_setup_reopened_l10_master` construct paired disposable code and external-memory Git repositories with bare remotes reproducing a reopened historical leaf landing already on `origin/main` beneath `B`, a subsequent historical leaf, and a new pending leaf above `B`. `test_r97_checkpoint_producer_preview_push_gate_and_record_landing` drives `_assert_producer_preview_push_and_final` (proving `master_full_check --intent checkpoint`, read-only `worktree_integrate(dry_run=True)`, and `verify_master_push` pass while `master_full_check --intent final` still refuses on the pre-cutoff historical witness) and `_assert_gate_and_record_landing` (proving `integration_gate_check` and `record_landing_result` pass for explicit `checkpoint=True` while `checkpoint=False` final/recorded-final routes still refuse).

## Evidence

- End-to-end checkpoint producer, read-only preview, push gate, integration gate, and record landing assertions contrast explicit `checkpoint=True` cutoff admission against unchanged `checkpoint=False` final refusal. [1]

