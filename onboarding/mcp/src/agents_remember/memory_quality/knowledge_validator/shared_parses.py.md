# mcp/src/agents_remember/memory_quality/knowledge_validator/shared_parses.py

## Governing Overview

[memory_quality route overview](../overview.md)

## Purpose

Provides `CallParsePool`, a strictly per-call (never module-global) pool for sharing parsed knowledge trees, lenient base sidecars, working-tree candidates, and verified cross-`CodeTree` reference-anchor observations within one tool invocation.

## Code Commentary

`CallParsePool` keeps strict `parsed_tree` (`peek_parsed_tree`, `seed_parsed_tree`, `parsed_tree`, keyed by exact `tree.files` equality) and `lenient_sidecars` (`parse_sidecars_leniently`) in separate tables so mislocated base sidecars are never conflated with strict full parses. `record_working_candidate` / `working_candidate` share the working-tree `(KnowledgeTree, ParsedTree)` captured during `converted_knowledge_check` with downstream `without_proof` in the same `memory_quality_check` call. `observations_for` and `_reuse_cross_code_tree` reuse `AnchorObservation` tuples across distinct `CodeTree` instances (such as `GitCodeTree` to `QualitySourceFiles`) only after matching `candidate_files` and `grammars.extractor_version`, prefetching cited paths, probing every cited path's exact bytes (`_probe_code_tree`), and selectively recomputing only mismatched or unavailable paths via `observe_sites_with_entries`.

## Relationships

Instantiated per call (never retained across calls or inside `GATE_MEMO`) by `application/knowledge_writer/writer.py`, `application/memory_quality/controller.py`, `mcp/tools/knowledge.py`, `memory_quality/converted_check.py`, and `memory_quality/knowledge_validator/context_builder.py`. Verified by `mcp/tests/test_validator_single_parse_parity.py` and `mcp/tests/test_mqc_route_a_parity.py`.

## Evidence

- `CallParsePool` keeps strict `parsed_tree` and `lenient_sidecars` tables separate, records per-call `working_candidate` trees, and verifies cross-`CodeTree` anchor observation reuse. [1]
- `_probe_code_tree` reads every cited path from the target `CodeTree`, capturing `SourceFileUnavailableError` and byte mismatches so only changed paths recompute. [2]
- `_ObservedAnchors` pairs cached `AnchorObservation` tuples with `candidate_files`, `extractor_version`, and per-path `observed_bytes` for sound reuse checks. [3]
