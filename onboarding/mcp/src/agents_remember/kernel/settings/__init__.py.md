# mcp/src/agents_remember/kernel/settings/__init__.py

## Governing Overview

../../../overview.md

## Purpose

This package is the pure, disk-free policy seam for user settings editing. It re-exports five collaborators behind one import surface: the allowlisted path-operation vocabulary and structural admission checks (`allowlist`), the verbatim-preserving JSON patcher (`patcher`), read-only editable projections plus unified diff rendering (`projection`), the single-owned fail-closed prompt-budget formula (`prompt_budget`), and candidate validation with launch-time invariant checks (`validation`). Nothing here reads or writes a settings file; callers supply documents and receive typed results.

## Code Commentary

`allowlist` owns `EDITABLE_ROLES`, `EFFECTIVE_ROLE_LEVELS`, `ROLE_EDITABLE_FIELDS`, `STEP_UP_EDITABLE_FIELDS`, `CURATOR_PROFILE_EDITABLE_FIELDS`, and `WORKFLOW_ALLOWED_PATHS`, plus the `PatchOperation` value type, `PatchRefusalError`, and `validate_operation`/`validate_operation_batch` which refuse duplicate and overlapping paths, null values on `set`, values on `remove`, non-editable roles and fields, capability `stepUp`, and `curator-pipeline` outside the curator role harness.

`patcher.apply_settings_operations` deep-copies the base document, normalizes `system-specialist` to `investigator` only in mappings that were actually edited, applies each operation, keeps `serviceTier` and `featureValues.service_tier` single-keyed unless both were edited in one request, verifies that `extraArgs` removals only happen when the role's effective harness is off Claude, and prunes emptied ancestor objects upward without ever writing `null` — while preserving explicitly registered custom harness entries.

`projection` renders the deterministic unified diff, projects only v1-editable fields, and extracts preserved `extraArgs` flag names, preserved top-level keys, and preserved non-v1 deferred orchestration keys (`extract_preserved_deferred_keys`) so untouched content stays visible as read-only.

`prompt_budget` is the single owner of `PROTOCOL_AND_TOKENIZER_MARGIN_TOKENS`, `MIN_PROMPT_BUDGET_TOKENS`, and `compute_curator_prompt_budget`, which fails closed with `CurationBackendError` when the effective window is below the minimum; the curation backend and kernel validation both call it.

`validation` exposes `validate_candidate_document`, `detect_deferred_extra_args_conflicts`, `check_curator_profile_references`, `has_empty_instruction_overwrite`, and the typed `ValidationIssue`, `DeferredExtraArgsConflict`, `RepoLayerInput`, and `KernelValidationResult` records.

## Invariants And Boundaries

- Pure and disk-free: documents in, typed results out; no file reads, no permission changes.
- Every refusal is a typed `PatchRefusalError` or `ValidationIssue` bound to a dotted settings path.
- Untouched keys are preserved verbatim; emptied ancestors are pruned and `null` is never written.
- `null` on `set` and any value on `remove` are refused; clearing is expressed as `remove`.
- `curator-pipeline` is admitted only on the curator role harness and never inside `stepUp` or `orchestration.harnesses`.
- The prompt-budget constants and formula are single-owned here and shared by the curation backend and kernel validation.
- Role and level vocabulary is derived from the identity registry, so editable roles and effective levels cannot drift from it.

## Evidence

- The allowlist refuses duplicate, overlapping, unknown, and null-valued operations with typed codes.
- Editable roles and effective levels match the identity registry.
- The patcher preserves untouched keys and prunes empty ancestors without leaving null families.
- `system-specialist` is preserved until `investigator` is edited, and conflicting dual keys fail cleanly.
- Deferred `extraArgs` conflicts are reported structurally and the removal escape hatch is admitted only off Claude.
- Curator profile delete/rename referential integrity is guarded across default profile and curator slots.
- The prompt-budget constants and formula are single-owned and shared with the curation backend.
- The allowlist refuses duplicate, overlapping, unknown, and null-valued operations with typed codes, and `__init__.py` re-exports the settings policy surface including `extract_preserved_deferred_keys`. [1]
- Editable roles and effective levels match the identity registry. [2]
- The patcher preserves untouched keys and prunes empty ancestors without leaving null families. [3]
- The system-specialist alias is preserved until investigator is edited, and conflicting dual keys fail cleanly. [4]
- Deferred extraArgs conflicts are reported structurally and removal is admitted only off Claude. [5]
- Curator profile delete and rename referential integrity is guarded across default profile and curator slots. [6]
- Prompt-budget constants and formula are single-owned and shared with the curation backend. [7]
