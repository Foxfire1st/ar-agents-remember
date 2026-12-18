# mcp/src/agents_remember/cli/role_pipeline_seat.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Shared guided-curation-pipeline seat helpers covering receipt classification, canonical report and scratch paths, PID-triple liveness and signaling, double-fork spawn handshake, durable inner Cloud seat tracking/archival, synthetic catalog options, and dead/stranded receipt reconciliation.

## Code Commentary

`is_guided_pipeline_receipt` identifies native pipeline seats by `executionKind` or `execution.kind == "guided-curation-pipeline"`. Process liveness (`check_process_liveness`) and signaling (`signal_verified_process`, preferring Linux `pidfd_open`/`pidfd_send_signal`) require a verified `(pid, startTicks, bootId)` triple and keep unreadable `/proc` as `"unknown"` rather than `"dead"`; `stop_pipeline_process` sends `SIGTERM` with `RETIRE_SIGTERM_GRACE_SECONDS` (35 s, returning immediately on exit) before `SIGKILL`. `pipeline_receipt_agent_binding` constructs the Curator `AgentBinding` from receipt metadata, and `pipeline_receipt_environment` builds an isolated child/sender environment by copying `os.environ` (or `base_env`) without mutating it, popping `AR_EXPLAINER_BINDING`, overwriting all seven `AR_*` variables, and clearing `CLEARED_SEAT_VARIABLES`. `pipeline_profile_observed_effort` extracts an explicit non-blank effort from `host_seat.effort` or `openai_compatible.extra_body["reasoning_effort"]` (`None` when unset), and `apply_observed_pipeline_choices` stamps truthful `choices.agent.observedValue` (`"curator-pipeline"`), `choices.model.observedValue` (non-blank `profileModel`, omitted when blank/unset), and `choices.effort.observedValue` (only when `profileEffort` is explicitly set). `spawn_pipeline_execution` launches `python -m agents_remember.cli _curate-execution --daemonize` with `env=pipeline_receipt_environment(_read_spawn_receipt(receipt_path))` (passing `--repair-verdict <path>` when `repair_verdict_path` is provided), verifies `buildIdentity`, runs `publish_identity`, registers the published generation in the bounded recovery index via `_register_published_generation`, and writes `RELEASE_BYTE` (`b"G"`) only after receipt publication succeeds. `record_pipeline_inner_seat_event` and `settle_pipeline_inner_seats` persist `innerSeatIds` and `uncertainInnerSeatIds` under `exclusive_file_lock` and keep host-absent uncertain seats owed until creation settles. `build_curator_pipeline_agent_option` and `pipeline_model_options_payload` project exact profile options (marking non-Claude or Paseo-unreachable `host_seat` profiles unavailable), and `_receipt_matches_live_running` (validating `repairRound`, `retireIntent`, `pipelineProcess is None` for `starting`, and `_same_process_triple` for `running`), `_settle_stranded_starting`, and `reconcile_running_pipeline_receipt` settle confirmed-dead `running` or >60 s stranded `starting` receipts under lock without touching report folders, writing structured terminal `pipelineOutcome` (`process_exited_unexpectedly` / `spawn_abandoned`) and atomically attaching pending failure intents via `attach_terminal_failure_intents`.

## Relationships

Imported by [role_pipeline_dispatch.py](role_pipeline_dispatch.py.md), [role_pipeline_intake.py](role_pipeline_intake.py.md), [role_pipeline_repair.py](role_pipeline_repair.py.md), [curate_execution.py](curate_execution.py.md), [role_pipeline_notifications.py](role_pipeline_notifications.py.md), [role_pipeline_recovery_index.py](role_pipeline_recovery_index.py.md), [role_registry_recovery.py](role_registry_recovery.py.md), [role_launch_liveness.py](role_launch_liveness.py.md), [role_launch_archive.py](role_launch_archive.py.md), [role_retire.py](role_retire.py.md), [role_launch_receipts.py](role_launch_receipts.py.md), [role_start_answer.py](role_start_answer.py.md), [role_held_messages.py](role_held_messages.py.md), and [product_start_message.py](product_start_message.py.md).

## Evidence

- Classifies pipeline receipts, builds canonical `notes/reports/role-launch/` and scratch paths, verifies `(pid, startTicks, bootId)` liveness/pidfd signaling, and enforces the 35 s SIGTERM grace. [1]


- Spawns detached _curate-execution with build-identity verification, post-publish release byte G, and bounded recovery-index registration; tracks and settles owed inner Cloud seats; projects synthetic catalog options; and reconciles confirmed-dead or stranded receipts with terminal pipelineOutcome and durable failure delivery intents. [2]
