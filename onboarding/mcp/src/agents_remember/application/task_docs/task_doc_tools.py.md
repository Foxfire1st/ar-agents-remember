# mcp/src/agents_remember/application/task_docs/task_doc_tools.py

## Governing Overview

[application/overview.md](overview.md)

## Purpose

Canonical mutating application entry point behind the `task_doc` MCP tool: resolves the target task document under the repository task-root lock (`run_task_doc_call`), dispatches special operations or prepares and validates an ordinary `ar-task-document/v1` candidate, plans same-root master synchronization, derives `alignment_sweep` advice, and publishes or previews JSON + rendered Markdown pairs through `task_doc_publication.py`. `task_reopen_tool` lives in sibling `application/task_docs/task_reopen.py` (re-exported here), the step plane (`set_step`/`add_step`/`remove_step`/`skip_step`) lives in `task_doc_steps.py`, sprint linkage (`attach_master`/`detach_master`/`retire_master`/`archive_sprint`/`linkage_report`) lives in `task_sprint_linkage.py`, and review dispatch (`begin_review`/`record_review`/`record_route_review`) delegates to `task_doc_route_review.apply_review_operation`.

## Code Commentary

Create defaults a new subTask to pending; replace preserves an omitted existing review and candidate validation checks caller authority, erasure and stage refusal before publication.

### Current Contract

Prepared ordinary/remove publications retain each document with its owning task root, including a synchronized parent outside the leaf root. Dry-run overrides resolve paths from those pairs; the shared exact-source transaction publishes the batch.

The parent-master publication predicate includes an available parent when master synchronization changes it, when a create/replace/set_field payload explicitly contains waitsFor, or when an existing document’s normalized dependency list changes: (original.waitsFor or []) != (doc.waitsFor or []). Thus replacing a nonempty waitsFor list by omitting that field now triggers parent refresh, even if the parent row itself is unchanged. None and [] compare as the same empty dependency list. The resolved parent must still have accepted source bytes. This is the operative RF01 source account, not an unconditional all-path no-stale-master or execution-currentness finding.

task_doc is the canonical mutating author. get/read_steps are removed and return operation-removed with canonical JSON/rendered-file guidance; surviving observations use file tools and linkage_report. `_prepare_task_doc_edit` (`:573`) invokes `task_doc_review_target.enforce_review_target` before reading the selected snapshot, refusing omitted-slug `begin_review`/`record_review` with `review-target-slug-required` (on leaf contracts, leaf-bound seats, or task directories holding sibling leaf documents) and refusing leaf-bound/leaf-contract `slug="task"` with `review-target-mismatch`, while keeping atomic-master `record_route_review` exempt. `_create` injects top-level `target.repo_id` and `target.slug` into `fields` when absent, resolves `kind` before the slug check so `kind == "master"` with `slug == "task"` is accepted as the canonical `task.json` file stem, and refuses all other conflicting `fields["slug"]` or `fields["repo"]` values (including `subTask` with `slug == "task"`) with `task-doc-slug-mismatch` or `task-doc-repo-mismatch`. begin/record answers retain code reviewState and any present independent memoryReviewState, with reviewKind naming the selected lane, while grant display belongs to rendered task/dashboard. fields_file for create/replace/set_field and section_body_file for set_section are mutually exclusive with their inline values: one absolute regular UTF-8 input is read once, then checked against its byte budget and reported with its digest. This is not a pre-read allocation bound. Rich identity, preview and successful masterSync facts remain in the whole result; bounded delivery uses write phrases, create's renderedPath, code/memory review states and reviewKind on review mutations, and wouldLose/diff with the independently retained diff location. For a validly addressed parent, master synchronization failures remain answered master-sync-failed refusals. Invalid caller master references, including cross-series addresses, are checked by the shared master_json_path_from_ref resolver with refusal=TaskDocError after retirement-proof comparison and before publication. The actual shared mutable allowlist lives in task_doc_phrases, and does not admit seriesContractPath/enclosures as generic fields.

Current candidate validation first calls `task_doc_field_homes.enforce_prose_field_homes`, then `enforce_waits_for_write`, before retirement-proof comparison and the shared named-master validation, then disposition/review authority, unresolved-work preservation, terminal status, master completion, register shape and execution-topology checks. Reserved freeform headings/header labels are grandfathered by normalized multiplicity: existing occurrences may be edited or removed, but a new extra reserved occurrence refuses. Nonempty `waitsFor` is validated only when explicitly supplied by `create`, `replace`, or `set_field`; `None`/empty lists return before kind/target checks. That nonempty write requires a subTask, not self, a readable non-sprint master, listed non-abandoned targets, no detected foreign-master child, and no dependency cycle containing the candidate. Missing child payloads are not themselves a target refusal; list membership and the loader predicates matter. This is write-time validation, not start authorization.

Scalar/prose `_apply_set_status`, `_apply_set_field` and `_upsert_section` remain imported from [task_doc_content_edits](task_doc_content_edits.py.md). Flat `append_decision`, keyed `put_open_question` and `TaskMutationEdit` (the `_Edit` alias) come from [task_flat_list_edits](task_flat_list_edits.py.md). `put_open_question` is a registered mutation. The removed local `_Edit` and build-time `_require_bindable_leaf_authoring` implementations are not current definitions; required master authority is checked by the central publication path, including dry preflight. The shared mutable allowlist remains in [task_doc_phrases](task_doc_phrases.py.md); it includes `nonGoals`, `acceptance`, and `waitsFor`, not `completedAt`, `seriesContractPath`, or `enclosures`. Status requires a non-None input; field updates need at least one allowlisted key; decision append and number/heading upserts retain their distinct payload semantics. This move does not transfer candidate validation or publication ownership.

An explicit `waitsFor` field on `create`/`replace`/`set_field`, or a changed normalized dependency list on an existing candidate, republishes a resolved parent master even when `master_sync.changed` is false, so its derived Order rendering sees the candidate dependency edit. The parent must have accepted source bytes; a selected changed/Order-refreshed parent with a named path must also pass require_task_document_in_place so the read and write target agree. Otherwise publication refuses. Dry-run passes a path-keyed override map for the prepared document batch into task_doc_preview, including nested master-sync rendering. Special linkage, graph-authoring and remove operations keep their separate paths. No persisted sprint graph does not imply no ordinary-master derived Order.

### Task-root serialization and nested refusal

`task_doc_tool` delegates its existing body to `_task_doc_tool_locked` through `run_task_doc_call`. The one repository task-root file lock therefore spans authoritative source read, candidate preparation and central publication, rather than starting only after an edit has been prepared. The central publisher re-enters the same lock. Its call-scoped publication-active marker refuses a nested publication before any write; another thread/process waits and reads the restored source after a failed batch. Existing exact-CAS validation is retained; independently prepared topology/retirement/linkage calls may refuse a race cleanly, without retries. Whole-snapshot source rollback remains the design, not a per-key inverse.

### Settings-owned review state and delegation

`_prepare_task_doc_edit` delegates `begin_review`, `record_review`, and `record_route_review` directly to `task_doc_route_review.apply_review_operation`, keeping review binding and memory-root directive wiring outside the task-doc facade. By-file fields and section bodies undergo operation-specific shape checks here, while `task_doc_file_inputs.read_text_input` owns UTF-8 decoding and raw-byte digesting.

### Invariants And Boundaries

- Every mutation validates the whole `TaskDocument` before writing; `_build_doc` refuses `kind="light"` (`:793-794`, naming accepted `['subTask', 'master']` or omitted contract-derived default) and invokes `scaffold_register_sections` on `create`/`replace`.
- `set_field` admits only `task_doc_phrases._MUTABLE_FIELDS` (`knowledgeMaintenanceScope`, `expectedKnowledgeEffects`, `nonGoals`, `acceptance`, `waitsFor`, etc., excluding `completedAt`, `seriesContractPath`, and `enclosures`).
- `task_doc_steps.py` owns step addressing (`set_step` update-only, `add_step` create-only, `remove_step` reasoned delete, `skip_step` intentional skip). A reasoned `remove_step` is the sole `Completed`-document terminal-status exception.
- `_validate_task_doc_candidate` preserves complete retired rows via `require_retirement_proofs_unchanged`, validates `waitsFor` and named masters, and central publication (`task_doc_publication.py`) enforces that any `subTask` without an explicit master has a valid folder master with a matching row.
- `remove_subtask` removes the `SubTaskRef` row and deletes the referenced leaf doc unless `subtask.keep_file` is set; `plan_master_sync` (`:481`, within `:469-554`) synchronizes same-root leaf rows and previews while preserving manual `scope`.
- After candidate validation, `task_doc_tools` derives `alignment_sweep` advice and adds it only to `ok=True` results; after `run_task_doc_call` returns, `with_review_step_up` adds advisory step-up guidance for blocking reviews outside the lock so a settings error cannot turn a published review into a refusal.

## Evidence

- Computes alignment advice after candidate validation, adds it only to successful publication results. [41]
- File-option dispatch preserves mutual exclusion and uses the returned raw-byte digest. [46]
- The extracted reader accepts the same confined class of file inputs and computes the same SHA-256 digest. [47]
- The facade serializes source preparation through `run_task_doc_call` and dispatches flat decision/question edits through their extracted owner. [33]
- The operation table registers the step plane split by intent (`set_step`, `add_step`, `remove_step`) alongside `skip_step`. [2]
- The four step adapters delegate to `task_doc_steps`. [3]
- `get` and `read_steps` return the removed-operation refusal with canonical file guidance before normal dispatch. [4]
- The terminal-status guard admits reasoned `remove_step` through the step plane's shared reason reader. [5]
- Focused tests cover `replace` rewriting steps/examples/decisions, dry-run no-mutation, and rejecting path changes. [7]
- Leaf operations call `plan_master_sync` (`:481` within `:469-554`), include it in previews, and write changed leaf/master docs together. [8]
- The planner owns same-root master discovery, row derivation, manual-scope preservation, and derived master status. [9]
- The strict `TaskDocument` schema this author validates, including optional slots and integration-branch normalization. [10]

- The renderer accepts supplied graph titles, direct-grant evidence, and master Order without deriving Order or reading files. [11]

- The JSON/Markdown store this entry point drives. [12]
- `WorktreeContract` supplies task-root, contract, and lifecycle coordinates used by resolution. [14]
- The public dispatcher enters the task-root lock before its private body prepares and validates the edit, then delegates preview/apply to the central boundary. [32]
- The extracted helper atomically validates list/member shape and appends only missing canonical register scaffolds. [17]
- End-to-end cases pin orphan-leaf refusal and planning under an existing master. [20]
- Generic task-document edits preserve complete retired rows. [27]
- A special operation's answer reads its identity from the archive path when the called master has moved. [28]
- The live operation list incorporates sprint-linkage operations from `task_sprint_linkage`; removed `get`/`read_steps` are not listed. [29]
- The field's `LIFECYCLE` classification and `expectedKnowledgeEffects` test coverage. [23] [25]


- The shared settable allowlist belongs to `task_doc_phrases`, including `knowledgeMaintenanceScope`; the extracted applier consumes it. [22]



- The shared settable allowlist belongs to `task_doc_phrases`, including `expectedKnowledgeEffects`; model validation remains the declaration-shape backstop. [24]


- Removed `get`/`read_steps` are refused; rendered/projected grant display is separate from canonical task JSON. [30]
- Ordinary and remove operations prepare per-root document pairs for the same source-CAS transaction. [34]


- Completed typed rounds supply worker and curator counts; record-only correction revises its existing round. [35]


- Reason admission, threshold, and differing-harness/model inheritance boundary. [36]
- Record-only memory identity comes from memory authority, never the sibling code root. [37]
- File-local implementation of the stated review-lane contract. [38] [39]
- `replace` remains in the current operation list; dispatcher preparation uses `_replace` and candidate validation/publication. [1]
- `_replace` validates a full document through the shared create/build path and refuses slug/kind path moves. [6]
- The payload builder translates `TaskDocError` into structured refusals. [13]
- Normal dispatch prepares and validates the complete candidate; publication retains accepted sources, includes a resolved parent for changed sync or `waitsFor` changes, requires in-place agreement, and supplies prepared-batch overrides to dry-run rendering. [15]
- Create and replace share `_build_doc` (refusing `kind="light"` at `:793-794` and invoking register scaffolding); `_create` injects top-level `repo_id`/`slug` and refuses conflicting values. [16]

- `_prepare_task_doc_edit` (`:573`) enforces `enforce_review_target` before reading the selected snapshot, and `_build_doc` + central publication guards require a valid master/row for `subTask` writes. [18]

- The `replace` arm of candidate preparation builds its candidate through the shared create/replace builder. [19]
- Task edits are prepared with exact accepted sources before candidate validation/publication. [21]
- This facade exposes `TaskDocTarget`, `TaskDocEdit`, and `task_doc_tool`, while scalar/prose implementations are imported from `task_doc_content_edits`. [26]
- Canonical mutation, removed-read refusal, inline/by-file exclusivity and post-read byte budget, prepared-candidate validation, answered sync failure, invalid named-master refusal, parent in-place guard, and parent Order refresh remain separate boundaries. [31]
- Create defaults a new `subTask` to `pending` (`_pending_intent_review`); replace preserves an omitted existing review and candidate validation checks caller authority, erasure, and stage refusal before publication. [40]
- Edit preparation binds review stamps before recording the memory round. [45]
- `_prepare_task_doc_edit` delegates `begin_review`, `record_review`, and `record_route_review` to `apply_review_operation`. [48]
