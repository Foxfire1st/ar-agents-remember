# mcp/src/agents_remember/tasks/document_field_effects.py

## Governing Overview

[Tasks overview](overview.md)

## Purpose

Owns the exhaustive, schema-derived classification of every persisted task-document field by the
state planes it may affect, and the mutation-class derivation that decides whether one exact
accepted/candidate task delta invalidates disposable closeout projections. It prevents a reader
from using whole-document bytes as a proxy for one semantic concern and refuses schema growth
until the new field is classified.

## Code Commentary

intentReview and its state/decisionRef/agreedRevision, plus revisionId/sha256/packetVersions, are NORMATIVE fields.

`consolidationList` (`ConsolidationList.families` and `ConsolidationList.rules`) is classified as `LIFECYCLE` (`operational-audit`) in `TASK_DOCUMENT_FIELD_EFFECTS` (`:104-114, 182, 334, 450`), so consolidation-list edits alone do not invalidate closeout projections.

### Logic

`TaskDocumentFieldEffect` defines the closed planes: structural topology, normative intent,
completion readiness, progress, evidence, lifecycle, and prose audit. `TASK_DOCUMENT_FIELD_EFFECTS`
classifies every field on `TaskDocument` and all nested persisted models. Validation recursively
discovers the live Pydantic schema and refuses missing models, missing or stale fields, and empty
effect memberships. `TaskDocumentFieldEffectProjector` validates the runtime model before projecting
only fields carrying one requested effect; nested models and containers are projected recursively.

`Step.note` (`tasks/document.py`) is classified here as `AUDIT`: free prose about one unit is an operational-audit fact, so an audit-only edit can never invalidate a closeout projection. The classification taxonomy is **exhaustive and fails closed**, so adding a persisted field without a classification refuses before write rather than silently widening an effect plane.

The mutation half maps each effect plane to exactly one `TaskDocumentMutationClass`:
`STRUCTURAL_TOPOLOGY` to `topology`, `NORMATIVE_INTENT` to `intent`,
`COMPLETION_READINESS`/`PROGRESS` to `completion-readiness`, `EVIDENCE` to `acceptance-evidence`, and
`LIFECYCLE`/`PROSE_AUDIT` to `operational-audit`
(`FIELD_EFFECT_MUTATION_CLASSES`). `classify_task_document_mutation` validates both sides of the
exact before/candidate pair, walks every changed leaf value through recursive
`_changed_*_effects` helpers (nested models, mappings, lists, present-vs-None), and returns a frozen
`TaskDocumentMutationClassification` set. `invalidates_projection` is true exactly when the union
touches topology, intent, or completion-readiness, so evidence/audit-only edits publish task truth
without task-driven queue refresh. `validate_task_document_mutation_classes` refuses an effect
vocabulary change without a corresponding mutation class, and unclassified schema models refuse
before write.

The new root memberships are exact: `completedAt` is `AUDIT`, `waitsFor` is `STRUCTURAL`, and `nonGoals`/`acceptance` are `NORMATIVE`. Consequently a time-only change is operational-audit, a dependency change topology, and fixed-prose changes intent. Classification still follows the complete recursive delta, not an operation name. Major-only display counting does not remove nested step/substep progress/readiness field memberships or change all-unit completion checks.

The taxonomy declares `SubTaskRef.retirement`, the fields of `MasterRetirementProof` (including `postLandingDebt`), all twelve fields of `PostLandingDebt`, and the endpoints
of `RetirementEdgeSelection` as `AUDIT`. Exact mutation classification also includes nested model effects:
`TaskDocumentRef.repository` and `.path` are normative and structural. Adding or changing a proof can
therefore contribute those effects; an identical retry contributes no delta. Projection invalidation
follows the complete classified delta, not the retirement operation's name.

### Conventions

- Effect wire values use stable kebab-case names.
- Taxonomy keys are Pydantic model classes and canonical field names, never aliases.
- Mutation classes are derived only from schema-owned effect planes; no operation-name
  special-casing (for example `record_route_review`) exists.

### Invariants And Boundaries

- The live persisted schema and taxonomy must match exactly; future nested schema changes fail closed.
  The L33 `Step.note` addition is the worked example: it was classified `AUDIT` in the same change that
  declared the field, because leaving it unclassified refuses the write.
- One field may belong to multiple effects, but no persisted field may have an empty classification.
- Projection selects schema-owned semantic fields; it does not decide queue policy or delivery state.
- `TaskDocument.id` and `TaskDocument.kind` are each explicitly classified as both normative and
  structural; there is no second leaf-identity table beside the shared taxonomy.
- Every persisted field must resolve to a mutation class through `FIELD_EFFECT_MUTATION_CLASSES`;
  missing or stale mappings refuse classification before write.
- `invalidates_projection` is a derived fact of the classified delta: topology/intent/completion
  changes invalidate, acceptance-evidence and operational-audit changes alone never do.
- **`knowledgeMaintenanceScope` is `LIFECYCLE` (MIK-R08, architect ruling 4).** Like `lifecycleId`, it
  records how the leaf is run, not what it intends: classifying it `NORMATIVE` would require a
  `task-intent/v1` schema change, because `_validate_allowlisted_classifications` refuses a normative slot
  outside the intent. As a `LIFECYCLE` field, a change to it is an `operational-audit` mutation and never
  invalidates a closeout projection.
- **`expectedKnowledgeEffects` and `proofRequiredTargets` are `NORMATIVE` (`NORMATIVE_INTENT`).** Unlike
  `knowledgeMaintenanceScope`, a leaf's declared knowledge effects and required formal proof targets are part of what it intends, so `expectedKnowledgeEffects`, the three fields of `ExpectedKnowledgeEffect` (`subject`, `effect`, `requirementRef`), and `proofRequiredTargets` are classified
  `NORMATIVE` in `TASK_DOCUMENT_FIELD_EFFECTS` and carry matching optional slots in `task-intent/v1` (`task_intent.py`), keeping
  `_validate_allowlisted_classifications` symmetric. A change to either is an `intent` mutation.

### Todos

None.

## Current Contract

The review evidence plane includes `memoryReviewState`, `workerAssumptions`, `ReviewState.recordedRounds`, `RepairDirective` (`action`, `target`, `refNumbers`, `reason`), `ReviewFinding` (`findingId`, `description`, `directives`), `AddedFindingRef` (`findingId`, `route`), `AddedFindingRound`, every `ReviewRound` field (`round`, `kind`, `findingsRemain`, `verdictRef`, `memoryTree`, `recordedBy`, `handedOverBy`, `verdict`, `producerChecksConfirmed`, `assumptions`, and `formalReplay`), the assumption handoff models (`ProducerAssumptionAccount`, `ProducerAssumptionEntry`, and `DurableRef`), and the formal replay models (`FormalReplayAttestation` and `FormalReplayRun`). It also includes `ReviewState.addedFindings`, `ReviewState.addedFindingRounds`, and `RouteReviewRecord.addedFindingIds`. Submitted `AddedFinding` values are converted into persisted `ReviewFinding` records in `worktrees/review_history.py::_record_added_findings` and are not a separate persisted taxonomy key. Recursive classification treats these deltas as acceptance evidence and requires complete coverage of persisted fields. The caller authenticates verdicts and owns launch escalation.

## Review-base evidence classification

RouteReviewRecord.baseCommit is classified EVIDENCE beside candidateTree. The field changes review evidence, not task intent or structural topology. The exhaustive schema check remains fail-closed: registration is necessary for the new field, not evidence of a new lifecycle or projection-invalidation grant.


### Directives and Producer-Check Field Classification

The exhaustive task-document field-effect taxonomy classifies `RepairDirective` members (`action`, `target`, `refNumbers`, `reason`), `ReviewFinding.directives`, `AddedFindingRef` (`findingId`, `route`), `ReviewRound.producerChecksConfirmed`, `TaskDocument.workerAssumptions`, `ReviewRound.assumptions`, `ReviewRound.formalReplay`, `ProducerAssumptionAccount`, `ProducerAssumptionEntry`, `FormalReplayAttestation`, `FormalReplayRun`, and `DurableRef` as `EVIDENCE` (submitted `AddedFinding` converts to `ReviewFinding` in `worktrees/review_history.py`).

## Evidence

- The evidence classifier marks every recorded review round field, including the exact tree and attributed review facts, as EVIDENCE. [19]


- The new review-base stamp belongs to the existing evidence plane. [16]

- Reason admission, threshold and differing-harness/model inheritance boundary. [13]

- Record-only memory identity comes from memory authority, never the sibling code root. [14]

### Docs References

No external Domain Documentation source is configured; the schema taxonomy and mutation
classification are repository-owned. The governing CCR-R04@v1 packet is the task authority for
the classification and invalidation semantics this file implements:
`ar-coordination/tasks/agents-remember/260831_closeout-certification-reform/requirements/CCR-R04-v1-mutation-classified-projection-invalidation.md`.
It is an authority link, not a resolved dependency-version source; current behavior is
evidenced by the repository-owned references below.

### Repo-Internal References

- MIK-R08's task-document field is classified with the lifecycle plane. [2]
- MIK-R11's declaration and its nested fields are classified normative. [3]
- The closed effect vocabulary and projector are declared together. [4]

- The effect-to-mutation-class map and the exact before/candidate classifier drive projection invalidation decisions. [6]
- Missing or stale mutation mappings and unclassified models refuse before write. [7]
- Runtime schema discovery refuses missing, stale, or empty classifications. 
- Effect projection retains only fields classified for the requested plane. [9]

### Cross-Repo References

None; this is the task-schema authority inside agents-remember.

- The retirement proof, its edge selection, and `SubTaskRef.retirement` (`:398`) are classified as `AUDIT`. [10]
- Exact mutation effects recurse through nested models via `_changed_value_effects` (`:507-570`); identical inputs have no delta. [11]
- Runtime schema discovery refuses missing, stale, or empty classifications. [8]

- Completed typed rounds supply the worker and curator counts. Incomplete history is reported, and a record-only correction revises its existing round. [12]

- R04 taxonomy and task-first projection scope remain separate owners; the root map classifies completedAt as audit, waitsFor as topology, and nonGoals/acceptance as intent. Invalidation follows recursive classified deltas, never operation-name inference. [1]




- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [15]



- intentReview and its state/decisionRef/agreedRevision, plus revisionId/sha256/packetVersions, are NORMATIVE fields. [17]


- The exhaustive map covers root and nested persisted models, including the four new root fields; display-only major counting does not weaken nested readiness memberships. [5]



- `RepairDirective`, `ReviewFinding.directives`, `AddedFindingRef`, `ReviewRound.producerChecksConfirmed`, `TaskDocument.workerAssumptions`, `ReviewRound.assumptions`, `ReviewRound.formalReplay`, `ProducerAssumptionAccount`, `ProducerAssumptionEntry`, `FormalReplayAttestation`, `FormalReplayRun`, and `DurableRef` are classified as `EVIDENCE`, and `TaskDocument.proofRequiredTargets` is classified as `NORMATIVE` in `TASK_DOCUMENT_FIELD_EFFECTS`. [20]
