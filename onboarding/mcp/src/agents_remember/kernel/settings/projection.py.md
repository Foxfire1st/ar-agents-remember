# Editable settings projection and diff rendering

## Governing Overview

See [`mcp/overview.md`](../../../../overview.md).

## Purpose

The Dashboard needs to show what is editable without exposing the whole document, and it needs to show what a patch would change before anything is written. This module supplies both: a read-only projection of editable fields, read-only extraction of preserved keys (top-level keys, deferred `orchestration.*` keys via `extract_preserved_deferred_keys`, and `extraArgs` flag maps) that the page must not lose, and a deterministic unified diff between the current and candidate documents.

## Key guarantees

- Projection emits only allowlisted role fields, per-level rows for the level a role belongs to, spawn harness, registered harness ids, Curator pipeline settings, and the workflow scalars; everything else stays out of the response.
- `stepUp` is omitted from capability roles in the projection, matching the admission rules.
- Preserved `extraArgs` are surfaced as flag-name presence maps only, never as values, so hidden flags stay visible without leaking their contents.
- Top-level keys outside `orchestration` and non-v1 deferred `orchestration.*` keys (`concurrency`, `gateDelegation`, `loops.defaults.{complexity,reviewerReuse}`, `loops.{perLevel,perMaster}`) are listed as preserved names so the page discloses them read-only without fake editable knobs.
- The diff is rendered from identically formatted JSON with fixed file labels, and returns an empty string when the documents are identical.
- The `system-specialist` alias is canonicalized to `investigator` in projections only, leaving the stored document untouched.

## Why it is shaped this way

Projection and diff are pure functions of the documents, so the same code serves the state endpoint, the dry-run validate endpoint, and the save response. Keeping preserved-key extraction separate from the editable projection makes the read-only surface explicit instead of implicit.

## Evidence

Round-trip coverage asserts that a saved patch preserves untouched top-level and deferred keys and that the projected editable fields drive the next role launch resolution in `mcp/tests/test_settings_http_api.py`.

- A deterministic unified diff is rendered between formatted current and candidate documents. [1]
- Only allowlisted editable fields are projected, with per-level rows filtered by the role's effective level. [2]
- Preserved extraArgs are exposed as flag-name presence maps rather than values. [3]
- Top-level keys outside orchestration and non-v1 deferred orchestration keys are listed as preserved names. [4]
- The investigator alias is canonicalized in projections only, leaving stored documents untouched. [5]
- A save round trip asserts preserved top-level and deferred keys and editable-field-driven launch resolution. [6]
