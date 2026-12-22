# mcp/tests/test_curator_pipeline_r100_edge_integration.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Edge integration suite verifying standalone Dashboard discrimination with `masterDocumentRef`, trusted supervisor `authority_mismatch` reconciliation, held-message sweep non-clobber, recovery-index scaling/rotation/backoff-quiescence/reclamation, terminal-line proofs, concurrent drain exclusion, `TerminationRequested` commit, hosted replay under changed settings, and Seam-1 `start_execution` pre-mutation refusal.

## Code Commentary

Declares `@pytest.mark.integration` class `CuratorPipelineR100EdgeIntegrationTests` with three subtest-packed methods (`test_f1_f2_f3_f4_standalone_authority_sweep_and_cs6_recovery`, `test_f6_f7_f8_delivery_semantics_concurrency_termination_and_p1_gaps`, and `test_f5_f9_f10_seam1_replay_warnings_level_precedence_and_pre_mutation`) backed by `curation_pipeline_repair_fixtures.py` and `_HostStub`. Exercises standalone Dashboard (`intakeMode == "standalone-dashboard"` carrying `masterDocumentRef`) `not-applicable` behavior on failure and handoff, supervisor `authority_mismatch` tick reconciliation, `sweep_held_messages` non-clobber of failed pipeline receipts, recovery-index 256-entry cap, fair oldest-checked rotation across >16 seats, tick-driven reclamation down to `{}` across `n=2` and `n=5`, multi-cycle backoff quiescence with unchanged mtimes and zero `.undelivered.md` files, delivered vs withdrawn `sender_terminal_lines` uncertain proofs, `wait=False` `permission-pending` classification, two-event competing-drain concurrency (`:597-615`), candidate-handoff transport exceptions preserving `"uncertain"` + `deliveryId`, `TerminationRequested("SIGTERM")` committing `stopReason="terminated"`, crash-before-send tick recovery, late Round-1 vs Round-2 rejection, split unreadable-Manager/reachable-Reviewer drain, stranded `spawn_abandoned` tick settlement, index/missing-recipient/authority checks (`:1128-1141`; pinned `recipientAgentId` and retained uncertain `deliveryId` across transient lookup failures are proven in `test_curator_pipeline_r100_integration.py:895-928,961-1008,1158`), end-to-end hosted stepped-up replay under removed `stepUp`, unreadable-review `INV-N7G6M8` precedence and `stepUpWarning` persistence, Seam-1 `start_execution` unavailable hosted step-up pre-mutation refusal preserving predecessor bytes, and `rolesPerLevel.leaf.curator` precedence. Source declarations in `mcp/tests/test-evidence-lanes.toml` (`integration`) and `mcp/tests/evidence-lifecycle.toml` register this suite as an integration consumer (membership declaration only, not execution).

## Relationships

Uses [curation_pipeline_repair_fixtures.py](curation_pipeline_repair_fixtures.py.md) and [_user_settings_guard.py](_user_settings_guard.py.md). Covers [delivery_ledger.py](../src/agents_remember/cli/pipeline/delivery_ledger.py.md), [delivery_intents.py](../src/agents_remember/cli/pipeline/delivery_intents.py.md), [recovery_index.py](../src/agents_remember/cli/pipeline/recovery_index.py.md), [curate_execution.py](../src/agents_remember/cli/pipeline/curate_execution.py.md), [role_held_messages.py](../src/agents_remember/cli/role_held_messages.py.md), [role_launch_admission.py](../src/agents_remember/cli/role_launch_admission.py.md), [dispatch.py](../src/agents_remember/cli/pipeline/dispatch.py.md), [intake.py](../src/agents_remember/cli/pipeline/intake.py.md), [role_start_execution.py](../src/agents_remember/cli/role_start_execution.py.md), and [product_messages.py](../src/agents_remember/cli/product_messages.py.md).

## Evidence


- Declares `CuratorPipelineR100EdgeIntegrationTests` proving standalone Dashboard discrimination, supervisor `authority_mismatch` reconciliation, held-sweep non-clobber, recovery-index cap/rotation/quiescence/reclamation, terminal-line proofs, concurrent drain fencing, and `TerminationRequested` commit. [1]

- Declares end-to-end Seam-1 `start_execution` pre-mutation refusal, hosted stepped-up exact-request replay under changed settings, unreadable-review `INV-N7G6M8` precedence, `stepUpWarning` persistence, and `rolesPerLevel` precedence proofs. [2]
