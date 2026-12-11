# mcp/src/agents_remember/application/curation_pipeline/prompt_requests.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Defines twelve frozen dataclass request objects encapsulating all multi-field inputs for the phase prompt builders in `prompts.py`.

## Code Commentary

Replaces wide positional/keyword parameter lists with explicit typed request shapes for Phase 1 cards, Phase 2a/2b/2e judgments and map-reduce steps, Phase 3 dependents, Phase 4/5 repair patches, and Phase 5 coherence repair/publish.

## Relationships

Imported by `prompts.py` and `phases/{phase1_cards,phase2_knowledge,phase2_families,phase2_map_reduce,phase3_dependents,phase4_commit,phase5_gates,phase5_repair}.py`.

## Evidence

- Frozen request dataclasses carry typed parameters for every multi-field phase prompt builder. [1]
