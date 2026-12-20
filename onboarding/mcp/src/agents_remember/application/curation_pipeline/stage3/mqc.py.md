# mcp/src/agents_remember/application/curation_pipeline/stage3/mqc.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements Stage 3 pre-write deterministic alignment orchestration, structured MQC gate checks, dual-bound halving MQC finding repair batches, copy-and-promote transactional incremental MQC commits, and zero-LLM `R80.7` / added-covers guards.

## Code Commentary

`_run_prewrite_alignments` deduplicates family members (`_dedupe_family_members`) and runs the deterministic `alignments.py` guards while passing `allow_disposition_flip=not enforce_flip_ban` so post-patch alignments cannot bypass the disposition-flip ban. `_run_mqc_gate` calls `_check_mqc` (invoking `ctx.bridge.memory_quality_check()`, which evaluates isolated scratch MQC inside a `MemoryTransaction` or live MQC otherwise, and emitting a `gate_checked` event with `gate="memory_quality_check"`, `ok`, `blockingCount`, and `status` through `ctx.cfg.event_sink`), extracts structured findings via `ar_bridge.extract_structured_mqc_findings`, attempts zero-LLM `_try_r80_7_relocation` (writing relocated overview Markdown directly and running `citation_fix` plus `_refresh_route_index`) and `_try_added_covers_guard` (mutating a deep copy of the target history row before committing), and repairs remaining findings via `_run_one_mqc_repair_round` — packing findings with `_pack_mqc_finding_batches` (respecting `system_prompt` overhead and `client.max_items_per_batch`) and executing each batch through `batching.run_halving_batches` (`_run_one_mqc_repair_batch`).

`_stage_and_commit_mqc_patch` runs after `_check_patch_record_keys` (which validates record keys, undefined `handoff:` handles, `because` lists via `_check_patch_because_errors`, and entry/history shapes via `_check_patch_history_rows` emitting typed `to_validation_problem()` diagnostics), stages patches against deep-copied `ctx.draft` and `ctx.stage2.invariant_outcomes` with shallow `ProvenanceLedger` container copies, writes a unique per-call incremental handoff file under `cfg.out_dir` (`_commit_mqc_incremental`), propagates newly appended alignment diagnostics back into `ctx.provenance.deterministic_alignments` whenever `_commit_mqc_incremental` returns (including returned commit problems; a post-alignment flip ban can return before extending the original ledger), and promotes the staged draft/provenance/outcomes (`_promote_staged_mqc_state`) only if `write_handoff(commit=True)` succeeds; exhaustion aborts `MQC_REPAIR_EXHAUSTED`.

## Relationships

Invoked by `stage3/publish.py` and `stage3/review_repair.py`; shares context types and rejudgment helpers with `stage3/rejudge.py`; uses `alignments.py`, `ar_bridge.py`, `assembler.py`, `batching.py`, `card_editor.py`, `prompts.py`, and `stage1/cards.py`.

## Evidence

- `_run_prewrite_alignments`, `_run_mqc_gate`, and `_check_mqc` run flip-ban-safe alignments, evaluate MQC via `ctx.bridge.memory_quality_check`, emit `gate_checked` telemetry, and drive zero-LLM guards plus bounded MQC repair rounds. [1]
- `_check_patch_record_keys`, `_check_patch_history_rows`, `_commit_mqc_incremental`, and `_stage_and_commit_mqc_patch` validate patch keys and typed handoff shape problems and perform copy-and-promote transactional incremental MQC commits. [2]
- `_pack_mqc_finding_batches`, `_run_one_mqc_repair_batch`, `_run_one_mqc_repair_round`, `_try_r80_7_relocation`, and `_try_added_covers_guard` pack and halve MQC finding batches via `run_halving_batches` and apply zero-LLM `R80.7` and added-covers guards. [3]
