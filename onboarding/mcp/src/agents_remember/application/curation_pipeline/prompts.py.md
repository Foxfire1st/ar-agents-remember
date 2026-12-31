# mcp/src/agents_remember/application/curation_pipeline/prompts.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Builds the canonical JSON-pipeline system contract (generating closed AR vocabularies directly from AR model/writer literals), performs zero-regex field-aware canonicalization (`sanitize_prompt_text`, `sanitize_prompt_value`) scrubbing `strip_roots` and normalizing volatile metadata digests/timestamps while preserving source evidence verbatim, and renders structured prompts for Stages 1–3.

## Code Commentary

`CANONICAL_VOCABULARIES` derives closed effect, disposition, criterion/admission, realization-role, weakness-kind, writer-owned, `stands_on_patch`, and handoff vocabularies directly from `models.knowledge.effect`, `models.knowledge_files`, `models.lifecycles.curator_coherence`, `application.knowledge_writer.{handoff,record_keep,stands_on_patch}`, and `config.STRICT_HANDOFF_KEYS` instead of loading raw skill Markdown from disk, while `SOURCE_LOCATOR_SHAPES` (`prompts.py:43-76`) separately renders locator shapes for `STANDS_ON_LINK_SHAPES_NOTE` and `ENTRY_KEEP_NOTE`. `build_system_contract` renders the compact JSON-only contract (including Stage 1 typed `CardDecision` rules forbidding GFM citation tables, `[N]` markers, URI scheme prefixes, and new `add_citations` without `reference_number` on `overview.md`) and `contract_sha256` fingerprints it for `run_provenance.json`. With zero regexes, `sanitize_prompt_text` replaces configured `strip_roots` with `<root>`, while `sanitize_prompt_value` preserves `_PRESERVED_CONTENT_KEYS` (including `diffs`, `source_diffs`, `assessments`, `attributions`, `basis`, and `proposition`) verbatim via `_sort_verbatim`, normalizes `_VOLATILE_META_KEYS` via `_norm_volatile_scalar` (replacing bare 64-hex digests with `<sha>` and ISO timestamp-shaped strings of `>= 19` chars with `'-'` at `[4],[7]` and `'T'`/`' '` at `[10]` with `<ts>`, leaving plain 10-char ISO dates untouched), and applies `sanitize_prompt_text` to other string values so prompts stay byte-identical across worktree roots without altering source evidence. Stage builders cover Stage 1 typed `CardDecision` prompts (`build_stage1_cards_prompt` placing stable `--- CARDS ---` ahead of variable `Expected cards:` / `SCOPE:` / `CHUNK:` / `PREVIOUS ERROR:` tails for KV-cache prefix stability, supporting mixed `section_edits` + `revise_notes` in one `action="update"` while instructing models not to re-author/withdraw `required_note_refs`, and instructing strict compliance with `allowed_actions` and `exists=false` without regexes), Stage 2A knowledge (`build_stage2a_knowledge_prompt` with `StagePromptContext`), Stage 2B relations/dependents/generic (`build_stage2b_prompt`, lifting static `family_briefs` ahead of variable items via `_lift_family_briefs`), Stage 3 writer/MQC repair (`build_stage3_repair_prompt`, directing models to stay within authorized scope while pinning `invariant`/`family`-only `keep`, `ASM-id`/`assumption` record shapes, and explicit new-entry vs record shapes), and Stage 3 coherence (`build_stage3_coherence_prompt`, instructing rationales to ground strictly in `changed_route_sources`, `changed_backing_sources`, and `source_diff_excerpt` without extrapolating omitted files or lines).

## Relationships

Imports canonical vocabularies from `models.knowledge.effect`, `models.knowledge_files.{history,history_consolidation,records,shapes,sidecars}`, `models.lifecycles.curator_coherence`, and `application.knowledge_writer.{handoff,record_keep,stands_on_patch}`, plus `config.STRICT_HANDOFF_KEYS` and `stage1.renderer.HeadingSection`. Called by `orchestrator.py`, `batching.py`, `stage0/prep.py`, `stage1/cards.py`, `stage2/knowledge.py`, `stage2/relations.py`, `stage3/publish.py`, `stage3/mqc.py`, `stage3/coherence.py`, and `stage3/rejudge.py`.

## Evidence

- `CANONICAL_VOCABULARIES`, `build_system_contract`, `contract_sha256`, and `sanitize_prompt_value` generate AR-literal contracts aligned with typed validators and zero-regex field-aware deterministic prompts (preserving `_PRESERVED_CONTENT_KEYS` and normalizing `_VOLATILE_META_KEYS`). [1]

- Structured prompt builders render Stage 1 typed cards (including static-first `allowed_actions` and `exists=false` guidance in `build_stage1_cards_prompt`), Stage 2A knowledge, Stage 2B relations/dependents (with static-first lifted family briefs), Stage 3 repair (including `ASM-id` / `assumption` guidance and `invariant`/`family`-only `keep`), and Stage 3 coherence prompts grounded in structured truth fields. [2]
