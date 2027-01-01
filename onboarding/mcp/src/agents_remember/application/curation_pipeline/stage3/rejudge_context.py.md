# mcp/src/agents_remember/application/curation_pipeline/stage3/rejudge_context.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Centralizes zero-regex Stage 3 per-subject cover-evidence resolution (`SubjectCoverEvidence`, `resolve_subject_cover_evidence`, `collect_stage3_owned_map`), bundle/checkpoint cover-map merging (`merge_checkpoint_cover_maps`), `PackedBatchSpec` exact real-prompt batch packing and dynamic per-iteration repacking (`pack_exact_batches`, `run_packed_batches_impl`, `fit_feedback_list_to_budget`), retained draft target/proof diff path collection, and `reportOnly`-aware reply problem deduplication (`extract_reply_problems`).

## Code Commentary

`extract_reply_problems` filters `reportOnly` violations (and matching `validationProblems`), deduplicating `validationProblems`, `problems`, and `violations` via `_prob_dedup_keys` and ASCII-digit `_parse_legacy_where`. `extract_bundle_cover_maps` extracts sorted `owned_entry_ids` (unioning prior-pass `bundle_gate.knowledge_change_anchor_ids`) and canonical `COVERING_CLASSES`-filtered `required_cover_ids` (passing `facts` so prior-pass `added`/`retired`/`reanchored` entries are included) per `INV-*` from `linkedItems` and `obligations.worklistItems` (preserving `required_cover_ids` regardless of `satisfiedBy`), and `merge_checkpoint_cover_maps` unions Stage 2 persisted maps, live bundle maps, and onboarding-wide sibling realizations (across the union of `invariant_outcomes` and `stored_base_by_id` subjects via `memory_root`/`sidecar_index`) for `post_mqc_checkpoint.py`. `draft_entry_paths_for_subject` collects normalized `target[].path` and `proofs[].test` file paths from retained draft entries for `inv_id` so rejudgment diffs include newly created target files. `sidecar_owned_entry_ids` and `collect_stage3_owned_map` delegate confined sidecar ownership lookup to `stage3/sidecar_index.py` (`CommittedSidecarIndex`, `validate_candidate_sidecars`, `scan_owned_entries_by_invariant`), reusing `ctx.sidecar_index` when complete so Stage 3 rounds perform at most one onboarding scan. `resolve_subject_cover_evidence` derives `owned_entry_ids` strictly from post-Stage-1 bundle, Stage 2 checkpoint maps, and confined scratch sidecars (never echoing mutable `ex.covers`, and subtracting draft handles), derives `required_cover_ids` separately, and derives `existing_handoff_handles` via `owned_handoff_handles_for_subject(..., require_sidecar=True)`.

`PackedBatchSpec`, `pack_exact_batches`, and `run_packed_batches_impl` budget Stage 3 batches against actual rendered prompts (`render_item`, `render_batch`, `extra_overhead`), checking `sys_tok + count_tokens(render_batch(queue[0])) > client.prompt_budget` unconditionally on every loop iteration and repacking remaining queued items whenever dynamic overhead (such as growing `previous_write_refusals`) causes a queued batch to exceed budget. `fit_feedback_list_to_budget` (backed by `_trim_single_feedback`) drops oldest feedback entries or trims the newest entry to keep attempt-2 MQC and coherence retry prompts inside `client.prompt_budget`, aborting `StopReason.SLICE_OVERFLOW` (`overflow_kind="prompt_budget"`) before dispatch when even zero feedback exceeds budget.

## Relationships

Consumed by `stage3/rejudge.py`, `stage3/publish.py`, `stage3/mqc.py`, `stage3/mqc_findings.py`, `stage3/coherence.py`, and `post_mqc_checkpoint.py`. Uses `stage3/sidecar_index.py`, `backends/token_gate.py`, `batching.py`, `config.py`, `draft.py`, `prompts.py`, `stage2/closure.py`, and `stage2/dtos.py::owned_handoff_handles_for_subject`.

## Evidence

- `_parse_legacy_where`, `_prob_dedup_keys`, and `extract_reply_problems` filter `reportOnly` findings and deduplicate typed `validationProblems`, `problems`, and `violations` with zero regexes and ASCII-digit index parsing. [1]

- `extract_bundle_cover_maps`, `merge_checkpoint_cover_maps`, `draft_entry_paths_for_subject`, `sidecar_owned_entry_ids`, `resolve_subject_cover_evidence`, `collect_stage3_owned_map`, `PackedBatchSpec`, `pack_exact_batches`, `run_packed_batches_impl`, and `fit_feedback_list_to_budget` derive authoritative Stage 3 cover ownership via `stage3/sidecar_index.py` (unioning `invariant_outcomes` and `stored_base_by_id` in checkpoints), pack batches against measured rendered prompts with unconditional per-iteration repacking, and fit attempt-2 retry feedback to `prompt_budget`. [2]
