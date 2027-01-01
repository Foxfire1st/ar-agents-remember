# mcp/src/agents_remember/application/curation_pipeline/config.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Defines caller-supplied stateless run configuration (`PipelineConfig`, `PipelineARSettings`), narrow optional `PipelineEventSink` Protocol and `emit_pipeline_event` helper, large-card threshold, worklist-kind routing (`SUPPORTED_ITEM_KINDS`), strip-root merging (`merge_strip_roots`), and explicit stop words (`StopReason`, `MODEL_STOP_WORDS`, `HarnessAbort`).

## Code Commentary

`PipelineConfig.__post_init__` rejects any relative path for `contract_path`, `code_root`, `memory_root`, `out_dir`, or `config_path`, and rejects blank `authorization_ref` (`LARGE_CARD_THRESHOLD_BYTES = 40_960`; legacy `max_repair_rounds` and `max_card_repair_rounds` round-budget knobs are retired). `PipelineConfig` also carries optional `event_sink: PipelineEventSink | None = None`, `writer_lease_held: bool = False`, receipt identity fields (`receipt_request_id`, `receipt_agent_id`), and `verified_repair_verdict: Any = None` (so managed repair runs reuse the single-read SHA-verified `RepairVerdictSpec` verified before formal preflight without re-reading disk; `allow_developer_raise` is retired per `DEC-DNPA7K`). Context windows, token budgets, and batch-size limits live solely on the configured `CurationModelBackend` rather than in `config.py`. `SUPPORTED_ITEM_KINDS` maps all 15 AR worklist item kinds to `stage1_cards`, `stage2a_knowledge`, or `stage2b_families_dependents` so Stage 0 fails closed on any unmapped registry kind. `StopReason` includes `GATE_FAILED`, `FORMAL_VERIFICATION_REQUIRED`, `REPAIR_TARGET_VIOLATION`, `CHECKPOINT_DRIFT`, and `UNSTRUCTURED_REVIEW_DIRECTIVES` (retiring synthetic `ANCHOR_RETRY_EXHAUSTED`, `REPAIR_EXHAUSTED`, `MQC_REPAIR_EXHAUSTED`, and `REPAIR_NO_PROGRESS`), `abort()` constructs and raises `HarnessAbort`, and `HarnessAbort` carries an optional `overflow_kind: str | None = None` so typed `SLICE_OVERFLOW` aborts drive recursive batch halving. `PipelineEventSink` (`emit(event: Mapping[str, Any]) -> None`) and best-effort `emit_pipeline_event` allow callers such as `cli/pipeline/curate_execution.py` to stream live sanitized progress events, and `merge_strip_roots(client, cfg)` combines deduplicated client strip roots with `code_root`, `memory_root`, and `out_dir`.

## Relationships

Imported across `ar_bridge.py`, `batching.py`, `orchestrator.py`, `post_mqc_checkpoint.py`, `prompts.py`, `publisher.py`, `worktree_tx.py`, `repair/scoped_repair.py`, `cli/curate.py`, `cli/pipeline/curate_execution.py`, and the `stage0/` through `stage3/` subpackages.

## Evidence

- `PipelineConfig` requires absolute caller-supplied paths, non-blank `authorization_ref`, and optional `event_sink`/`writer_lease_held`/`receipt_request_id`/`receipt_agent_id`/`verified_repair_verdict` (with `allow_developer_raise` retired); `PipelineEventSink`/`emit_pipeline_event` provide best-effort live telemetry; `StopReason`, `MODEL_STOP_WORDS`, and `HarnessAbort` (with `overflow_kind`) fix the end-word vocabulary; `merge_strip_roots` deduplicates strip roots. [1]

- `SUPPORTED_ITEM_KINDS` maps all 15 AR worklist item kinds to their owning 4-stage pipeline handler. [2]
