# mcp/src/agents_remember/application/curation_pipeline/phases/phase2_map_reduce.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements the Step 3C bounded map-reduce fallback (`run_phase2b_map_reduce`) for oversized Phase 2b invariant slices.

## Code Commentary

Splits hunks by anchor intersection (`split_hunks_realization_vs_proof`), maps non-anchor hunks first, keeps realization and unclear hunks verbatim, and progressively compacts sidecar entries, scopes verified test node IDs, and maps proof hunks when synthesis exceeds `compact_cap`. Honors `compute_phase2b_verbatim_synth_cap` and aborts fail-closed with `StopReason.SLICE_OVERFLOW` if verbatim synthesis still exceeds `verbatim_cap`, returning `(synthesis_call, parent_call_ids)`.

## Relationships

Uses `config.compute_phase2b_verbatim_synth_cap`, `phase2_support`, `prompt_requests`, and `prompts`. Called by `phases/phase2_knowledge.py`.

## Evidence

- `run_phase2b_map_reduce` runs bounded hunk, sidecar, and proof map-reduce within `compute_phase2b_verbatim_synth_cap` and fails closed on `SLICE_OVERFLOW`. [1]
