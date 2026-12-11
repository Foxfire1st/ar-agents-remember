# mcp/src/agents_remember/application/curation_pipeline/assembler_repair.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Validates repair-patch schemas, applies patches under a multi-round disposition-flip ban, and sanitizes unsupported admission criteria on new handoff entries and records.

## Code Commentary

`validate_repair_patch_keys` requires every list section to be a list/null and rejects blank primary keys (`id`, `key`/`id`, `subject`) on upserts. `apply_repair_patch_guarded` snapshots baseline dispositions into `ProvenanceLedger`, tests the patched candidate against `detect_unauthorized_disposition_flips` (blocking direct, whitespace-padded, and multi-round remove-then-reupsert silent flips), and returns `RepairPatchResult` with any `requested_rejudgments`. `sanitize_new_record_admission_criteria` strips unsupported `spans_locations` or `guarded_by_test` criteria on newly authored entries and records while preserving existing base invariants.

## Relationships

Uses `handoff.HandoffDraft` and `provenance.detect_unauthorized_disposition_flips`. Re-exported by `assembler.py` and called by `phases/phase4_commit.py` and `phases/phase5_repair.py`.

## Evidence

- `validate_repair_patch_keys` and `apply_repair_patch_guarded` reject malformed patch sections/keys and block direct, padded, or multi-round unauthorized disposition flips. [1]
- `sanitize_new_record_admission_criteria` validates new-record admission criteria on real AR `entries[]` and `records[]` shapes. [2]
