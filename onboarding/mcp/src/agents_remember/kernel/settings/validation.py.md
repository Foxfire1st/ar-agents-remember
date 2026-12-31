# Kernel candidate validation and launch-time invariants

## Governing Overview

See [`mcp/overview.md`](../../../../overview.md).

## What this file owns

This module is the pure, disk-free validation seam for user settings. It takes a base document and a candidate document plus the user settings path, and returns a `KernelValidationResult` carrying the parsed `AgenticSettings` (when the merge succeeds), structured `ValidationIssue` field errors, `DeferredExtraArgsConflict` entries, and a unified diff text.

Nothing here reads or writes files: the caller supplies the candidate document and an optional `RepoLayerInput` for the repository-local layer, so the same code path serves dry-run preview and the atomic save flow.

## Checks it performs

- `detect_deferred_extra_args_conflicts` reports role rows (flat and per-level) that still hold Claude `extraArgs` while targeting a harness outside `EXTRA_ARGS_HARNESSES`, naming the resolved target harness and the flag names.
- `check_curator_profile_references` refuses deleting or renaming a Curator profile that is still referenced by `orchestration.curatorPipeline.defaultProfile`, `orchestration.roles.curator.model`, or any `orchestration.rolesPerLevel.<level>.curator.model`.
- `_check_capability_step_up` refuses `stepUp` on capability roles.
- `validate_agentic_settings_layers` performs the strict merge, and `AgenticSettingsError` text is folded into a `settings-schema-invalid` issue unless it merely restates an already-reported extraArgs path.
- `_check_launch_invariants` refuses empty `<overwrite>` notes, `serviceTier` disagreeing with `featureValues.service_tier`, missing or too-small Curator prompt budgets, and Curator slots that select `curator-pipeline` with no resolvable profile (exact case-sensitive match required).

`has_empty_instruction_overwrite` is exported because the empty-overwrite rule is a launch-time invariant callers may want to test directly.

## Why it is shaped this way

Validation is deliberately pure and total: every finding is bound to a dotted settings path with a stable code so the transport layer can render field errors without re-deriving anything. Duplicate reporting is suppressed only where the strict merge would restate an extraArgs conflict the caller already has in hand, which keeps the error list actionable rather than noisy.

Prompt-budget arithmetic is not re-implemented here; it delegates to the single-owned `compute_curator_prompt_budget` so the kernel and the curation backend cannot drift apart.

## Evidence

- `mcp/src/agents_remember/kernel/settings/validation.py`
- `mcp/tests/test_settings_kernel_policy.py`
- `validate_candidate_document` runs diff rendering, deferred extraArgs detection, Curator profile reference checks, capability stepUp checks, the strict layer merge, and launch-time invariants, returning a `KernelValidationResult`. [1]
- `detect_deferred_extra_args_conflicts` walks flat and per-level role rows and reports rows holding `extraArgs` while targeting a harness outside `EXTRA_ARGS_HARNESSES`. [2]
- `check_curator_profile_references` refuses deleting or renaming a profile still referenced by `defaultProfile` or a Curator role model. [3]
- `_check_launch_invariants` refuses empty `<overwrite>` notes and `serviceTier` disagreeing with `featureValues.service_tier`. [4]
- `_check_curator_slot_profile_exists` requires an exact case-sensitive profile match for Curator slots selecting `curator-pipeline`. [5]
- Unit tests cover the deferred extraArgs escape hatch, profile referential integrity, service-tier sync and conflict, prompt budget, and stepUp distinctness. [6]
