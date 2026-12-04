# mcp/tests/test_validator_single_parse_parity.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Verifies single-parse bounds and golden violation parity for `validate_tree`, `context_builder`, `CallParsePool`, and `knowledge_integrity_check` against unartifacted direct rule execution across clean, dirty, single-base, two-base merge, and leaf-publication routes.

## Code Commentary

Asserts `ValidationContext` is frozen with zero `cached_property` attributes and supports bare construction; proves clean candidates execute 1 candidate parse, 0 base parses, and 1 census read while dirty candidates hitting all base-dependent rules execute at most 1 full and 1 lenient parse per base; proves mislocated base sidecars stay separate between `parsed_tree` and `lenient_sidecars`; proves targeted `R22.3-sidecar-without-markdown` checks match full base parses across five edge cases; verifies `frozen_history_violation` byte-equality fast path and single JSON parse per history file; verifies `knowledge_integrity_check` single-parse and CLI `routes_report` parity; and verifies dirty two-base merge parity against `_validate_without_artifacts` across sync, `leaf_publication=True`, and `LeafCommit(frozen=...)`.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`. Targets `context_builder.py`, `shared_parses.py`, `validator.py`, `parsed.py`, `registry.py`, and `mcp/tools/knowledge.py`.

## Evidence

- Proves `validate_tree` performs 1 candidate parse and 0 base parses on clean candidates and at most 1 full and 1 lenient parse per base when every base-dependent rule fires. [1]
- Proves mislocated base sidecars remain separate between `CallParsePool.parsed_tree` and `lenient_sidecars` across single-base and two-base merges. [2]
- Proves `knowledge_integrity_check` parses the memory tree once and matches CLI `routes_report` (plus non-Git `unavailable` suggestion state). [3]
- Proves dirty two-base merge validation (sync, `leaf_publication=True`, and `LeafCommit`) matches unartifacted rule execution across all carried, new, and frozen rules. [4]
