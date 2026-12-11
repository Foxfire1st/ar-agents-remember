# mcp/src/agents_remember/application/curation_pipeline/orchestrator.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Top-level entry point (`run_curation_pipeline`) ordering Phases 0–5, writing only caller-supplied output artifacts (`llm_calls.jsonl`, `run_provenance.json`, `handoff.json`), and flushing receipts even on aborts or unexpected exceptions.

## Code Commentary

`run_curation_pipeline` removes any stale `handoff.json` before starting, wires `InProcessARBridge`, `ProvenanceLedger`, and `PipelineModelClient` (passing `cfg.llm.max_tokens` and constructing a backend via `build_backend` when none is supplied), and executes `run_phase0` through `run_phase5` (honoring `cfg.skip_phase4_5`). Its `finally` block always assigns `result.phases`, closes the model client, writes `llm_calls.jsonl` and `run_provenance.json` (including `toolStats.bridge` from `bridge.stats.summary()`), and guards abort-path handoff writes so receipts still flush when an aborted draft fails strict provenance verification.

## Relationships

Composes `ar_bridge.InProcessARBridge`, `backends.factory.build_backend`, `kernel.agentic_settings.load_agentic_settings`, `assembler.write_strict_handoff`, `provenance.ProvenanceLedger`, and `phases.phase0_prep..phase5_gates`.

## Evidence

- `run_curation_pipeline` removes stale `handoff.json`, executes Phases 0–5, and flushes `llm_calls.jsonl`, `run_provenance.json`, and `toolStats.bridge` in `finally`. [1]
