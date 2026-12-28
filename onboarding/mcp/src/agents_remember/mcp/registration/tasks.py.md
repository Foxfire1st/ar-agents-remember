# mcp/src/agents_remember/mcp/registration/tasks.py

## Governing Overview

[registration route overview](overview.md)

## Purpose

register_task_tools declares the reopen, finalizer, task-document, curator-coherence and closeout-queue groups. direct_execution_grant is registered by closeout.py/_register_direct_landing_tools, not this task registrar; its launch-bound architect authority and external pre-start grant checks remain at their application/store owners.

## Code Commentary

Closeout/coherence/finalize/reopen/task_doc declarations retain canonical light models; task_doc operation/edit/target constructors load inside its call.

### Current Contract

`task_doc` exposes a compact `_TASK_DOC_TOOL_DESCRIPTION` (`:102`, within the 500-character raw ceiling) naming its kind vocabulary (`subTask` or `master`), its operation vocabulary (`create`, `set_field`, `set_step`, `linkage_report`, `retire_master`, `archive_sprint`, `reviews`, `graphs`), canonical `.md` file reading, `alignmentSweep` on packet writes, and `directives` on memory-block findings, pointing to `docs/reference/mcp-tools.md` for full behavior. The compaction replaced the earlier generic wording ("Supports edits, reviews, execution graphs, and archive_sprint") with the named operation list; it advertises no new operation and removes no admitted one. Detailed write/dry-run response shapes, `operation-removed` handling for removed `get`/`read_steps`, `discard-unstarted` planning discard, forwarded `fields_file`/`section_body_file` inputs, review transitions, and retirement semantics live in the application owners (`application/task_docs/`), not in the compact registration docstring.

`lifecycle_finalize_task` packs its three document arguments into `FinalizeTaskDocs(task_doc_path, master_doc_path, subtask_number)` and keeps `dry_run` separate. Its compact docstring (`:89`) summarizes proving the landed edge, completing a task once all steps are done, reconciling its parent row (ancestors are not completed; leaves require a master), and its states (`finalized`, `would-finalize`, `blocked`), pointing to `docs/reference/mcp-tools.md`. A leaf requires its contract-bound task document and exact master row (from the named parent or folder master), while a series master may complete its own master document; finalizing a master does not archive it.

`task_reopen` delegates to `application/task_docs/task_reopen.py` (`:30-32`) and `worktrees/reopen.py` (`:209-212`), supporting reopening of both landed leaves (`worktrees/reopen.py:458-483`, which refuses live leaf worktrees) and completed series/masters (`worktrees/reopen_series.py:831-858, 886-920`, which dispatches series reopening separately and can collect a completed master with pending cleanup while resetting prior completion state and clearing completed review history).

`curator_coherence` (`_register_curator_coherence_tools`) exposes a compact docstring naming its actions (`prepare`, `publish`, `inspect`, `validate`), `semantic_requirement_revision`, `delivery_attempt`, `caller`, either `expected_prepared_binding_digest` or explicit `expected_*` headers, and `judgments` or `judgments_file`. `closeout_queue` summarizes inspecting or rebuilding a sprint's waiting-only closeout projection (`valid-built`, `invalid-empty`, `blocked`).

### Typed Public `task_doc` Review Input Schema

Publishes `TaskDocReviewFindingInput`, `TaskDocAddedFindingInput`, and `TaskDocReviewInput` on the `task_doc` MCP tool schema. To hold every bound role's schema byte ceiling (`COMPACT_BYTE_BUDGETS`, e.g. `reviewer` `18,643 <= 19,500 B`), `TaskDocReviewInput` retains `ConfigDict(extra="allow")` plus eight explicit fields (`candidateTree`, `verdictRef`, `findings`, `addedFindings`, `StrictBool producerChecksConfirmed`, `assumptions: dict[str, Any] | None`, `formalReplay: dict[str, Any] | None`, `StrictInt additionalRounds`), exposing `directives` (`tuple[RepairDirective, ...]`), validating `assumptions` at MCP write time through `ProducerAssumptionAccount` in `_validate_assumptions` and `formalReplay` through `FormalReplayAttestation` in `_validate_formal_replay`, and enforcing strict scalar admission at the public boundary while optional review keys (`reviewKind`, `verdict`, `remainingFindingIds`, `approval`, `routes`) pass through `extra="allow"` and remain validated downstream in `worktrees/review_history.py`.

## Evidence

- The `task_doc` / `task_reopen` payload builders. [1]

- The `lifecycle_finalize_task` docstring (`:89`): proves the landed edge, completes a task once all steps are done, and reconciles its parent row (leaves require a master; ancestors are not completed). [2]

- The finalize builder. [3]
- `FinalizeTaskDocs`. [4]

- The compact `_TASK_DOC_TOOL_DESCRIPTION` (`:102`) names kind (`subTask` or `master`), the operation vocabulary (`create`, `set_field`, `set_step`, `linkage_report`, `retire_master`, `archive_sprint`, `reviews`, `graphs`), and points to `docs/reference/mcp-tools.md` for full operation and retirement rules. [5]
- The compact `_TASK_DOC_TOOL_DESCRIPTION` (`:102`) names kind (`subTask` or `master`), canonical `.md` file reading, `alignmentSweep` on packet writes, and `directives` on memory block findings; detailed authoring, dry-run, `discard-unstarted`, and `operation-removed` semantics remain in the application owners. [6]
- Compact task descriptions summarize the task_doc operation vocabulary and `archive_sprint`, and require a master for leaf finalization. [7]

- Closeout/coherence/finalize/reopen/`task_doc` declarations retain canonical light models; `task_doc` operation/edit/target constructors load inside its call. [8]

- Compact `_TASK_DOC_TOOL_DESCRIPTION` (`:102`) names `alignmentSweep` advice on packet writes and `directives` on memory-block findings. [9]

- `TaskDocReviewFindingInput`, `TaskDocAddedFindingInput`, and `TaskDocReviewInput` (eight explicit fields plus `extra="allow"`) expose typed directives, write-time `ProducerAssumptionAccount` and `FormalReplayAttestation` validation on `assumptions` and `formalReplay`, and strict `StrictBool`/`StrictInt` fields on the public `task_doc` registration schema. [10]
