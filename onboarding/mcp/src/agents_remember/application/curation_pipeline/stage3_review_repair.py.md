# mcp/src/agents_remember/application/curation_pipeline/stage3_review_repair.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Executes target-confined Reviewer `MF-*` finding repair rounds inside the guided curation pipeline across cards/overviews, knowledge/history/OM-6 `DPD-*` deferrals, and route indexes, then renews MQC, coherence, and in-process integrity verification.

## Code Commentary

`run_scoped_review_repair` coordinates `_prepare_repair_env` and `_execute_scoped_repair` (wiring `cfg.event_sink` into `BatchModelClient` and emitting `round_started`, `stage_started`/`stage_completed` for `repair_edits` and `repair_renewal`, and `gate_checked` for `knowledge_integrity_check`), rolls back via `restore_memory_bytes_snapshot` on any abort/termination/error, and invokes `_finalize_repair_run` inside its `finally` block. `_prepare_repair_env` verifies the immutable repair verdict SHA-256 (`_verify_verdict_digest`), loads `post_mqc_checkpoint.json`, verifies live code and memory trees (`verify_checkpoint_live_trees`), checks canonical task JSON `memoryReviewState` alignment (`_load_canonical_mem_review_state`, `_verify_canonical_review_alignment`), restores Stage 0-2 state (`restore_stage_objects`), derives `RepairTargetScope` (`derive_repair_target_scope`), and captures pre-repair memory bytes (`capture_memory_bytes_snapshot`) and pre-repair KIC report identities (`pre_kic_reports`). `_execute_scoped_repair` runs confined card repairs (`_run_scoped_card_repairs`), confined knowledge/history/deferral patches (`_run_scoped_knowledge_patch`, `_call_confined_scoped_patch`, `_apply_and_commit_scoped_patch`, with `_build_scoped_knowledge_repair_prompt` sanitizing `prior_refusal` via `sanitize_prompt_text` and `_FIELD_SHAPE_GUIDANCE` / `_json_value_kind` / `_lookup_submitted_item` / `_format_one_scoped_record_error` / `_format_scoped_record_errors` formatting field-accurate schema-reask diagnostics preserving `where`, entry/subject ID, concrete single-target JSON array example, and observed JSON kind without raw rejected values across both reask prompts and post-reask `REPAIR_EXHAUSTED` refusal details) routing Reviewer-directed `INV-*` changes through `_tag_finding_rejudgments` and `_execute_rejudgments`, refreshes route indexes when needed, checks diff confinement and non-empty progress (`REPAIR_NO_PROGRESS`), runs `_renew_mqc_coherence_and_integrity` (`_ensure_post_repair_mqc` -> `_run_coherence` -> `_assert_post_repair_integrity` KIC delta verification), re-checks post-renewal diff confinement and progress, writes the strict handoff, and persists the next-round `post_mqc_checkpoint.json`.

## Relationships

Invoked by `cli/curate_execution.py::_run_bound_pipeline` when `--repair-verdict` is supplied; coordinates `post_mqc_checkpoint.py`, `stage3_repair_scope.py`, `stage3_rejudge.py`, `stage3_coherence.py`, `orchestrator.py`, and `ar_bridge.py`.

## Evidence


- `run_scoped_review_repair`, `_execute_scoped_repair`, `_run_scoped_card_repairs`, `_run_scoped_knowledge_patch`, and `_assert_post_repair_integrity` execute target-confined Reviewer finding repairs with live `event_sink` telemetry, full rollback, and renewed MQC, coherence, and KIC gates. [1]
