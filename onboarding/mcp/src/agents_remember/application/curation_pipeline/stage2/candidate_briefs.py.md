# mcp/src/agents_remember/application/curation_pipeline/stage2/candidate_briefs.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Builds deterministic, zero-regex Tier-1/Tier-2 candidate briefs bounded to at most `MAX_CANDIDATE_BRIEF_CHARS` (24,000 UTF-8 JSON bytes) for Stage 2A unexplained-hunk invariant attachment and Stage 2B family triage.

## Code Commentary

`_build_tiered` filters duplicate IDs and retired records (`state`/`status == "retired"`), sorts entries deterministically by `(tier, sort_key)`, serializes via stdlib `json.dumps(..., sort_keys=True, separators=(",", ":"))` (whose default `ensure_ascii=True` escaping affects the byte budget), enforces `max(512, max_chars)` on serialized UTF-8 JSON bytes, and reserves 42 bytes for a trailing `{"_truncated": True, "omitted_count": omitted}` sentinel when entries are omitted. `build_invariant_candidate_briefs` promotes flagged IDs, exact touched files, and parent route-prefix overlaps (`_route_prefixes`) to Tier 1 with full invariant statements and trims Tier-2 statements to `_TIER2_CAP = 220` chars (`_trim`). `build_family_candidate_briefs` promotes families with active invariant members or touched routes to Tier 1 with full guarantees and trims Tier-2 guarantees.

## Relationships

Consumed by `stage2/knowledge.py` (`build_invariant_candidate_briefs`) and `stage2/relations.py` (`build_family_candidate_briefs`). Uses `draft.py` and stdlib `json.dumps(..., sort_keys=True, separators=(",", ":"))` (does not call `prompts.compact_json`).

## Evidence

- `_build_tiered` filters retired and duplicate records, sorts deterministically by `(tier, sort_key)`, enforces the `MAX_CANDIDATE_BRIEF_CHARS` (24,000-byte) budget, and appends a `_truncated`/`omitted_count` sentinel on overflow. [1]
- `build_invariant_candidate_briefs` promotes flagged, touched-file, and route-overlapping invariants to Tier 1 with full statements and trims Tier-2 statements to 220 characters. [2]
- `build_family_candidate_briefs` promotes families with active invariant members or touched routes to Tier 1 with full guarantees and trims Tier-2 guarantees. [3]
