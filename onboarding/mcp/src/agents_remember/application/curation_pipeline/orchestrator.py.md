# mcp/src/agents_remember/application/curation_pipeline/orchestrator.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Top-level entry point (`run_curation_pipeline`) ordering Stages 0–3, writing caller-supplied run receipts (`llm_calls.jsonl`, `run_provenance.json`, `handoff.json`) under `cfg.out_dir`, and always closing the backend and flushing provenance even on aborts or unexpected exceptions.

## Code Commentary

`run_curation_pipeline(cfg, *, backend=None, bridge=None, fail_fast=False)` removes any stale `handoff.json` before starting, wires `InProcessARBridge`, `build_backend` (via `load_agentic_settings` when no backend is injected), `build_system_contract()`, `BatchModelClient` (passing `cfg.event_sink`), `HandoffDraft`, and `ProvenanceLedger`, emits `run_started`, wraps Stages 0–3 in `_timed_env` / `_timed` (`stage_started` / `stage_completed`), executes `run_stage0` through `run_stage3` via `_execute_stages` (re-raising unexpected exceptions when `fail_fast=True`), and persists the durable Round-1 `post_mqc_checkpoint.json` (setting `CurationRunResult.checkpoint_path`) with captured live code and memory candidate trees. Its `finally` block delegates through `_finalize_run` to `_finalize_repair_run(_FinalizeState, out)` (shared with scoped review-repair runs and supporting cross-process `prior_logged_call_ids`), which isolates `backend.profile_fingerprint()`, `client.close()`, and `_flush_outputs` so `llm_calls.jsonl` and `run_provenance.json` (pinning `contractSha256`, `profileFingerprint`, `telemetry` including optional `hostSeat` session telemetry, and `bridgeStats`) always flush and emit `round_finished` even if a backend close or abort-path handoff write fails.


`CurationRunResult` records `computation_ok`, `evidence_flushed`, `inner_seats_archived`, and optional `handoff_delivered` distinctly (serialized in `run_provenance.json`). `run_curation_pipeline` catches `TerminationRequested` cleanly (recording `stop_reason='terminated'`, attaching `exc.run_result = result`, running `_finalize_run`, and re-raising `TerminationRequested`), and `_finalize_run` delegates to `_reconcile_finalize_status` so an evidence flush failure (`evidence_flush_failed`) or remaining `backend.owed_seat_ids` (`inner_seat_archive_owed`) flips `ok=False` without hiding `computationOk`.

## Relationships

Composes `ar_bridge.InProcessARBridge`, `backends.factory.build_backend`, `kernel.agentic_settings.load_agentic_settings`, `prompts.build_system_contract`, `batching.BatchModelClient`, `assembler.{HandoffDraft,ProvenanceLedger,write_strict_handoff}`, `stage0_prep`, `stage1_cards`, `stage2_knowledge`, and `stage3_publish`. Invoked by `cli/curate.py` and `cli/curate_execution.py`.

## Evidence

- `run_curation_pipeline`, `_execute_stages`, `_timed`, `_finalize_run`, and `_finalize_repair_run` execute Stages 0–3, emit `run_started`/`stage_started`/`stage_completed`/`round_finished` telemetry via `cfg.event_sink`, and unconditionally close the backend and flush `llm_calls.jsonl` and `run_provenance.json`. [1]
