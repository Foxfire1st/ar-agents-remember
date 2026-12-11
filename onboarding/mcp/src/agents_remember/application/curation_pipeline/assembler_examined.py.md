# mcp/src/agents_remember/application/curation_pipeline/assembler_examined.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Deterministically aligns attached invariant `covers` entries and family `examined` member lists in `HandoffDraft` before handoff submission.

## Code Commentary

`sync_attached_invariant_covers` inspects entries attached to existing invariants via `invariant_id` and ensures the corresponding invariant history row carries canonical `{"handoff": entry_id}` covers while recording deterministic alignment events. `sync_family_assigned_examined` normalizes `examined` member lists on family history rows for assigned/updated families without dropping retained base members.

## Relationships

Uses `assembler_family_util._guard_retained`, `handoff.HandoffDraft`, and `provenance.ProvenanceLedger`. Re-exported by `assembler.py` and invoked in `phases/phase4_commit.py` and `phases/phase5_repair.py`.

## Evidence

- `sync_attached_invariant_covers` and `sync_family_assigned_examined` align attached `{"handoff": ...}` covers and family `examined` lists deterministically. [1]
