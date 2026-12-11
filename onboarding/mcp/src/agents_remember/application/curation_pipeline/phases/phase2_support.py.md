# mcp/src/agents_remember/application/curation_pipeline/phases/phase2_support.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Deterministic Phase 2 helpers for emitted-row registration, verbatim quote grounding, `keep`-field sanitization, stored-record loading, and anchor-span hunk splitting/dedup.

## Code Commentary

`register_emitted` namespaces call-local handles, upserts into `HandoffDraft`, and records `ProvenanceItem` entries with `parent_call_ids`, while `sanitize_keep_record` and `sanitize_keep_entry` are standalone helpers called by `phase2_knowledge.py` before registration to strip invalid `keep` overlaps. `validate_quote_grounding` normalizes whitespace/diff prefixes and verifies every model quote appears verbatim in `build_invariant_quote_corpus`. `split_hunks_realization_vs_proof` partitions hunks against anchor spans via `hunk_intersects_anchor` (with `partition_hunks_with_local_dedup` provided separately for map-reduce hunk packing).

## Relationships

Uses `assembler.namespace_call_entries`, `config`, and `provenance`. Imported by `phase2_knowledge.py`, `phase2_map_reduce.py`, `phase2_families.py`, `phase3_dependents.py`, and `phase4_commit.py`.

## Evidence

- `register_emitted`, `validate_quote_grounding`, `sanitize_keep_record`, and `split_hunks_realization_vs_proof` enforce provenance registration, verbatim quote verification, keep hygiene, and anchor-span hunk partitioning. [1]
