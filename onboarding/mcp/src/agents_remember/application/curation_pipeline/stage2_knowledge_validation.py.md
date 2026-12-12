# mcp/src/agents_remember/application/curation_pipeline/stage2_knowledge_validation.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Validates Stage 2A invariant, same-file, and unexplained-hunk model replies, entry target/locator shapes, `keep` field normalization, admission criteria, and verbatim record quote corpora directly against AR's canonical models.

## Code Commentary

`_validate_invariant_reply`, `_validate_same_file_reply`, and `_validate_unexplained_reply` collect all structural and schema errors without short-circuiting so single-item re-ask receives complete error diagnostics. Validates dispositions, `normalize_invariant_effect` (requiring explicit `effect` on `changed` rows without silent coercion), `because` shapes, target locators (`_validate_entry_targets`), `keep` field hygiene (`_normalize_unchanged_entry_keep`), and new-invariant admission fields (`_validate_author_entry`) against `models.knowledge.effect.ADMITTED_EFFECT_LABELS`, `application.knowledge_writer.{handoff,record_keep}`, and `prompts.{ENTRY_KEEP_NOTE,INVARIANT_CRITERIA,LEAF_INVARIANT_DISPOSITIONS}`. `quote_corpus` builds the verbatim record text corpus checked by `batching.validate_quote_grounding`.

## Relationships

Companion validation module imported and re-exported by `stage2_knowledge.py`.

## Evidence

- `_validate_invariant_reply`, `_validate_same_file_reply`, `_validate_unexplained_reply`, `_validate_author_entry`, and `quote_corpus` validate Stage 2A outputs against canonical AR schemas. [1]
