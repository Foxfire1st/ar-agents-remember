# mcp/src/agents_remember/application/curation_pipeline/handoff.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Provides `HandoffDraft`, the mutable in-memory handoff container (`entries`, `records`, `history`) mutated across Phases 1–5 with normalized key/subject upsert and removal.

## Code Commentary

`HandoffDraft` strips whitespace on entry `id`, record `key`/`id`, and history `subject` identities when upserting or removing rows so padded duplicates cannot bypass conflict or flip checks, and renders strict three-key dicts via `to_strict_dict()`.

## Relationships

Uses `config.STRICT_HANDOFF_KEYS`. Shared by `orchestrator.py`, `assembler*.py`, and `phases/*` via `PhaseRun.draft`.

## Evidence

- `HandoffDraft` manages stripped-key upserts, removals, and strict three-section export. [1]
