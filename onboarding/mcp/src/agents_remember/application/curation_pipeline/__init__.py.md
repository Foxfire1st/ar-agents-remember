# mcp/src/agents_remember/application/curation_pipeline/__init__.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Package marker for the rank-21 `application.curation_pipeline` subpackage housing the AR-native 4-stage guided curation pipeline and its stateless model backends.

## Code Commentary

Contains only the package docstring; no runtime logic or side effects run at import time.

## Relationships

Parent package of the 4-stage guided curation modules (`alignments.py`, `ar_bridge.py`, `assembler.py`, `batching.py`, `card_editor.py`, `config.py`, `lease.py`, `orchestrator.py`, `post_mqc_checkpoint.py`, `prompts.py`, `publisher.py`, `scratch_routes.py`, `worktree_tx.py`), the stage subpackages (`stage0/prep.py`, `stage1/{cards,card_repair}.py`, `stage2/{knowledge,knowledge_validation,relations,relations_validation}.py`, `stage3/{coherence,mqc,publish,rejudge,repair_scope,review_repair}.py`), and `application/curation_pipeline/backends/`.

## Evidence

- Package marker for the curated-pipeline application subpackage. [1]
