# mcp/src/agents_remember/application/curation_pipeline/assembler.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Public handoff assembly facade that namespaces local handles per model call, detects cross-phase history conflicts, sanitizes and validates strict handoffs against the provenance ledger, and re-exports family/examined/repair helpers.

## Code Commentary

`namespace_call_entries` namespaces per-call `request.entries` (`entry["id"]`) and rewrites `handoff:` and bare-ID references into collision-free call-scoped identifiers (`NamespaceCallRequest`). `detect_cross_phase_conflicts` reports history subjects with conflicting dispositions. `sanitize_and_validate_strict_handoff` enforces exact top-level `STRICT_HANDOFF_KEYS` (`entries`, `records`, `history`) via `draft.to_strict_dict()` (raising `HarnessAbort` on mismatch), strips item-level metadata keys (`source_call_id`, `prompt_sha256`, `model_reasoning`, `_provenance`), normalizes string `because` values to lists, and calls `ProvenanceLedger.verify_handoff_coverage`; `write_strict_handoff` persists canonical UTF-8 JSON to the caller-supplied path.

## Relationships

Composes and re-exports `handoff.HandoffDraft`, `assembler_families.sync_family_member_routes`, `assembler_examined.sync_attached_invariant_covers`, `assembler_examined.sync_family_assigned_examined`, and `assembler_repair` (`validate_repair_patch_keys`, `apply_repair_patch_guarded`, `sanitize_new_record_admission_criteria`). Called by `orchestrator.py` and `phases/phase4_commit.py`.

## Evidence

- `namespace_call_entries`, `detect_cross_phase_conflicts`, `sanitize_and_validate_strict_handoff`, and `write_strict_handoff` enforce strict three-section handoffs backed by provenance coverage. [1]
