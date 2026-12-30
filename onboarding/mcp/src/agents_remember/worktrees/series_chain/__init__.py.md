# mcp/src/agents_remember/worktrees/series_chain/__init__.py

## Governing Overview

[Nearest governing route overview](../overview.md)

## Purpose

Export the public pure policy types/functions, archive verification types, and multi-generation leaf chain reconstruction entry points from `worktrees/series_chain/`.

## Code Commentary

### Logic

Re-exports the pure decision core from `policy.py`, generation keys and tip/authority types from `archive_verification.py`, and `expand_landed_leaf_generations`, `LandedLeafGeneration`, `leaf_landed_strict`, `leaf_landed`, `atomic_leaf_code_matches`, `atomic_leaf_memory_matches`, and `memory_repository` from `leaf_generations.py` as one explicit `__all__` facade for `series_closeout.py`, `series_merge_admission.py`, `publication_admission.py`, `application/knowledge_gate/landing.py`, and `application/knowledge_gate/document_staleness.py`.

## Evidence

- Package facade exports the pure policy, archive verification, and leaf-generation reconstruction APIs. [1]
