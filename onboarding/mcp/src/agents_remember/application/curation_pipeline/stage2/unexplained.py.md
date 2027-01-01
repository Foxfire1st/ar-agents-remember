# mcp/src/agents_remember/application/curation_pipeline/stage2/unexplained.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Centralizes zero-regex, zero-write Stage 2A quote-grounding helpers (`quote_corpus`, `_norm_keep`, `_grounded`), unexplained-hunk worklist collection (`_collect_unexplained_items`), admission-enforcing reply validation (`_allowed_unexplained_decisions`, `_validate_unexplained`), and per-target path-checked attach grounding (`_attach_entries_grounded`).

## Code Commentary

`quote_corpus` flattens brief and base record text (`title`, `statement`, `applicability`, `conditions`, `exclusions`, `proofs`) for normalized quote verification in `_grounded` via `batching.validate_quote_grounding`. `_norm_keep` injects `keep: ["statement"]` (logging `inject_keep_statement` to `ProvenanceLedger.deterministic_alignments`) when an attaching entry with `invariant_id` omits both `statement` and `keep`.

`_allowed_unexplained_decisions` enforces `knowledge_worklist.unexplained` admissions: when `deleteOnly is True`, it returns `("no_invariant",)` exclusively (forbidding `author` and `attach`); otherwise it filters `_UNEXPLAINED_DECISIONS` by `item.admits` / `facts.admits`. `_validate_unexplained` rejects unadmitted decisions (`unadmitted_decision`), non-list entry/record/history shapes (`_check_map_lists`), spoofed `remove` keys (`dependent_removal.check_forbidden_record_removes`), stray entries/records on `no_invariant`, missing admission or `invariant_id` conflicts on `author`/`attach` (`_check_unexp_entry`), and delegates full shape validation to `dtos.validate_handoff_payload_problems`. `_collect_unexplained_items` deduplicates covered `unexplainedHunks` and worklist items by canonical `rowSubject` (`_canonical_unexp_row_subject`) and `identicalGroupId`, preserves `deleteOnly`/`admits` in `facts`, resolves clamped diffs via `bundle_gate.resolve_stage2_hunk_diff`, and strips clamped `diffText` from prompt facts. `_attach_entries_grounded` verifies that every `attach` entry target path matches the hunk path and that its diff and record quotes ground against the hunk's full diff and target invariant corpus.

## Relationships

Imported and re-exported by `stage2/knowledge.py` (`_run_unexplained` and `prepare_invariant_payload`); uses `batching.py`, `bundle_gate.py`, `draft.py`, `stage2/{closure,dependent_removal,dtos}.py`, and `models/knowledge_files/unexplained.py`.

## Evidence

- `quote_corpus`, `_norm_keep`, `_grounded`, `_allowed_unexplained_decisions`, and `_validate_unexplained` enforce normalized quote grounding, inject default `keep: ["statement"]` on attach entries, restrict covered delete-only unexplained hunks strictly to `no_invariant`, and reject unadmitted decisions or spoofed `remove` keys. [1]
- `_collect_unexplained_items` and `_attach_entries_grounded` deduplicate covered unexplained hunks across `identicalGroupId` groups, resolve clamped diffs via `bundle_gate.resolve_stage2_hunk_diff` while preserving `deleteOnly`/`admits`, and verify per-target path and hunk-scoped quote grounding for `attach` entries. [2]
