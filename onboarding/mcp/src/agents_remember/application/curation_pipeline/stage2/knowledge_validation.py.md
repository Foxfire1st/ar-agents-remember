# mcp/src/agents_remember/application/curation_pipeline/stage2/knowledge_validation.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Validates Stage 2A invariant, same-file, and unexplained-hunk model replies, entry target/locator shapes, `keep` field normalization, admission criteria, and record quote corpora directly against AR's canonical models.

## Code Commentary

`_validate_invariant_reply`, `_validate_same_file_reply`, and `_validate_unexplained_reply` return immediately on an invalid top-level disposition, verdict, or decision, and otherwise aggregate top-level error categories into a `"; "`-joined diagnostic (while nested helpers such as `_validate_entry_shape`, `_validate_attach_entries`, and `_validate_unexplained_payload` short-circuit on their first sub-error). Validates dispositions, `normalize_invariant_effect` (requiring explicit `effect` on `changed` rows without silent coercion), `because` shapes, target locators (`_validate_entry_targets`), `keep` field hygiene (`_normalize_unchanged_entry_keep`), `no_invariant` payload rejection (`_validate_unexplained_payload` rejecting `entries[]`/`records[]` on `no_invariant`, distinct from `stage2/knowledge.py` clearing ungrounded `attach` payloads), and new-invariant admission fields (`_validate_author_entry`) against `models.knowledge.effect.ADMITTED_EFFECT_LABELS`, `application.knowledge_writer.{handoff,record_keep}`, and `prompts.{ENTRY_KEEP_NOTE,INVARIANT_CRITERIA,LEAF_INVARIANT_DISPOSITIONS}`. `quote_corpus` builds the record text corpus checked by `batching.validate_quote_grounding`.

## Relationships

Companion validation module imported and re-exported by `stage2/knowledge.py`.

## Evidence

- `_validate_invariant_reply`, `normalize_invariant_effect`, and `_validate_same_file_reply` validate invariant and same-file dispositions, explicit `changed` effects, quote grounding, entries, and `because` fields. [1]
- `_validate_entry_targets`, `_normalize_unchanged_entry_keep`, `_validate_entry_shape`, `_validate_author_entry`, `_validate_unexplained_reply`, and `quote_corpus` validate entry targets, `keep` fields, author admission criteria, unexplained payloads (rejecting payloads on `no_invariant`), and record quote corpora. [2]
