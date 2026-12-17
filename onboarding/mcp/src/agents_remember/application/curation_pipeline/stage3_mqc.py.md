# mcp/src/agents_remember/application/curation_pipeline/stage3_mqc.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements Stage 3 pre-write deterministic alignment orchestration, structured MQC gate checks, dual-bound MQC finding batching, copy-and-promote transactional incremental MQC commits, and zero-LLM `R80.7` / added-covers guards.

## Code Commentary

`_run_prewrite_alignments` deduplicates family members (`_dedupe_family_members`) and runs the deterministic `alignments.py` guards while passing `allow_disposition_flip=not enforce_flip_ban` so post-patch alignments cannot bypass the disposition-flip ban. `_run_mqc_gate` calls `_check_mqc` (which invokes `bridge.memory_quality_check` and emits a `gate_checked` event with `gate="memory_quality_check"`, `ok`, `blockingCount`, and `status` through `ctx.cfg.event_sink`), extracts structured findings via `ar_bridge.extract_structured_mqc_findings`, attempts zero-LLM `_try_r80_7_relocation` and `_try_added_covers_guard` (mutating a deep copy before committing), and packs remaining findings via `_pack_mqc_finding_batches` (respecting `system_prompt` overhead and `backend.max_items_per_batch`). `_stage_and_commit_mqc_patch` validates patch record keys (`_check_patch_record_keys`), `because` lists (`_check_patch_because_errors`), and history rows (`_check_patch_history_rows`), applies patches to a deep copy of `ctx.draft` and `ctx.provenance`, writes a unique per-call incremental handoff file, and promotes the copy only if `write_handoff(commit=True)` succeeds; exhaustion aborts `MQC_REPAIR_EXHAUSTED`.

## Relationships

Invoked by `stage3_publish.py`; shares context types and rejudgment helpers with `stage3_rejudge.py`; uses `alignments.py`, `ar_bridge.py`, `assembler.py`, `batching.py`, `card_editor.py`, and `prompts.py`.

## Evidence

- `_run_prewrite_alignments`, `_run_mqc_gate`, `_check_mqc` (emitting `gate_checked`), `_pack_mqc_finding_batches`, `_stage_and_commit_mqc_patch`, and `_try_added_covers_guard` enforce structured MQC closure, transactional incremental commits, and flip-ban-safe alignments. [1]
