# mcp/src/agents_remember/tasks/document.py

## Governing Overview

[overview](overview.md)

## Purpose

The `ar-task-document/v1` schema: the persisted, JSON-primary source of truth for a
task's plan and progress. `task.md` is a render of it; the JSON is never produced by
parsing markdown back.

## Code Commentary

IntentReview admits only pending/review-first/go; agreedRevision rides go and carries nonblank revisionId, sha256 and unique packetVersions. Agreement resolver searches retained decimal revision directories and refuses symlink parents/entries. digest_verified accepts either the retained manifest byte SHA-256 or its declared artifactDigest/artifact_digest matching the recorded digest; otherwise it is false. This does not authenticate every manifest byte in declared-artifact mode.

### Logic

`TaskDocument` (and the nested `Step`/`SubStep`/`Decision`/`CodeExample`, plus
`TaskEnclosureRef`, `SubTaskRef`, and `Section`) extend `_Doc`, a `BaseModel` with
`extra="forbid", populate_by_name=True` — unknown keys are a schema error and field
name or alias both validate. The `schema_` field defaults to `TASK_DOCUMENT_SCHEMA`
and serializes under the `schema` alias. `DocKind` is `light`|`subTask`|`master` — `light` is
retained only so any legacy `light` document still loads; the `task_doc` application entry point does not author
new ones (every task is master/leaf). `DocStatus` uses the shared model vocabulary
(`planning`|`inProgress`|`Completed`|`abandoned`), including the deliberate
not-taken terminal state, so the rendered `**Status:**` line is always valid; `StepStatus` is a 4-state (`pending`|`inProgress`|`blocked`|`done`) carrying the
dashboard's granularity. `seriesContractPath` names the root task series contract when one exists, and
`enclosures[]` names leaf enclosure contracts (`leafId` + `enclosurePath`) that can bind the doc to a
lifecycle through observer projection. A `master` carries the series index — `subTasks` (`SubTaskRef`:
number/name/file/status/scope, plus the optional `masterRef` of a sprint's typed row and the optional
`retirement` proof of a retired master) — and an ordered `sections` render plan (`Section`:
`freeform`|`subTasks`|`sharedDecisions` + heading + body); a `@model_validator(mode="after")`
keeps the kinds disjoint (master forbids `steps`/`codeExamples`/`codeExamplesNote`/`lifecycleId`;
`light`/`subTask` forbid `subTasks`, `orchestrates`, and non-freeform `sections` but may carry
freeform `sections` (R4), and forbid `codeExamplesNote` alongside non-empty `codeExamples`).

A master may also carry `orchestrates: list[str]` (the orchestration-command relation): a
master doc with a non-empty list **is** an orchestration task, and each entry names a master task
it commands (its task folder, doc id, or title — the dashboard matches forgivingly). Additive by

A task document may also carry optional `consolidationList: ConsolidationList` (`{families?, rules?}` naming at least one `FAM-…` or `INV-…` ID, defined in `tasks/consolidation_list.py`), which marks the leaf as a memory-only consolidation pass; `master` documents forbid `consolidationList`. Expected-knowledge-effects validation lives in `tasks/expected_effects_check.py`.
design — `default_factory=list`, no new `DocKind`, no migration; docs without the field validate
and serialize exactly as before, and masters named nowhere stay top-level.

The sprint document also carries first-class `seats` (`SprintSeat`:
role/label/identity/state — the manager-seat precedent on master docs, so seat task documents leave
the sprint task index while existing ones stay on disk as historical records) and a `subTasks` row
may carry a typed `masterRef` (`TaskDocumentRef` — the exact commanded master document it tracks,
rendered as a real markdown link). Both are sprint-only by validator
(`_check_sprint_rows_and_seats`): a `masterRef` row requires a master with non-empty `orchestrates`.
Seats and `integrationBranch` use `is_sprint`, which also accepts a master retaining a retirement row;
seat roles are unique among planned/active seats (a retired → active
succession of the same role is the only reading consistent with a `state` field). The role
altitudes are declared here once (`document.py:94`) — `SPRINT_ROLES` (architect/orchestrator/
investigator), `MASTER_ROLES` (manager), and structural `LEAF_ROLES` (worker/reviewer/curator/consolidator; distinct from ordinary vs consolidation leaf seat selection in `tasks/consolidation_task.py`) — while
`REVIEWER_ALTITUDES` explicitly makes reviewer the one polymorphic role across sprint, master, and
leaf review manifestations. `SprintSeat` consequently permits reviewer alongside the ordinary
sprint roles. `document_refs` re-exports these definitions (importing from it here would cycle).

Execution topology is explicit and separate from containment. A commanded master declares the
closed `executionNature` value `organizational` or `atomic`; an orchestration sprint instead owns a
`SprintExecutionGraph` of `SprintExecutionNode` nodes and reasoned predecessor/successor edges.
A node is either a `master` lump (the whole master) or a `segment` (one master
ref plus a non-empty, unique `leafIds` list); a legacy bare `{repository, path}` node lifts to a
lump on parse and serializes back to the bare shape, so lump-only graphs round-trip
byte-identically. Python equality and hashing are structural node identity only: kind, ref, and
leaf list. A caller asking which master owns a node compares `node.ref`; a caller selecting a leaf
uses endpoint resolution. Edges
(`SprintExecutionEdge`) gain an optional `judgmentId`, and each endpoint is a bare ref or a
`SprintExecutionEndpoint` (`ref` + `leafId`); both models are defined in `models/task_execution_edges.py`
(shared with the master-retirement proof) and imported into this module, addressing the segment that contains that leaf;
resolution to exactly one node happens in graph validation, never at endpoint parse time. The graph rejects
duplicate nodes/edges, self edges, undeclared or ambiguous endpoints, blank reasons/judgment ids,
and cycles; it enforces sprint-wide leaf-ownership uniqueness plus lump/segment mutual exclusion
per master, then derives deterministic topological waves over nodes without persisting positions.
The intrinsic algorithm lives in `execution_graph_validation.py`: one endpoint index
and one resolved-edge population serve admission, waves, placement predecessors, and deterministic
cycle discovery. `SprintExecutionGraph` retains the persisted schema and its `ValueError` surface,
records exact `execution_graph_validation_work`, and delegates both initial admission and later wave
reads to the same indexed analysis. Named cycle refusals come from that one analysis.
Legacy absence remains parseable only for the finite migration path; no validator infers a default.

`derived_leaf_placement` maps one master's planned leaf ids onto its authored segments and derives
a pure, never-persisted placement for unplaced leafs — a master's leaf set that grew after graph
authoring — into the master's latest unblocked segment (latest by derived wave, then declaration
order; `derived_all_blocked` flags the all-segments-blocked fallback). `leaf_placement_facts`
shapes unknown/unplaced placements as reported facts (never silent, never auto-written), and
`numbering_drift_hints` reports leaf-numbering inversions across derived waves as facts that never
refuse.

Current presentation owner: [progress](progress.py.md) supplies the re-exported `step_total`, `step_done`, and `current_step`. Counts are major-only (`len(doc.steps)` and major status `done`), not a nested-leaf rollup. Current selection still walks nested units: in declaration order, prefer each major active/blocked step then its active/blocked substeps; if none is active, prefer each unfinished major then its unfinished substeps, else None. Completion readiness remains [readiness](readiness.py.md), which independently checks every major and nested status; a full display count is not proof of completion.

Series progress reads the master's declared rows. `series_total` counts non-abandoned rows,
`series_done` counts rows declared `Completed`, and `series_abandoned` reports abandoned rows separately.
Abandonment counts as neither completed nor outstanding work. A completed parent row remains authoritative
even when the leaf has internal steps still open; these figures never roll up leaf steps.

A `Step` also carries an optional `outcome` (R2): the checkbox-line deliverable, distinct from the heading
`title`. It is `None`-defaulted so `exclude_none` keeps existing step JSON byte-identical; the renderer puts
`outcome` on the `- [ ]` line (a bare step with neither `outcome` nor substeps renders as just its heading).

A `Step` also carries an optional `note` — the same free prose `SubStep`
carries, `None`-defaulted for the same byte-identical `exclude_none` reason. Any future "the caller's field vanished" report on a persisted
model should first ask whether the field is declared here at all. `Step.note` is classified `AUDIT`
in `document_field_effects.py`; that taxonomy is exhaustive and fails closed, so an unclassified new
field refuses validation before write.

A leaf doc also carries an optional `codeExamplesNote` (R3): a free string explaining why `codeExamples`
is empty (e.g. "Drafted at the plan gate."), so a deferred planning slice reads as *deferred* rather than
as if no examples are needed. It is `None`-defaulted (`exclude_none` keeps existing JSON byte-identical);
the kind guard forbids it on a master and forbids pairing it with non-empty `codeExamples`.

For lossless round-trip of our real hand files (R4), a leaf doc also carries: a descriptive `statusNote`
(rendered as a suffix beside the strict status enum — the enum stays the dashboard lever), `headerNotes`
(a `HeaderNote` list → extra `**Key:** value` header lines such as Verified/Source), and freeform
`sections` (the master field, also legal on a leaf, `freeform` kind only — rendered after References as
the escape hatch for bespoke prose; the standard template sections stay the backbone).

The route-review record is self-content-addressing. `RouteReviewUnit` carries
`evidenceSha256` per evidence file, and `RouteReviewRecord` carries `verdictSha256`,
`dependencies` (the typed `route-review/v1` declaration), and `recordDigest`. The record validator
requires all content-addressing fields together, validates the declaration against the route-review
policy, and forces `recordDigest` to equal the canonical SHA-256 of the record's own JSON bytes (`RouteReviewUnit` lives in `tasks/route_review.py:42-56` and `RouteReviewRecord` lives in `tasks/route_review.py:334-402`, distinct from the earlier approved-round/review-state definitions in `tasks/route_review.py`).

### Invariants And Boundaries

- Persisted/served contract, **not** an MCP response model (peer of
  `observer.projection`); it round-trips, so changes must stay backward-readable.
- New optional slots `completedAt: str | None`, `waitsFor: list[str] | None`,
  `nonGoals: str | None`, and `acceptance: str | None` default to None. The model
  declares no new timestamp format, dependency-ID/cycle or field-home gates for them;
  explicit dependency writes and reserved prose homes are checked by task_doc_field_homes.
  Persisted executionGraph remains sprint-only; ordinary-master Order is derived elsewhere.
- The markdown checkbox is binary; the richer `StepStatus` lives only in the JSON.
- `schema_` must serialize as `schema` (alias) — always dump `by_alias=True`.
- **`light` is load-compatibility only:** the `DocKind` literal keeps `light` so legacy documents still
  deserialize, but `task_doc` create/replace refuse to author it (`application/task_docs/task_doc_tools.py`) — new
  tasks are `master` or `subTask` (leaf).
- A master carries **no authored `lifecycleId`** (validator-enforced): it spans the series, not one
  leaf lifecycle. The observer still projects the master as an active task document with
  `lifecycleId=None` unless a root lifecycle is structurally attached.
- `seriesContractPath` and `enclosures[]` are linkage fields, not a second task schema; they let root
  series contracts and leaf enclosure contracts coexist under `ar-task-document/v1`.
- **Declared subtask status is authoritative (R1):** `series_done` reads the master's
  `subTasks[].status`, never a slice's leaf-step rollup — a subtask marked `Completed` is done in the
  series even with open internal boxes.
- **`codeExamplesNote` describes an absence (R3):** valid only on a leaf doc with empty `codeExamples`;
  the renderer shows it in place of the "no code examples" placeholder.
- **Leaf escape hatch (R4):** a leaf may carry freeform `sections` + `headerNotes` + a `statusNote`; the
  `subTasks` series index and non-freeform sections stay master-only, and `DocStatus` stays a strict enum
  (the `_MARKER`/observer lever — never loosened to a free string).
- **`orchestrates` is master-only:** the validator rejects it on `light`/`subTask` docs
  ("a {kind} document has no orchestrates (master-only)") — an orchestration task is a `master`
  doc carrying command membership or a retained retirement row, never a new kind. The shared
  `is_sprint` predicate keeps a retired-only master at sprint altitude despite empty `orchestrates`.
- **Acyclicity refusals name the cycle:** `derived_waves` raises with the exact cycle members,
  never a bare "must be acyclic" — the delegated member search remains deterministic by declaration
  order and shares the admitted indexed edge population.
- **One intrinsic graph analysis:** node/leaf/edge validation, wave derivation, placement
  predecessors, and cycle reporting all consume `execution_graph_validation.py`; the exact operation
  record is available through `execution_graph_validation_work`.
- **Node identity is structural:** `SprintExecutionNode` compares only with another node and hashes
  `(kind, ref, leafIds)`. It never aliases `TaskDocumentRef`; legacy bare-ref lifting and wire
  serialization are independent and remain unchanged.
- **Route-review content addressing is all-or-nothing (R03):** partial digest fields, an invalid
  dependency declaration, or a non-matching record digest all refuse validation, so no record can
  mix hashed and unhashed evidence.
- **Derived placement resolves on terminal state, not completion (master abandonment):**
  `derived_leaf_placement` consumes `resolved_refs` — the masters that reached a terminal decision,
  `Completed` **or** `abandoned` — never a completed-only set. A segment blocked only by an abandoned
  master is therefore scheduled instead of blocked forever, and callers build that set with
  `tasks/readiness.py::master_is_terminal`. Abandonment must stop gating dependents, because
  otherwise dropping a master would be worse than leaving it open.

### Todos

None.

## The `knowledgeMaintenanceScope` Field

`TaskDocument` carries `knowledgeMaintenanceScope: bool | None = None`. A leaf whose document sets it to
`true` is a knowledge-maintenance leaf: its change-to-knowledge worklist classifies **every** entry of its
memory base (K_B), not only those its code change reaches. Absent means false; only `true` is ever
written. The field is optional, so a document without it loads.

- It is classified `LIFECYCLE`, not `NORMATIVE` (architect ruling 4): a normative slot outside the
  `task-intent/v1` allowlist would be refused, so the field stays out of the intent digest.
- `set_field` may set it (`application/task_docs/task_doc_phrases.py`'s `_MUTABLE_FIELDS`), and the renderer
  shows it as a `**Knowledge maintenance scope:** \`true\`` header line.
- The worklist reads it through `application/knowledge_worklist/leaf.leaf_maintenance_scope`, which uses the strict lookup (`strict_leaf_doc`): a document that exists but cannot be read makes the run `incomplete`, never the default scope.

- The worklist reads it, since MIK-R09 through the strict lookup inside the run's fail-closed read (an unreadable document is `incomplete`, never the default scope). [2]

## The `expectedKnowledgeEffects` Declaration

`TaskDocument` carries `expectedKnowledgeEffects: list[ExpectedKnowledgeEffect] | None = None`: the invariant
and family effects a leaf expects, declared before implementation by the architect (or by the worker with
the architect's approval) through `task_doc`. Absent means no declaration, and every worklist item is then
`unplanned`.

- **`ExpectedKnowledgeEffect`** has exactly three fields (`extra=forbid` through `_Doc`): `subject`
  (`DECLARED_SUBJECT_PATTERN`: `invariant:<INV-ID>`, `family:<FAM-ID>` or `new:<hand-off label>`), `effect`
  (the shipped `EffectLabel`, so the vocabulary is unchanged) and `requirementRef`
  (`REQUIREMENT_REF_PATTERN`, `<stable ID>@v<n>`, ruling Q5). The patterns are imported from
  `models/knowledge_files/planned.py`; the task plane checks shape only and never reads knowledge, so an ID
  the memory does not hold is the worklist's `subject_unknown` fact.
- **`check_expected_knowledge_effects`** (`tasks/expected_effects_check.py:35`, invoked from `document.py:1130`, while `:206` defines the structural `LEAF_ROLES` registration role set), called with the document’s requirements, retains the master/nonempty/duplicate-key checks. When requirements contains typed `ApprovedRequirementPacketRef` entries, each declared `requirementRef` must match a listed `stableId@version`; unknown references refuse. With no typed packets this added membership check does not apply. This schema-only check neither reads packet contents nor approves a requirement. Two declarations with the same subject/effect still collide even under different references.
- It is classified `NORMATIVE_INTENT`, unlike `knowledgeMaintenanceScope`: it is in the `task-intent/v1`
  allowlist as an optional slot, so a declaration changes the leaf's intent digest while an absent one leaves
  every existing digest unchanged (`task_intent.py`).
- `set_field` may set it (`_MUTABLE_FIELDS`), and the renderer shows it as an `**Expected knowledge
  effects:**` header block.
- `TaskDocument` forbids unknown fields, so a build without this field cannot read a document that
  declares it. The store writes with `exclude_none`, so a write never emits the key as `null`.

- One declaration: subject form, effect label and requirement reference. [3]


- The refusals: a master document, an empty list, a requirementRef naming no packet, and a repeated subject and effect. [4]


- The shared patterns. [7]
- The field's tests: optional, normative, settable, rendered and refused when malformed. [8]

## Current Contract

TaskDocument adds optional independent memoryReviewState typed with the memory-only round validator. In ordinary reads all fields still validate strictly. Only within the context-local launch tolerance, validation errors wholly located under reviewState/memoryReviewState may be retried with those broken lanes temporarily None; all other task identity, plan and topology still validate. Exact raw broken lane values and diagnostics are stored privately, review_read_error exposes the diagnostic, and wrapped serialization restores raw evidence unless include/exclude omits that lane. Begin/record reject that recovered document rather than overwriting damaged review evidence. Recovery restores context binding on exit, not task mutations.

The governing workflow opens an independent memory review after CODE PASS on the same task using begin_review/record_review with reviewKind=memory. It has its own immutable baseline and shrinking IDs, under the same settings limit and extra-round approval rule, and never resets code reviewState. This describes the candidate contract, not a claim that the serving build already supports it.

This account is bound to the candidate source, not a claim of a running serving build or a fresh execution/acceptance verdict.

`TaskDocument` also declares optional `workerAssumptions: ProducerAssumptionAccount | None = None` on `subTask` documents (forbidden on `master` documents by `_check_master_fields`, classified `EVIDENCE` in `document_field_effects.py`, and settable through `_MUTABLE_FIELDS`) carrying exact 3-state Worker reliance assumptions (`None` absent, empty `entries` none-declared, or non-empty entries).

`TaskDocument` also declares optional `proofRequiredTargets: tuple[InvariantId | FamilyId, ...] = ()` (validated unique via `require_unique`, omitted when empty by `_preserve_unreadable_review` so legacy documents stay byte-identical, classified `NORMATIVE` in `document_field_effects.py`, projected into `task-intent/v1` when non-empty, and settable through `_MUTABLE_FIELDS`), declaring guarantees that independently require live formal proof coverage regardless of `FCL-*` existence.

The document API re-exports the review-addition request and amended-round types from the review model.

## Evidence


- Reason admission, threshold and differing-harness/model inheritance boundary. [24]

- Child start enters the review-tolerance scope after root validation. Context variables do not cross exec. [26]

- Record-only memory identity comes from memory authority, never the sibling code root. [27]

- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [28]


- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [29]




- Expected effect requirement references must name a listed stableId/version when typed packet references are present; no packet is resolved by this schema check. [22]


### Docs References

No Domain Documentation sources are configured for this repository-internal persisted model.

No relevant external documentation was available after checking the configured source registry.

### Repo-Internal References

- The step unit now declares `note` beside `outcome`/`status`/`substeps`, so a top-level note has somewhere to be stored. [9]
- Node equality/hash are structural while legacy bare-ref parse/serialize compatibility remains a separate wire concern. [10]
- The persisted graph delegates admission and waves to one indexed analysis while preserving the schema validation surface. [11]
- Public endpoint resolution remains available, but canonical admission no longer performs repeated public scans. [12]

- EvidenceDependencies and its required-kind/currentness and canonical-hash helpers own the R03 declaration vocabulary; preserve the unchanged helper targets while relocating the stale model definition extent. [14]

- Derived placement treats a terminal master (`Completed` or `abandoned`) as resolved, so abandonment stops gating its successor segment. [15]

- A retirement proof requires an abandoned row without a live master reference; a legacy seat file may remain. [16]
- The edge and endpoint models the graph uses are imported from the shared edge module. [17]

## A Retired Master's Row

`SubTaskRef.retirement` holds a `MasterRetirementProof` (`models/task_retirement.py`) on the plain row that a
sprint keeps for a master it retired. `SubTaskRef._retired_row_is_plain` accepts a proof only on a row whose
status is `abandoned` and which carries no live `masterRef`. It may retain a legacy seat row's `file`,
keeping its historical JSON and Markdown reachable without restoring live master membership. The proof is an audit record: its fields are classified `AUDIT` in
`document_field_effects.py`, and generic task-document edits cannot add, change or remove it (the application
layer refuses them). The document model stays strict (`extra="forbid"`), so a build that predates the
`retirement` key cannot parse a sprint that holds such a row.

## Task Boundary Selection

Task-document readers derive canonical sprint, master, and leaf containment used by source-lineage
and route-review authority. Those document relationships, not branch names or runtime ids supplied by
an agent, select the task boundary.

## Named Cycle Refusals

`SprintExecutionGraph.derived_waves` raises `execution-graph must be acyclic; cycle members:
A -> B`. It delegates the Kahn/DFS work to the one indexed intrinsic graph analysis and keeps
the thin `_find_cycle_members` compatibility helper on the same algorithm. The refusal dialect stays
a `ValueError`-family shape that the application boundary translates to the typed `TaskDocError`
family.

## Route-Review Content Addressing

The route-review record binds per-evidence-file SHA-256 digests, the `route-review/v1`
dependency declaration, and a canonical self-digest; `build_route_review` stamps all three from the
exact evidence bytes.

- Series progress excludes abandoned rows from the total and reports them separately. [18]
- Sprint identity includes retired-only masters; seats and integrationBranch use that predicate. [19]

## Investigator in the role vocabulary

The structural role vocabulary uses canonical Investigator. That value keeps task-document ownership, index and seat classification; it does not make a task document or display label into runtime start authority. The launch-selection resolver separately admits Investigator’s non-leaf reference patterns.

- Canonical role constants include Investigator at sprint altitude and Reviewer at sprint/master/leaf altitudes; this is role vocabulary, not launch authority. [20]

## Refreshed current evidence

- The optional field and its comment. [1]
- The optional field and its comment. [5]

- The check runs in the document validator. [6]

## Product-Record Decision Marking

`is_product_record_decision` marks a decision-log entry as a product-written record (not an
authored decision) from the writers' own constants: exact `PRODUCT_RECORD_DECISION_EXACT`
(retained legacy Finalize lifecycle text) or the `PRODUCT_RECORD_DECISION_PREFIXES` (removed-step
and skip-step prefixes). The page matches no text and the stored shape is unchanged; the
projection carries the marking for the newest-five rule.

Current finalization does not append that exact decision; it stamps own `completedAt` on first completion and retains existing decisions. The exact constant is still a legacy-display classifier, not a current writer contract.

- Exact legacy Finalize text and removed/skip-step prefixes still classify product records by text; collisions remain possible. Current finalization stamps own completedAt and leaves logs intact, so this constant is not a claim of current Finalize decision writing. [21]

- IntentReview admits only pending/review-first/go; agreedRevision rides go and carries nonblank revisionId, sha256 and unique packetVersions. Agreement resolver searches retained decimal revision directories and refuses symlink parents/entries. digest_verified accepts either the retained manifest byte SHA-256 or its declared artifactDigest/artifact_digest matching the recorded digest; otherwise it is false. This does not authenticate every manifest byte in declared-artifact mode. [30]



- Completed typed rounds supply the worker and curator counts. Incomplete history is reported, and a record-only correction revises its existing round. [23]




- The route-review record validates its typed dependency declaration and self-digest. [13]


- Launch scope opts in to review-only tolerance and forwards the same request reason. [25]

- `TaskDocument` adds optional subTask-only `workerAssumptions: ProducerAssumptionAccount | None = None` and forbids it on master documents in `_check_master_fields`. [31]
- `TaskDocument` declares optional unique `proofRequiredTargets: tuple[InvariantId | FamilyId, ...] = ()` and omits it when empty during serialization. [32]
