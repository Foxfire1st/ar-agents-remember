# skills/l-01-agent-lifecycles/reference/curator/knowledge-ingest.md

## Governing Overview

[overview](../../overview.md)

## Purpose

The Curator's rules for preparing and ingesting authored knowledge: target explanations, the plan-to-write sequence and the semantic scope the Curator supplies.

## Code Commentary

The reconciliation's requirement-shaped items are authored knowledge, not onboarding prose. The file links the hand-off list's producer entry contract, the Curator's authored keys and the writer's input sections at their actions. Every target needs its own authored `rationale`; `role` is optional, and the writer neither generates a rationale nor admits an unexplained target. The writer writes records under `knowledge/`, `realizes` and `proves` sidecar entries and the leaf's history file; command-line runs that decide or write first bind the serving build, and the ingest result is read through the publication-report detail. `knowledge_write` and `knowledge-ingest` resolve `<enclosure>/knowledge-worklist.json` on demand in memory without persisting it (`memory_quality_check` and `agents-remember knowledge-worklist` own persistence). Call `knowledge_write` directly with `commit: true` when ready (validation is atomic and writes nothing on refusal; reserve `commit: false` for exploratory checks). An entry of an existing invariant whose meaning is unchanged quotes the record's current statement exactly.

## Evidence

- Authored knowledge follows the hand-off templates, and each target carries its own rationale. [1]

- The writer owns sidecar JSON and the history file, after the serving-build binding. [2]
- Call `knowledge_write` directly with `commit: true` when ready (atomic validation before file writes, reserving `commit: false` for exploratory checks); unchanged statements are quoted exactly. [3]
