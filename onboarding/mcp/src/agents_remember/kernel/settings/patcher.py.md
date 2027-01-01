# Verbatim-preserving settings patcher

## Governing Overview

See [`mcp/overview.md`](../../../../overview.md).

## Purpose

The patcher turns a list of typed path operations into a candidate settings document. It deep-copies the base document, applies each admitted operation, and reports which dotted paths actually changed plus which extraArgs keys were removed. Everything outside the edited paths survives byte-for-byte, which is what lets the Dashboard edit one role field without disturbing comments, presets, or unrelated orchestration families.
- Operations are applied to a deep copy and untouched keys are reported as unchanged. [1]

## Key guarantees

- Untouched keys are preserved verbatim, including top-level keys outside `orchestration` and inert harness fields such as existing `extraArgs` on a registered custom harness.
- `system-specialist` is normalized to `investigator` only in mappings the request actually edits, and a pre-existing conflicting dual key is refused rather than silently dropped.
- `serviceTier` and `featureValues.service_tier` stay single-keyed unless the request explicitly edits both, so conflict validation can still see a genuine disagreement.
- `extraArgs` removal is admitted only when the role's effective harness is outside the extraArgs harness set; removal while still targeting Claude is refused.
- Empty ancestors created or emptied by removals are pruned upward, never replaced with `null`, while explicitly registered custom harness empty dicts are preserved.
- Null containers already present on disk and non-object containers are refused instead of being overwritten.
- The system-specialist alias is normalized only in mappings the request edits, and conflicting dual keys are refused. [2]
- serviceTier and featureValues.service_tier are kept single-keyed unless both are edited in one request. [3]
- extraArgs removal is admitted only when the effective harness is outside the extraArgs harness set. [4]
- Empty ancestors are pruned upward without writing null, preserving registered custom harness entries. [5]

## Why it is shaped this way

Admission is delegated to the allowlist module, so this file only mutates. Reporting `changed_paths` and `removed_extra_args_paths` lets the application layer build a diff preview and explain escape-hatch behavior without recomputing anything. Pruning without null keeps the saved document free of the null families that would otherwise fail strict merge validation.
- Null and non-object containers on disk are refused rather than overwritten. [6]

## Evidence

Unit coverage asserts verbatim preservation, empty-ancestor pruning without null, alias normalization and conflict refusal, serviceTier single-key sync, and the extraArgs removal escape hatch in `mcp/tests/test_settings_kernel_policy.py`.
- Patcher behavior is asserted for preservation, pruning, alias handling, tier sync, and extraArgs removal. [7]
