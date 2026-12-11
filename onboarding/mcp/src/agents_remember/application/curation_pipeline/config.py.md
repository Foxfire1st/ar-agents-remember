# mcp/src/agents_remember/application/curation_pipeline/config.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Defines caller-supplied stateless run configuration (`PipelineConfig`, `PipelineLLMSettings`, `PipelineARSettings`), token/repair bounds, worklist-kind routing (`SUPPORTED_ITEM_KINDS`), explicit stop words (`StopReason`, `MODEL_STOP_WORDS`, `HarnessAbort`), and `compute_phase2b_verbatim_synth_cap`.

## Code Commentary

`PipelineConfig.__post_init__` rejects any relative path for `contract_path`, `code_root`, `memory_root`, `out_dir`, or `config_path` and rejects blank `authorization_ref`. `SUPPORTED_ITEM_KINDS` maps all 15 AR worklist item kinds to their owning pipeline phase. `PINNED_SKILL_FILES` names the four curator reference documents loaded verbatim into the static system prompt. `compute_phase2b_verbatim_synth_cap` scales the Phase 2b verbatim synthesis cap to the configured context window while respecting `compact_cap`, `VERBATIM_SYNTH_CEILING`, and `VERBATIM_SYNTH_HEADROOM`.

## Relationships

Imported across `ar_bridge.py`, `model_calls.py`, `orchestrator.py`, `prompts.py`, `provenance.py`, and all `phases/*.py` modules.

## Evidence

- `PipelineConfig` requires absolute caller-supplied paths and non-blank `authorization_ref`; `StopReason` and `MODEL_STOP_WORDS` fix the end-word vocabulary. [1]
- `compute_phase2b_verbatim_synth_cap` scales Phase 2b synthesis headroom against context window and concurrency bounds. [2]
