# mcp/src/agents_remember/application/task_docs

| Field | Value |
| --- | --- |
| sourceRoute | `mcp/src/agents_remember/application/task_docs` |

## Governing Overview

[application overview](../overview.md)

## Purpose

This package owns the application seam for task-document authoring: operation dispatch, candidate validation, publication, checklist edits, execution-graph authoring, sprint linkage, and master retirement. `task_ref` provides typed task references and `task_reopen` provides the leaf-reopen route. Shared concerns have separate owners so the dispatcher does not duplicate their rules.

Packet requirement edits use alignment_sweep to report the master’s declared open siblings and their requirement identities as advice. task_doc_tools validates the candidate before deriving that advice, publishes task truth through its existing owner and adds the advice only to an ok result. The sweep edits no sibling packet and grants no release; response shaping carries its metadata separately.

## Hot Path Summary
task_doc_field_homes centralizes newly reserved section/head-note remedies and validates explicit nonempty waitsFor writes against same-master membership, self-reference and cycles before publication. Legacy sections/notes remain editable and removable. task_doc_content_edits owns content operations; task_doc_tools composes the prepared candidate with existing proof and publication guards. Dependencies are information, not a new start/refusal gate.

task_doc authoring no longer exposes successful get/read_steps projections or step_payloads. The early operation-removed answer guides canonical JSON/rendered-file reading. Ordinary writes deliver bounded phrases, create retains renderedPath, changed reviewState stays visible, and dry answers carry wouldLose/diff with independently retained locations; rich identity/preview/masterSync remains whole-result custody and a validly addressed parent-sync failure is an answered refusal. Invalid caller master references are refused by the shared master_json_path_from_ref resolver with TaskDocError during candidate validation after retirement-proof comparison, before publication; a changed or Order-refreshed parent must also pass the in-place document guard. Linkage reporting writes its facts JSON and delivers counts/location; attach/detach retain per-document previews internally. Shared task_doc_phrases owns the actual mutable allowlist, excluding seriesContractPath/enclosures. Publication refreshes the own leaf plus declared requirement copies with rollback, without turning copies into task authority. Strict model facts come from models/task_doc.py; no historical pending-model statement certifies a live session.

`task_doc_tool` resolves the task address (invoking `task_doc_review_target.enforce_review_target` before reading `task.json` so omitted-slug `begin_review`/`record_review` refuse with `review-target-slug-required` and leaf-context `slug="task"` refuse with `review-target-mismatch` while exempting atomic-master `record_route_review`; `_sibling_leaf_files` skips only confined regular non-symlink reserved `(basename, schema)` legacy contract sidecars via `is_reserved_legacy_sidecar` and fails closed on symlinks or invalid sibling JSONs through `_validate_sibling_task_doc`), dispatches special operations or prepares an ordinary candidate (`_create` injects top-level `repo_id`/`slug` into `fields` when absent and refuses mismatches), validates that candidate, and publishes or previews it. Publication rechecks accepted source bytes, derives affected projection scopes, writes task truth, invalidates those scopes, and rebuilds projections independently. `task_unstarted_evidence.py` checks actual code/memory-content and integrated commit cells; an existing enclosure is independent started evidence, and task, locator, lifecycle-operation, seat, and report facts also participate.

`record_review` and `record_route_review` share the fixed-list transition for sanctioned additions.
When the document carries route evidence, either operation can publish a BLOCK with a supplied
verdict reference. A changed repair tree needs a fresh routed verdict for closeout to use.

## Construction

### Dispatch And Candidate Validation

Recording a memory review captures the actual recorder from its launch binding and the handover from the leaf’s registered seats for the first recording of that round, and validates any supplied `verdictRef` via `require_bound_memory_verdict_ref` against the bound leaf contract (never a series contract) on both ordinary and record-only paths, accepting existing absolute, `role-reports/<rel>`, or `notes/reports/<rel>` paths and refusing invalid ones with `review-verdict-ref-invalid` (`TaskDocError`); omitted `verdictRef`, code rounds, and route reviews keep their existing rules. The generic memory-review edit carries those facts into its own recorded round. Code route-review evidence has its own operation.

> **Retained historical source account — superseded by the current route account:**
> The MCP payload adapter calls `task_doc_tool`. The dispatcher handles create, replace, field and checklist edits, review operations, and special operations. Sprint linkage and execution-graph authoring publish through their own functions; their operation payloads are merged with the standard document identity through `_sprint_doc_identity`. `read_steps` is a focused read-only checklist projection.

> **Retained historical source account — superseded by the current route account:**
> Ordinary candidates pass retirement-proof preservation, disposition and route-review authority, unresolved-unit preservation, terminal-status checks, master completion, register shape, and execution-topology validation before publication. Route-review preparation binds the selected source path and contract context. The exact semantic admission predicate inside that owner remains a bounded verification uncertainty here. The existing strict `TaskDocResponse` wire-shape claim likewise remains pending confirmation of its response-model owner.

### Publication And Projection Scope

> **Retained historical source account — superseded by the current route account:**
> `task_doc_publication.py` owns accepted JSON/Markdown source snapshots, exact source-conflict reporting, prepared-document publication, and preview. Dry-run preflight checks source currency and resolves the affected scope union through the same owners used by apply. Publication also refreshes task-document copies; a copy-refresh failure attempts restoration of the accepted source snapshots.

`task_doc_queue_scope.py` uses the closed field-effect classification to skip changes that do not invalidate projections and derive the canonical old/new affected sprint union for those that do. Task truth is the authoring authority; queue state is a disposable scheduling projection. A planning change does not itself establish lifecycle evidence or change downstream activation state. Per-contract activation and retained sync state remain downstream authorities whose next-admission behavior is not independently established by this bounded read.

The shared `publish_task_fact_mutation` composes validation, scope derivation, task publication and projection invalidation, then reports rebuild effects independently. In this task-document route it is called inside the explicit repository task-publication lock: `run_task_doc_call` covers source preparation and the central transaction covers validation, publication, copy refresh and rollback. The shared function alone is not the lock owner; its lack of a local lock is not evidence of a current task-document locking discrepancy. A projection rebuild failure is not itself permission to roll back already published task truth.

### Graph Titles And Raw Sections

`task_doc_graph_titles.py` rejects publication batches containing more than one graph-bearing document and builds the sole in-memory batch title context. Ordinary batches carry `(task_root, TaskDocument)` pairs, so each document retains its own destination; graph cardinality is checked over the documents in those pairs. The common publisher uses `write_task_doc_batch`, and `_prepared_task_doc_overrides` resolves each destination inside the declared repository task root, refusing an escape. Graph-title callbacks run through that publication route rather than establishing separate write authority.

Create and replace share `task_doc_section_scaffolding.py`. It validates a supplied `sections` container as a list whose members are mappings before changing it, then appends missing canonical register sections when the payload is a sprint. Model and register validators retain semantic ownership; malformed raw containers are not coerced.

### Leaf Construction

`_build_doc` rejects the removed `light` kind. Without an explicit kind it derives `subTask` from a leaf contract and otherwise defaults to `master`. With a resolved contract it stamps the series path and, for a leaf contract, enclosure registration and applicable lifecycle identity.

Current publication rechecks accepted JSON/Markdown source bytes and derives the candidate scope union through `validate_task_doc_transaction`. For a subTask without an explicit master field, that central guard resolves its folder master and requires the master kind and matching subtask number; a path-existence-only local guard is not publication authority. Other addressed master references remain candidate-validation responsibilities. `task_doc_tool` invokes `run_task_doc_call` before source preparation; nested publication is refused and the central transaction uses the same repository task-root lock through validation, publication, refresh and rollback. Keyed questions and flat-list edit types belong to `task_flat_list_edits`; the set-field allowlist belongs to `task_doc_phrases`.

Historical pre-central-publication account, not a current route: `_require_bindable_leaf_authoring` checked only whether `task_root/task.json` existed. Its stated first-start/attach binding intent did not prove a valid master from those bytes. That helper is retired; its former limitation does not authorize current orphan planning or publication.

### Checklist Operations

`task_doc_tools.py` registers thin adapters; `task_doc_steps.py` owns checklist addressing and mutations. `parent` selects the namespace for an existing target, and zero or multiple matches refuse. `set_step` updates one existing unit without creating it. `add_step` creates one unit, requires an ID and title, and refuses an existing ID in that scope. `remove_step` deletes one existing unit with a nonblank reason and appends an audit decision. `skip_step` retains an unresolved unit, marks it done, and records its intentional-skip disposition and decision.

A reasoned removal may delete a done unit and may operate on a Completed document. These are explicit exceptions preserved in the implementation. Removal means that the unit should never have existed; skipping means that a planned unit was deliberately not done. They remain distinct operations, and the dispatcher must not introduce a second addressing rule.

### Declared Knowledge Effects

`expectedKnowledgeEffects` is settable through `set_field`. The resulting whole document is model-validated before publication. The declaration belongs to a leaf, must be nonempty when present, and cannot repeat a subject/effect pair. Subject and requirement-reference forms, effect vocabulary, and strict entry shape are model concerns; `null` clears the declaration.

The field is classified as normative intent and participates in task-intent projection. An absent declaration is omitted from the canonical projection, so clearing only this declaration restores the otherwise-identical undeclared intent. The declaration model checks shape without reading knowledge; an unknown subject's worklist handling is stated by the owner but was not independently inspected here. The existing architect/approved-worker authorization rule is procedural rather than a demonstrated per-field role gate.

### Sprint Linkage And Retirement

`task_sprint_linkage.py` dispatches five operations: attach, detach, retire, archive sprint, and linkage report. `archive_sprint` delegates to its sibling sprint-archive owner. `task_doc.retire_master` archives an individual master, whether or not a sprint commands it, threading any commit-matched `postLandingDebt` from `RetirementReadiness` into `MasterRetirementProof` (omitted when `None`), top-level `postLandingDebt` answers, and preview/apply/retry `detail` notices without forgiving debt; `task_doc.archive_sprint` is the separate whole-sprint route.

Whole-sprint archiving surveys every still-live commanded master at readiness admission and names all readiness refusals together. Pending previews report masters without a row and row/document status differences without repairing either. `task_sprint_archive.py` finds moving masters’ enclosure contracts in their current live or archived folder and delegates removal to abandonment with `force=False`; staying masters are left alone, and missing, unreadable or refused enclosures receive named outcomes. Preview uses the same retirement plan without removal, including the directories still pending after a resumed archive; apply runs enclosure retirement after the master folders have moved. Enclosure outcomes are reported separately from review-artifact hook failures.

[task_master_retirement.py](task_master_retirement.py.md) owns both retirement paths. For a commanded master, it records the sprint candidate and archives the folder in one publication callback, restoring the folder and sprint source pair if an exception occurs before archival. For a master commanded by no sprint, it writes proof into the master's folder and moves that folder, restoring the folder and newly created proof state on failure. These restoration rules describe the retirement publisher; the task-document route's lock comes from its central transaction, not from inferring a lock in each callback.

[task_retirement_shared.py](task_retirement_shared.py.md) supplies the request payload, nested-master refusal, and archive hook. The hook delegates review-artifact cleanup with both repository paths and reports caught exceptions as failures. A hook failure leaves the retirement retained and reports `retired-with-hook-failures`, `ok=false`, and a same-request retry for the hook. [task_retirement_authority.py](task_retirement_authority.py.md) prevents generic edits from changing complete retired rows, including proof, name, scope, and status.

[task_sprint_context.py](task_sprint_context.py.md) holds request, sprint-reading, candidate-validation, transaction, and preview helpers; [task_sprint_candidates.py](task_sprint_candidates.py.md) holds detach construction and `SprintLinkageError`; [task_execution_graph_mutations.py](task_execution_graph_mutations.py.md) holds graph-authoring models and handlers, including the retirement edge-removal helper. Their detailed shared-helper predicates and the retirement sprint-edit caller remain bounded verification uncertainties.

### Recovery And Refresh Checks

Unstarted-task evidence is derived from canonical task and lifecycle facts rather than waiting-queue state. Missing, unreadable, and started evidence remain distinct; commit evidence uses the four actual output cells, while a readable enclosure independently establishes started evidence.

The shared `validate_memory_refresh_attestations` composes sidecar and route-overview body checks, collecting either surface's error before refusing. A current memory-quality caller supplies separate evidence for the two surfaces. The original assertion that curator preparation and closeout each call it independently is retained as an integration claim awaiting confirmation of both caller paths; it is not evidence that validation ran for this proposal.

## Invariants And Boundaries

- Task-document publication and rendering authority must remain explicit and centralized. The package calls shared `tasks.store` writer APIs; the application seam is not itself the complete low-level writer implementation. The reviewed writer authority lives in `mcp/test_support/agents_remember_test_support/code_quality/single_owner.py`. The allowlist is enforcement source, not an acceptance result of this account.
- Task truth owns authoring. Waiting projections must not freeze otherwise-valid task edits or erase durable claimed/running/commit lifecycle evidence. The exact lifecycle-preservation predicates were not inspected here.
- The task-document caller and central transaction explicitly serialize preparation/publication under the repository lock. Accepted source CAS, task publication, copy refresh/rollback and disposable projection effects retain separate responsibilities; the low-level shared fact function is not an alternative lock owner.
- A publication batch admits at most one graph-bearing document, with a shared cardinality owner. No split retry or silent title fallback is part of that owner's implementation.
- Raw-section scaffolding validates the entire supplied container/member shape before mutation and preserves typed errors.
- Leaf publication no longer relies on the retired path-existence-only helper. The central unbound-subTask guard reads the actual folder master and its row number; it is not a claim that every other binding predicate lives in that one guard.
- Commanded-master completion uses `tasks/readiness.py::master_is_terminal`: abandonment is terminal without resolving remaining planning rows; Completed is terminal only when there are no completion blockers. The topology route still names every incomplete commanded master.
- Generic task edits preserve complete retired rows. Retirement and intentional checklist removal retain their explicit audit requirements.
- Declared knowledge effects are leaf-only normative task intent. Role authorization remains procedural; declaration-shape validation does not establish that a knowledge subject exists.
- Ordinary declaration handling does not read knowledge. Retirement delegates cleanup with the memory-repository path, so the original package-wide claim of no memory-repository contact is too broad. Direct coordination-ledger access was not independently established or excluded by this bounded read.

## Lifecycle And Historical Context

The prior card records that these modules moved from flat `application/` into this package, and that extracting the step plane reduced a dispatcher reported at 1,243 lines against an armed 1,200-line limit. Those are historical accounts, not current size or acceptance evidence; their historical authority was not inspected.

The prior card also records developer authorization of reasoned removal from done units and Completed documents, architect/approved-worker authorship of knowledge-effect declarations with adversarial packet review, and the standing restriction that no real task document may carry the field before the L37 install because older installed runtimes reject unknown fields. The removal exceptions are visible in current source. The procedural rulings, install milestone, and current installed-runtime authority are not resolved here; no current lifecycle status or release acceptance is asserted.

The existing statement that finalizing a master never archives it remains an integration claim pending inspection of the finalization owner. No tests, validation commands, writes, or acceptance actions were executed for this proposal.

## External grant display, separate authoring

> **Retained historical source account — superseded by the current route account:**
> Task get/preview may display readable external grants; publication reads a batch-local census, but grants are not authored TaskDocument fields. Branch review uses explicit canonical leaf opt-in and current grant with exact series binding. Enclosed leaf start/attach keeps its enclosure; granted role preparation does not create one.

## Historical Citation Provenance

> **Retained historical source account — superseded by the current route account:** Task-first publication and projection refresh, with shared preview and source preflight; atomic-lock intent has the disclosed discrepancy. (original reference 1, retained provenance only)
> **Retained historical source account — superseded by the current route account:** Zero-or-one graph-bearing publication batch and in-memory title context. (original reference 2, retained provenance only)
> **Retained historical source account — superseded by the current route account:** Atomic raw-section shape validation and missing-register scaffolding. (original reference 3, retained provenance only)
> **Retained historical source account — superseded by the current route account:** The step plane owns exact addressing, mutations, and the focused read projection. (original reference 4, retained provenance only)
> **Retained historical source account — superseded by the current route account:** Execution evidence checks real code and memory output cells. (original reference 6, retained provenance only)
> **Retained historical source account — superseded by the current route account:** Canonical task, locator, enclosure, operation, seat, and report facts determine unstarted evidence. (original reference 7, retained provenance only)
> **Retained historical source account — superseded by the current route account:** The sprint retirement route publishes the sprint edit with the folder move and restores sources and folder on pre-archival failure. (original reference 8, retained provenance only)
> **Retained historical source account — superseded by the current route account:** The lone-master route writes its proof into the master's folder and moves that folder. (original reference 9, retained provenance only)
> **Retained historical source account — superseded by the current route account:** Caught archive-hook exceptions are reported failures. (original reference 10, retained provenance only)
> **Retained historical source account — superseded by the current route account:** Generic task-document edits preserve complete retired rows. (original reference 11, retained provenance only)
> **Retained historical source account — superseded by the current route account:** The shared fact publisher performs publication, then invalidation and independent rebuild without acquiring a lock in this function. (original reference 12, retained provenance only)
> **Retained historical source account — superseded by the current route account:** Commanded-master completion requires abandonment or Completed without completion blockers. (original reference 14, retained provenance only)

A newly created subTask with no supplied `intentReview` receives `pending`. The shared candidate guard prevents erasing an existing answer, permits its change only by the bound Architect or a developer without a seat binding, and refuses an open-review transition from planning or abandoned to `inProgress`. Replace preserves the answer when omitted. Master and sprint archive hooks also receive the task-derived explainer root: preview lists would-retire environments without retiring them, and partial or failed environment cleanup remains failed hook evidence after the task retirement.

## Evidence

- Source preparation and central publication use the repository lock, exclude nested publication and validate accepted bytes; the unbound-subTask guard reads its actual master and matching row number rather than only path existence.

- task_doc authoring no longer exposes successful get/read_steps projections or step_payloads. The early operation-removed answer guides canonical JSON/rendered-file reading. Ordinary writes deliver bounded phrases, create retains renderedPath, changed reviewState stays visible, and dry answers carry wouldLose/diff with independently retained locations; rich identity/preview/masterSync remains whole-result custody and a validly addressed parent-sync failure is an answered refusal. Invalid caller master references are refused by the shared master_json_path_from_ref resolver with TaskDocError during candidate validation after retirement-proof comparison, before publication; a changed or Order-refreshed parent must also pass the in-place document guard. Linkage reporting writes its facts JSON and delivers counts/location; attach/detach retain per-document previews internally. Shared task_doc_phrases owns the actual mutable allowlist, excluding seriesContractPath/enclosures. Publication refreshes the own leaf plus declared requirement copies with rollback, without turning copies into task authority. Strict model facts come from models/task_doc.py; no historical pending-model statement certifies a live session.

- Task authoring defaults and preserves the intent-review answer; its candidate guard checks caller and stage. The existing archive hook carries the task-derived explainer root and retains cleanup failures.

- The shared set-field allowlist includes the knowledge-effect declaration and belongs to the phrase owner. [5]

- Task-document batches keep each root/document destination, check one graph-bearing document and refuse task-root escapes before the common batch publisher. [16]
- Audited never-started discard retains source/evidence CAS and central preview/publication; reopen delegates the exact same contract identity to its owner. [17]

- Packet requirement edits use alignment_sweep to report the master’s declared open siblings and their requirement identities as advice. task_doc_tools validates the candidate before deriving that advice, publishes task truth through its existing owner and adds the advice only to an ok result. The sweep edits no sibling packet and grants no release; response shaping carries its metadata separately. [19]

- Whole-sprint readiness collects all live-master refusals; pending row surveys are read-only; moving-master enclosure plans use current-folder contracts and safe abandonment, with pending retirement retained in resumed previews. \[20] [20]

- The dispatcher derives stamps for memory review from the bound task and repository. [25]
- A generic `record_review` call validates supplied memory `verdictRef` values through `require_bound_memory_verdict_ref` and can publish a route BLOCK when it records a sanctioned code addition through `addedFindings` and prior route evidence exists. [26]

- Source preparation and central publication use the repository lock, exclude nested publication and validate accepted bytes; the unbound-subTask guard reads its actual master and matching row number rather than only path existence. [13]

- task_doc authoring no longer exposes successful get/read_steps projections or step_payloads. The early operation-removed answer guides canonical JSON/rendered-file reading. Ordinary writes deliver bounded phrases, create retains renderedPath, changed reviewState stays visible, and dry answers carry wouldLose/diff with independently retained locations; rich identity/preview/masterSync remains whole-result custody and a validly addressed parent-sync failure is an answered refusal. Invalid caller master references are refused by the shared master_json_path_from_ref resolver with TaskDocError during candidate validation after retirement-proof comparison, before publication; a changed or Order-refreshed parent must also pass the in-place document guard. Linkage reporting writes its facts JSON and delivers counts/location; attach/detach retain per-document previews internally. Shared task_doc_phrases owns the actual mutable allowlist, excluding seriesContractPath/enclosures. Publication refreshes the own leaf plus declared requirement copies with rollback, without turning copies into task authority. Strict model facts come from models/task_doc.py; no historical pending-model statement certifies a live session. [15]

- Task authoring defaults and preserves the intent-review answer; its candidate guard checks caller and stage. The existing archive hook carries the task-derived explainer root and retains cleanup failures. [18]
