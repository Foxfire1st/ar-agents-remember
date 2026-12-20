# mcp/src/agents_remember/application/curation_pipeline/assembler.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Owns in-memory handoff drafting (`HandoffDraft`), provenance and baseline-disposition tracking (`ProvenanceLedger`, `DispositionFlipRecord`), call-scoped handle namespacing, guarded repair-patch application under the multi-round disposition-flip ban, and strict three-section handoff serialization (`write_strict_handoff`).

## Code Commentary

`HandoffDraft` holds `entries`, `records`, and `history`, blocking unauthorized disposition flips in `upsert_history` and merging stronger verdicts via `merge_history_rows` / `verdict_strength`. `ProvenanceLedger` records every emitted item (`ProvenanceItem`), deterministic alignment, and authorized flip (`DispositionFlipRecord`), snapshots `baseline_dispositions` before Stage 3 repair, and enforces coverage via `verify_handoff_coverage`. `namespace_call_entries` namespaces per-call `entries` and rewrites `handoff:` handles into collision-free identifiers. `register_emitted` normalizes records (`deterministic_record_key`, `normalize_record_for_handoff`) and history rows (`normalize_history_row_for_handoff`) into the draft and ledger. `apply_repair_patch_guarded` enforces `detect_unauthorized_disposition_flips` against baseline dispositions so multi-round repairs cannot silently flip dispositions without a fresh Stage 2A rejudgment. `write_strict_handoff` enforces `STRICT_HANDOFF_KEYS`, strips item metadata, normalizes string `because` values to lists, verifies provenance coverage, and writes canonical UTF-8 JSON.

## Relationships

Consumed by `orchestrator.py`, `alignments.py`, `post_mqc_checkpoint.py`, `stage1/card_repair.py`, `stage2/{knowledge,knowledge_validation,relations}.py`, and `stage3/{publish,mqc,rejudge,review_repair}.py`.

## Evidence

- `HandoffDraft`, `ProvenanceLedger`, `namespace_call_entries`, `apply_repair_patch_guarded`, and `write_strict_handoff` enforce strict three-section handoffs, multi-round disposition-flip blocking, and provenance coverage. [1]
