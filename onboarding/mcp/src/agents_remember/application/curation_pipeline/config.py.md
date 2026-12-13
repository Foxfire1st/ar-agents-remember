# mcp/src/agents_remember/application/curation_pipeline/config.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Defines caller-supplied stateless run configuration (`PipelineConfig`, `PipelineARSettings`), large-card and repair bounds, worklist-kind routing (`SUPPORTED_ITEM_KINDS`), and explicit stop words (`StopReason`, `MODEL_STOP_WORDS`, `HarnessAbort`).

## Code Commentary

`PipelineConfig.__post_init__` rejects any relative path for `contract_path`, `code_root`, `memory_root`, `out_dir`, or `config_path`, rejects blank `authorization_ref`, and requires non-negative repair caps (`DEFAULT_MAX_REPAIR_ROUNDS = 2`, `DEFAULT_MAX_CARD_REPAIR_ROUNDS = 2`, `LARGE_CARD_THRESHOLD_BYTES = 40_960`). Context windows, token budgets, and batch-size limits live solely on the configured `CurationModelBackend` rather than in `config.py`. `SUPPORTED_ITEM_KINDS` maps all 15 AR worklist item kinds to `stage1_cards`, `stage2a_knowledge`, or `stage2b_families_dependents` so Stage 0 fails closed on any unmapped registry kind. `StopReason` also defines `REPAIR_NO_PROGRESS`, `REPAIR_TARGET_VIOLATION`, and `CHECKPOINT_DRIFT` for scoped Reviewer finding repair runs.

## Relationships

Imported across `ar_bridge.py`, `assembler.py`, `batching.py`, `orchestrator.py`, `prompts.py`, `cli/curate.py`, and all `stage0_prep` through `stage3_*` modules.

## Evidence

- `PipelineConfig` requires absolute caller-supplied paths and non-blank `authorization_ref`; `StopReason` and `MODEL_STOP_WORDS` fix the end-word vocabulary. [1]
- `SUPPORTED_ITEM_KINDS` maps all 15 AR worklist item kinds to their owning 4-stage pipeline handler. [2]
