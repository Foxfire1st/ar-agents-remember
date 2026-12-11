# mcp/src/agents_remember/application/curation_pipeline/phases/phase4_alignments.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Provides deterministic pre-write and refusal-driven handoff alignments for Phase 4 and Phase 5 using AR's canonical `invariant_revision_violation` check.

## Code Commentary

`align_kb_revision_kept_rows` queries AR's canonical `history_writer_checks.invariant_revision_violation` (constructing an `InvariantRow` via `model_construct`), strips all clause meaning keys (`statement`, `title`, `scope`, `admission`, `supersedes`) from attached entries that would bump a kept-disposition invariant's revision, and backfills kept scope fields. `align_unreanchored_moved_rows` reclassifies unreanchored `moved` rows to `no_impact`, pops `covers` and `effect`, and records a deterministic `DispositionFlipRecord`; `cleanup_superseded_same_file_hunks` prunes same-file `no_invariant` rows superseded by an attached or new realization.

## Relationships

Delegates kept-revision detection to `models.knowledge_files.history_writer_checks.invariant_revision_violation`. Called by `phases/phase4_commit.py` and `phases/phase5_repair.py`.

## Evidence

- `align_kb_revision_kept_rows` delegates to `invariant_revision_violation`, strips meaning keys including `supersedes`, and backfills kept scope fields. [1]
- `align_unreanchored_moved_rows` reclassifies unreanchored `moved` rows to `no_impact` (popping `covers`/`effect` and recording a `DispositionFlipRecord`) and `cleanup_superseded_same_file_hunks` removes superseded same-file hunk rows deterministically. [2]
