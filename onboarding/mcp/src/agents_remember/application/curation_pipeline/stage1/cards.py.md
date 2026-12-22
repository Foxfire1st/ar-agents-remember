# mcp/src/agents_remember/application/curation_pipeline/stage1/cards.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Orchestrates Stage 1 onboarding card curation using typed `CardDecision` outputs rendered deterministically via `stage1/renderer.py` and applied in scratch via `apply.py`, processing small cards in dual-bound coarse batches and large or high-stale-ref cards in output-bounded stale-ref or heading-anchor chunks while keeping whole-card verbatim context and zero line slicing, alongside Pass-2 `citation_fix` verification, onboarding trace emission, and `run_scoped_card_directives`.

## Code Commentary

`run_stage1` collects all cards with stale judgment anchors or open `onboarding_trace` items (`collect_stage1_targets`), fetches untruncated judgment anchors via `bridge.untruncated_judgment_anchors` whenever the bundle clamped them (`_resolve_anchors`, falling back to `judgmentRefs` union if untruncated fetch returns empty), and sizes each card's full Stage 1 prompt against `client.prompt_budget` (`_fit_card_diffs`, iteratively replacing the longest attached diff with a provenance-logged summary until prompt tokens fit or that longest diff is already its summary, which can stop before summarizing shorter raw diffs and without guaranteeing fit). All Stage 1 mutations run inside `apply.shared_card_authoring_scope(code_root)`. Large non-shared cards (`_needs_chunked`) run through `_process_large_card` *before* small shared-prefix cards (`_process_small_cards` via `execute_batched_items`) so `stage0.shared_prefix` remains KV-cache hot entering Stage 2A; `_process_large_card` takes mutually exclusive branches: stale-ref chunks (`chunk_stale_refs`, `scope=(None, ch)`) when `need_ref_chunks` holds, a single unchunked `_execute_work` when no `##` sections exist, or contiguous `##` heading-range chunks (`pack_heading_ranges`, `scope=(grp, None)`). Individual replies are validated in `_parse_and_plan` after verifying target identity and popping the response `id` before `CardDecision` and `renderer.plan_card_decision` (`CardPlanScope`), and applied via `_apply_and_record` (`apply.apply_card_plan`, preserving prior mutating `card_judgments` actions across subsequent unchanged passes). When `edited_cards | created_cards` is non-empty, `run_stage1` runs bounded Pass-2 `citation_fix` verification and repair (`_verify_pass2_citations` / `citation_fix_clean`, capped by `max_card_repair_rounds`), and unconditionally runs the final `post_stage1_bundle` rebuild/validation and `_emit_onboarding_traces` (which uses `_is_counted` to downgrade uncounted `updated` outcomes to `no_impact`). `run_scoped_card_directives` applies `delete_cards` directly without LLM calls (aborting `REPAIR_EXHAUSTED` on failure) and executes `edit_cards`/`revise_notes` directly via `_execute_work` (`phase="stage1_scoped_repair"`, without `_needs_chunked` chunking).

## Relationships

Uses `stage1/renderer.py`, `apply.py`, `batching.py`, `config.py`, `draft.py`, `prompts.py`, `ar_bridge.py`, and `stage0/prep.py`. `run_stage1` is invoked by `orchestrator._run_stages_body`, and `run_scoped_card_directives` is invoked by `repair/scoped_repair.py::_apply_directives_in_tx`.

## Evidence

- `run_stage1`, `collect_stage1_targets`, `_resolve_anchors`, and `_fit_card_diffs` collect Stage 1 targets, fetch untruncated judgment anchors, order large non-shared cards ahead of small shared-prefix cards to keep the KV-cache prefix warm into Stage 2A, and iteratively summarize the longest attached diff in provenance when a card's full Stage 1 prompt exceeds `prompt_budget` (stopping when the longest summary repeats, without guaranteeing fit). [1]
- `_needs_chunked`, `_process_small_cards`, `_process_large_card`, `_parse_and_plan`, and `_execute_work` route large or high-stale-ref cards to output-bounded stale-ref or heading-range chunks ahead of small-card dual-bound batches rendered via `plan_card_decision` and applied via `apply_card_plan`. [2]
- `citation_fix_clean`, `_emit_onboarding_traces`, `_verify_pass2_citations`, and `run_scoped_card_directives` enforce bounded Pass-2 `citation_fix` verification, onboarding trace emission with uncounted-edit downgrade, and confined scoped review-repair card directives. [3]
