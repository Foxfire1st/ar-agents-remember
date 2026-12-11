# mcp/src/agents_remember/application/curation_pipeline/assembler_families.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Deterministically extends family `routes` to cover every realization directory of the family's members using AR's canonical `family_routes.route_covers` predicate.

## Code Commentary

`sync_family_member_routes` collects member realization directories from `draft.entries` (`_member_entry_paths`), iterates existing stored `FAM-*.json` files (`families_dir.glob("FAM-*.json")`), checks coverage via AR's public `family_routes.route_covers`, extends uncovered routes on existing family records, records `ProvenanceItem(item_kind="history")` when `_prepare_route_row` creates a new history row, and appends a `family_member_routes_sync` event to `provenance.deterministic_alignments`.

## Relationships

Delegates route coverage checks to `memory_quality.knowledge_validator.family_routes.route_covers` and uses `assembler_family_util`. Re-exported by `assembler.py` and wired in `phases/phase4_commit.py` and `phases/phase5_repair.py`.

## Evidence

- `sync_family_member_routes` delegates route coverage to `family_routes.route_covers`, extends uncovered routes on existing stored families from `draft.entries` realizations, and logs alignment provenance. [1]
