# mcp/tests/test_fv3_r04_formal_gates_and_bundle.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Focused unit-regression suite verifying `FV3-R04@v1` `TaskDocument.proofRequiredTargets`, phase-aware pre-review MQC vs strict closeout/direct/master landing enforcement, non-self-authorizable `FormalException`, non-debt master landing replay checks, warm `GATE_MEMO` invalidation, and zero-SQLite `ar-curation-bundle/v1` `formalImpact`.

## Code Commentary

Exercises real Git-backed leaf and master enclosures to prove:
- `TaskDocument.proofRequiredTargets` schema uniqueness, omission when empty, `NORMATIVE` field-effect classification, `set_field` mutability, and task-intent digest inclusion.
- Pre-review Curator MQC (`evaluate_pre_review_leaf_gate` / `scratch_routes`) surfacing missing Reviewer replay as non-blocking `pending_reviewer_replay`, while strict closeout and direct landing refuse missing or mismatched `formalReplay`.
- `proofRequiredTargets` blocking deleted or omitted `FCL-*` claims until an explicit Developer `DEC-*` decision names the target and scope.
- Refusal of self-authored `FormalException` without Developer approval on `TaskDocument`, unblocking with `"exception"` status across closeout, master landing, and `knowledge_read`, and auto-revert to `"stale"` on `codeScope` edits.
- Master landing enforcing `ReviewFact.formalReplay` directly from paired Git memory and keeping every `formal-*` finding code outside `POST_LANDING_DEBT_CODES`.
- Warm `GATE_MEMO` invalidation across gate phase, `importlib.resources` manifest digest, Reviewer replay, and `proofRequiredTargets`.
- Zero-SQLite `curation_bundle` `formalImpact` (with `apsw.Connection` monkeypatched to raise) while keeping `SUPPORTED_ITEM_KINDS` and `verify_registry_kinds()` unchanged.

## Relationships

- Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.
- Companion to `mcp/tests/test_fv3_r04_formal_impact_views.py`.

## Evidence

- Proves proofRequiredTargets NORMATIVE intent classification, omission when empty, and missing-claim blocking until Developer decision. [1]
- Proves phase-aware pre-review MQC pending_reviewer_replay vs strict closeout, direct landing, and non-debt master landing replay checks. [2]
- Proves warm GATE_MEMO invalidation and zero-SQLite curation_bundle formalImpact preserving worklist registry kinds. [3]
