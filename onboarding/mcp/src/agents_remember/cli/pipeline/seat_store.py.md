# mcp/src/agents_remember/cli/pipeline/seat_store.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns the single-writer receipt state machine and typed ledgers for guided-pipeline Curator seats (`PipelineSeatStore`, `SeatPhase`, `ObserverState`, `InnerSeatLedger`, `SeatIdentityGuard`) and shared receipt predicates (`is_guided_pipeline_receipt`, `is_closing_receipt`, `is_stranded_starting_receipt`, `same_live_pipeline_execution`, `record_pipeline_inner_seat_event`, `apply_observed_pipeline_choices`).

## Code Commentary

- **Sole guided receipt persistence owner (`PipelineSeatStore`):** Separates reads, no-clobber installs, generation advancement, and locked replacements across `cli/pipeline/` and all six shared `cli/` receipt callers:
  - *Reads (`read_matching`, `read_locked` at `:390-399`):* Read-only receipt inspection (with `read_locked` taking `exclusive_file_lock(..., "role execution receipt")`).
  - *No-clobber initial creation and predecessor restore (`create_new` at `:402-413`, `restore_predecessor` at `:416-436`):* `create_new` creates initial receipts via `role_receipt_files._create_receipt` (`os.link`); `restore_predecessor` restores a missing predecessor under lock via `role_receipt_files._install_initial_receipt` (`:115-119`, using `os.link`, never overwriting an existing file).
  - *Locked generation advancement (`advance_generation` -> `_commit`):* Used by `role_held_store.py` (`:666-698`) to advance `heldStoreGeneration` under `exclusive_file_lock(..., "role execution receipt")`.
  - *Locked read-modify-write replacement (`transition`):* Acquires `exclusive_file_lock(..., "role execution receipt")` and writes solely via canonical `role_launch_receipts._write_receipt` -> `role_receipt_files._replace_receipt_bytes` -> `kernel/atomic_write.py:atomic_write_text(..., mode=0o600)`.
- **Typed sub-states (`SeatPhase`, `ObserverState`, `InnerSeatLedger`):** `ObserverState` makes simultaneous `hostAgentExists=True` and `hostAgentUncertain=True` impossible on both read and write (`status` in `unattached`, `attached`, `create_uncertain`, `archived`). `InnerSeatLedger` tracks sorted immutable `(active, uncertain)` tuples.
- **Optional identity guards (`SeatIdentityGuard`) and inner-seat fence (`record_pipeline_inner_seat_event`):** `guard` is optional on `PipelineSeatStore.transition` (`seat_store.py:480`); when supplied, `SeatIdentityGuard.from_receipt` binds `(requestId, agentId, heldStoreGeneration)` and closing/retired/retireIntent rules, with `repairRound` checking opt-in (`check_repair_round=True` at `:298`). `record_pipeline_inner_seat_event` refuses new `minted`/`created` inner seats once closing, retired, or retiring while still accounting same-generation `archived`/`uncertain`/`lost` cleanup through shutdown without reopening the seat.
- **Observed choices (`apply_observed_pipeline_choices`, `pipeline_profile_observed_effort`):** Stamps truthful `choices.agent.observedValue='curator-pipeline'`, non-blank `profileModel`, and explicitly configured `profileEffort` only.

## Relationships

- **Direct callers:** All other `cli/pipeline/` modules (including `delivery_ledger.py`; `seat_store.py` does not import `delivery_ledger.py`), `cli/paseo_role_tools.py`, `cli/product_start_message.py`, `cli/role_deferred_held.py`, `cli/role_held_answers.py`, `cli/role_held_messages.py`, `cli/role_held_opening.py`, `cli/role_held_reconcile.py`, `cli/role_held_store.py`, `cli/role_launch_admission.py`, `cli/role_launch_archive.py`, `cli/role_launch_liveness.py`, `cli/role_launch_receipts.py`, `cli/role_launch_routes.py`, `cli/role_message_delivery.py`, `cli/role_registry_recovery.py`, `cli/role_retire.py`, `cli/role_retirement_receipt.py`, `cli/role_start_answer.py`, `cli/role_step_up_runtime.py`.
- **Tests:** `mcp/tests/test_curation_pipeline_rails.py`, `mcp/tests/curator_pipeline_identity_support.py`, `mcp/tests/test_deferred_held_seat.py`, `mcp/tests/test_curator_pipeline_r100_integration.py`.

## Evidence

- `PipelineSeatStore` owns the sole guarded guided-pipeline receipt read/reduce/persist transaction path via canonical `_read_receipt` and `_write_receipt`. [1]
- `ObserverState` enforces mutually exclusive attachment, uncertainty, and archive states and rejects conflicting `hostAgentExists=True` and `hostAgentUncertain=True` receipts. [2]
- `SeatIdentityGuard` validates exact `(requestId, agentId, heldStoreGeneration, repairRound)` and closing/retired/retireIntent preconditions under the receipt lock. [3]
- `record_pipeline_inner_seat_event` refuses new minted/created inner seats once closing or retired while accounting same-generation cleanup through shutdown. [4]
