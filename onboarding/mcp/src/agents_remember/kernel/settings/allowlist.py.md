# Settings path-operation allowlist and admission checks

## Governing Overview

See [`mcp/overview.md`](../../../../overview.md).

## Purpose

This module is the single owner of what the Dashboard Settings Page may edit. It defines the editable role set, the effective level each role belongs to, the editable field sets for role rows and stepUp rows, the curated Curator profile fields, and the small set of workflow scalar paths. It then admits or refuses one typed path operation before the patcher ever touches a document, so policy lives in the kernel and not in the HTTP or application layers.
- Editable role set, effective role levels, and the role/stepUp/Curator field allowlists are declared as module constants. [1]

## Key guarantees

- Only `set` and `remove` operations exist; `set` with a null value and `remove` carrying a value are both refused, so clearing a setting always uses `remove`.
- Operation paths must be non-empty lists of non-empty strings, and every path must resolve to an allowlisted `orchestration.*` family or one of the workflow scalar paths.
- `validate_operation_batch` refuses duplicate paths and any prefix-overlapping pair, so one request cannot write and then overwrite the same subtree.
- Per-level edits are only admitted for the level a role actually belongs to per `EFFECTIVE_ROLE_LEVELS`; roles with no per-level surface (bootstrap, review-presenter) are refused with a pointer to the flat role path.
- `extraArgs` is never editable: only whole-key removal is admitted, and only for non-capability roles.
- `stepUp` is refused on capability roles, cannot carry `extraArgs`, and `afterTries` is admitted only for step-up-counted roles.
- The `curator-pipeline` harness is admitted only on the curator role harness, never inside stepUp and never registered under `orchestration.harnesses`.
- Custom harness registration must supply an empty object, keeping registration inert.
- Batch admission refuses duplicate and prefix-overlapping operation paths before any mutation. [2]
- Single-operation admission refuses null sets, remove-with-value, non-allowlisted families, and per-level mismatches. [3]
- extraArgs editing is limited to whole-key removal on non-capability roles, and stepUp forbids extraArgs and capability roles. [4]
- The curator-pipeline harness is admitted only on the curator role harness and never inside stepUp or harnesses registration. [5]

## Why it is shaped this way

Refusal is raised as `PatchRefusalError`, which carries an HTTP-free code, dotted path, and detail so the application layer can turn it into a field-level validation issue without re-deriving policy. Keeping admission pure and side-effect free means the same checks run for dry-run validation and for the save path, and the tests can assert refusal codes directly.
- Refusals carry a code, dotted path, and detail so callers can surface field-level issues. [6]

## Evidence

Unit coverage asserts duplicate, overlap, null-value, remove-with-value, and non-allowlisted path refusals, plus role-specific stepUp and level constraints, in `mcp/tests/test_settings_kernel_policy.py`.
- Policy refusals are asserted directly, including duplicate, overlap, null, level, and stepUp constraints. [7]
