# mcp/src/agents_remember/application/curation_pipeline/prompts.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Builds the canonical JSON-pipeline system contract (generating closed AR vocabularies directly from AR model/writer literals), scrubs paths/digests/UUIDs/timestamps for deterministic prompts (`sanitize_prompt_text`, `sanitize_prompt_value`), and renders structured prompts for Stages 1–3.

## Code Commentary

`CANONICAL_VOCABULARIES` derives closed effect, disposition, locator, `stands_on_patch`, and admission vocabularies directly from `models.knowledge_files`, `models.lifecycles.curator_coherence`, and `application.knowledge_writer.stands_on_patch` instead of loading raw skill Markdown from disk. `build_system_contract` renders the compact JSON-only contract and `contract_sha256` fingerprints it for `run_provenance.json`. `sanitize_prompt_text` and `sanitize_prompt_value` strip host paths, temp roots, hex digests (preserving `hunk:` / `hunk:sha256:` subjects), UUIDs, and ISO timestamps across all stage and repair prompts (while preserving verbatim keys in `_VERBATIM_PROMPT_KEYS` via `_sort_verbatim_value`) so prompts remain byte-identical across worktree roots. Stage builders cover Stage 1 cards (`build_stage1_cards_prompt`), Stage 2A knowledge (`build_stage2a_knowledge_prompt`), Stage 2B relations/dependents/generic (`build_stage2b_prompt`), Stage 3 writer/MQC repair (`build_stage3_repair_prompt`), and Stage 3 coherence (`build_stage3_coherence_prompt`).

## Relationships

Imports canonical vocabularies from `models.knowledge.effect`, `models.knowledge_files.{history,history_consolidation,records,shapes,sidecars}`, `models.lifecycles.curator_coherence`, and `application.knowledge_writer.{handoff,record_keep,stands_on_patch}`. Called by `orchestrator.py`, `batching.py`, `stage1/cards.py`, `stage1/card_repair.py`, `stage2/knowledge.py`, `stage2/relations.py`, `stage3/publish.py`, `stage3/mqc.py`, `stage3/coherence.py`, `stage3/rejudge.py`, and `stage3/review_repair.py`.

## Evidence

- `CANONICAL_VOCABULARIES`, `build_system_contract`, `contract_sha256`, and `sanitize_prompt_value` generate AR-literal contracts and deterministic root-scrubbed prompt inputs (preserving `_VERBATIM_PROMPT_KEYS`). [1]
- Structured prompt builders render Stage 1 cards, Stage 2A knowledge, Stage 2B relations/dependents, Stage 3 repair, and Stage 3 coherence prompts. [2]
