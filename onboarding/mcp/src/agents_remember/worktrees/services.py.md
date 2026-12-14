# mcp/src/agents_remember/worktrees/services.py

## Governing Overview

[Governing route overview](overview.md)

## Purpose

Defines the service protocols and process-local binding consumed by worktree lifecycle code. It preserves package layering while application composition supplies memory and citation services, canonical task observation and certification-memory rail declarations. Since MIK-R22 it also declares the port through which a memory commit route reaches the mandatory knowledge validator, and since MIK-R24 the port through which the managed sync plans a crossing sync's structural merge. Since MIK-R09 (leaf 260928-MIK-L09) it declares `KnowledgeGatePort`, through which every route that commits or lands memory reaches the mandatory invariant gate.

## Code Commentary

The services facade directly re-exports the same light process binding functions and exception, preserving object identity while startup names a supplier without importing service composition.

Optional explainer_root scopes task-owned environment retirement. None means leaf finalize/abandon/cleanup touches no explainer file.

### Logic

`WorktreeServices` carries memory-quality and citation services plus optional `certification_memory_rails`, `knowledge_validation`, `knowledge_crossing`, `knowledge_worklist`, `review_artifact_cleanup`, `knowledge_gate`, `leaf_agent_archive` and `file_briefs`. The prepared-memory producer and continuation fields are removed. `CertificationMemoryRailsPort` returns rail definitions rather than executing a gate.

`MemoryQualityPort.observe_contract_task` returns the shared `CanonicalTaskObservation`; the port also declares checker groups, drift context and running the selected check population. Worktree consumers reach these owners through the bound bundle, not imports from the higher memory layer. No continuation protocol remains to observe/reuse/finalize Gate-5 memory certification.

`KnowledgeValidationPort.refusal` (MIK-R22 rule 8) takes the memory repository, the exact candidate tree a route is about to commit, its comparison bases (K_B or every merge parent), and the paired code repository and commit, and returns the refusal text naming every violation, or `None`. The worktree layer calls it only through `worktrees/knowledge_validation.memory_commit_refusal`, which first probes the layout marker and refuses a converted commit when the port is unbound.

Since MIK-R09, `KnowledgeValidationPort.leaf_refusal(...)` judges a commit that publishes a leaf (closeout, direct landing, a leaf's recorded landing): the leaf's own history file is re-anchor-checked whatever its `closed` flag (review R1 F1), unless it is closed in a base or in a frozen commit; `memory_commit_refusal` chooses it when `leaf_publication` is set. Since L37 it takes a `LeafPublication(candidate_tree, bases, frozen=())` in place of the tree and the bases. `frozen` are the commits the candidate sits on when they are not bases: a history file closed there was closed by an earlier closeout of the same leaf that was not integrated, and stays frozen (decision record DEC-0AEQ28). `LandingGateRequest.frozen` carries the same commits for a recorded landing; the caller names them only for the memory commit the leaf's contract records as its completed closeout.

**`KnowledgeGatePort`.** Composition binds the exact-tree gate. `leaf_refusal` takes `persist_worklist=True`; landing refusal callers set it false. `direct_verdict` and `direct_source` take optional `leaf_id`, so named ownership survives the port rather than being inferred independently. `landing_verdict(request)` returns a typed `LandingGateVerdict` (`findings: tuple[LandingGateFinding, ...]`, `stale_entries: tuple[StaleEntryDebt, ...]`, `stale_documents: StaleDocumentsDebt | None`, `inherited_open_history: tuple[str, ...]`) whose `has_non_debt_findings` and `is_debt_only` properties classify findings strictly against `POST_LANDING_DEBT_CODES = frozenset({STALE_AT_LANDING_CODE, DEPENDENTS_STALE_CODE})` (with `UNVERIFIABLE_AT_LANDING_CODE` and every other code kept outside debt). `sync_stale_entries(request: SyncStaleEntryRequest) -> SyncStaleEntriesResult` evaluates sync-time `RLZ-*`/`PRF-*` currentness across finalized sync code/memory pairs (`SyncStaleEntryItem`, distinguishing `evaluated=False` errors from zero debt). `LandingGateRequest` carries memory bases, paired code and code base, optional leaf owner, frozen commits and optional `series_contract`. Since MIK-R124 it also carries `master_end` — true only for the landing that finishes a master, so pre-merge final landing refuses the documents its own tasks made stale and post-merge final `worktree_record_landing` stages verifiable stale documents as debt while still refusing uncomputable/unverifiable reads, whereas a checkpoint reports and refuses nothing — and `document_base`, the contract's standing code/memory pair, kept apart from the validator's comparison bases so cumulative document debt is measured from the standing base. The series contract identifies the owner population for every newly closed history file. Recorded leaf landing requires the named memory base; recorded master landing uses its series code base for net staleness. A recorded closeout's parent-frozen files remain frozen when the judged commit descends from that closeout; a hand-closed unrelated commit freezes nothing.

The worktree layer reaches it through `worktrees/knowledge_gate.py`. `CandidateTrees` holds the exact code and memory trees and the optional judged memory commit. The marker probe and recorded-base checks decide the applicability and ancestry inputs.

`KnowledgeCrossingPort.plan(request)` (MIK-R24 rule 8) runs steps 1-4 of a crossing sync over three memory commits. The `CrossingRequest` names the memory repository, the (merge base, own, incoming) commits, the paired code repository and commit, and who performs the sync (`owner_kind` `leaf` or `master`, with `owner_id`). It returns a `CrossingPlanView`: `files` maps modeled `knowledge/` and `onboarding/` paths to bytes, with `None` requesting deletion. Git owns omitted paths. The `conflicts` are `(path, item, reason)` triples for the curator, `conflict_versions` holds the converted base, own and incoming bytes of each conflicted path, and `report` is the crossing report. A failing planning step raises `CrossingStepFailed` before the managed worktree is touched. The adapter (`memory/conversion/crossing_port.GitKnowledgeCrossing`) lives above this layer, and the worktree layer calls the port only through `worktrees/knowledge_crossing.crossing_plan`.

`KnowledgeWorklistPort.recompute(contract)` (MIK-R08 rule 8) recomputes and persists a leaf's change-to-knowledge worklist and returns its compact summary, or `None` where no worklist applies (both memory sides unconverted, or not a leaf). It never raises: an unanticipated failure is persisted as the `incomplete` worklist naming the run. The adapter (`application/knowledge_worklist/leaf.LeafWorklistRecompute`) lives above this layer; the worktree layer calls the port only from `sync_transaction_recovery.recompute_knowledge_worklist`, after a managed sync completed.

`ReviewArtifactCleanupPort.cleanup(request)` (MIK-R25 rule 5, D17) deletes an archived task's review artifacts and returns the cleanup report the finalizer carries as `taskArchive.reviewArtifacts`. The `ReviewArtifactCleanupRequest` names the task root as it is now (the archive location once archived), `task_name` (the task directory name, which alone names the review-ref namespace, ruling 2026-09-30T02:32:42 (a)), the code and memory repositories the series contract names (`None` for one the task does not have), and `dry_run`. It never raises for one artifact it could not delete; that artifact is listed under `failures`. The adapter (`application/review_artifact_cleanup.ReviewArtifactCleanup`) lives above this layer; the worktree layer calls the port only from `modules/finalize._with_review_artifact_cleanup`.

The facade re-exports the one process holder in kernel.worktree_service_binding. bind_worktree_services assigns the composed bundle; an explicitly supplied builder is resolved once at the first worktree_services lookup, then that same instance is kept. reset_worktree_services clears both the current bundle and pending supplier. With neither, lookup refuses rather than constructing an ambient default. Optional capability fields permit an incomplete bundle to be represented, while consumers refuse when the selected operation requires an absent capability. The default application bundle binds rail definitions, validator/base converter, crossing, worklist, gate, review cleanup and optional archive alongside memory and citation services. It binds no prepared-memory producer or continuation.

`refresh_written_memory_briefs` passes the written memory root, exact code pair and coordination root through the bound `file_briefs` callback. When the slot is unset, it returns no advisory. The callback does not admit the surrounding Git action.

### Conventions

Protocols are the downward dependency boundary. Adapter implementations live above worktrees; module-level binding is explicit process composition.

### Invariants And Boundaries

- Worktrees must not import `memory_quality` to satisfy a missing service. The knowledge validator lives in `memory_quality`, so it is reached only through `KnowledgeValidationPort`.
- An unbound `knowledge_validation` is never a reason to skip validation: the route helper refuses a converted memory commit instead.
- An unbound `knowledge_crossing` is never a reason to merge a crossing sync as plain Git: `crossing_plan` refuses with the `convert` step named.
- An unbound `knowledge_gate` is never a reason to commit or land converted memory ungated: the route helpers in `worktrees/knowledge_gate.py` refuse (`GATE_UNBOUND`, MIK-R09 rule 5); unconverted memory never asks it.
- An unbound `knowledge_worklist` only means no worklist is recomputed: the completed sync's result is exactly what it was, and the recompute can never fail a completed sync.
- An unbound service bundle is an error, not a signal to invent a default.
- Rail population is data authority; `CertificationMemoryRailsPort` does not run Gate 5.
- The citation terminal guard retains its publication/rollback callback boundary, and that boundary has a third
member: an optional native `TerminalCommit` whose `publish()` closes the publication and whose `committed` flag
forbids rollback.

### Todos

Keep the required rail/gate/validator capabilities visible at their actual consumers. No prepared-memory continuation or producer is part of this bundle.

## Leaf agent archive port (MIK-R76)

`WorktreeServices` gains the optional `leaf_agent_archive: LeafAgentArchivePort` field, and the
protocol declares `archive(contract) -> dict`. The port is the worktree layer's boundary to the
archive service; an unbound port is reported, not replaced by an ambient owner.

## Evidence

### Docs References

No external Domain Documentation source is configured for this repository. This card records repository-owned behavior from the source references below; no external documentation claim is made.

External domain documentation is not configured.

### Repo-Internal References

The protocols establish the downward dependency boundary and the application supplies the concrete bundle. Protocol definitions do not themselves execute a gate or provide an absent capability; no selected prepared executor remains as a continuation consumer.

- Citation lifecycle protocols remain explicit. [1]

- The knowledge validator's commit-route port: candidate tree, bases and paired code commit in, refusal text or `None` out; since MIK-R09 a `leaf_refusal` twin that takes a `LeafPublication`. [2]


- The mandatory gate's port (`KnowledgeGatePort`, including `sync_stale_entries`), its landing request, and the direct-landing verdict (MIK-R09). [3]



- The mandatory gate's port (`KnowledgeGatePort`, including `sync_stale_entries`), its landing request, and the direct-landing verdict (MIK-R09). [23]


- The crossing sync's port, its request and plan view, and the step failure it raises. [4]
- The worklist recompute port and the bundle field that carries it. [5]
- The archive hook's request and port (MIK-R25 rule 5): one archived task, its directory name and its two repositories in; the cleanup report out, never raising. [6]
- Registry population and task/memory observations have distinct service ports. [7]
The removed certification continuation is not a current service capability; surviving gate and validation ports retain their own owners and refusal boundaries.

- WorktreeServices carries optional validation, crossing, worklist, review cleanup, gate, archival and file-brief capabilities beside its required memory-quality and citation ports. [9]

- Bind the composition-provided services for this process. [10]

- Clear the bound services (tests and process teardown). [11]

- The bound service lookup returns the current bundle or builds and retains it from the supplied callback. Without either, it raises the unbound-services error. [12]

- The default bundle binds memory and citation services, rail definitions, validator and base converter, crossing, worklist, gate, review cleanup, optional archive and file briefs. [13]

- The route helper refuses a converted commit when the port is unbound. [14]

- The memory trees of a commit that publishes a leaf, with the commits whose closed files stay frozen. [22]

### Cross-Repo References

No separate cross-repository protocol is established by this file. The configured cross-repository allowance is empty; no external source is relied upon here.

No cross-repository evidence is required for these file-local claims.

## L34 Current Implementation

The prepared-memory certification service and continuation were removed. Retained private preparation models are not bundle capabilities or proof of a current producer; exact-tree converted memory publication remains with its own gate and transaction owners.

- TerminalGuard exposes citation-cache fence preview and completion, including publication and rollback callbacks and an optional native commit. [16]

- `CitationGuardPort` owns the corresponding behavior described above. [17]

- `WorktreeServicesUnboundError` owns the corresponding behavior described above. [18]

- Bind the composition-provided services for this process. [19]

- `reset_worktree_services` owns the corresponding behavior described above. [20]
- `worktree_services` owns the corresponding behavior described above. [21]

The default application composition installs no `PreparedCloseoutContinuation` or `PreparedMemoryCertificationAdapter`. Its remaining mandatory gate/validation ports keep their own missing-port refusals; binding is not execution or certification evidence.

- The worktree refresh port supplies the selected memory root and exact code pair to the composed brief service. [27]

- The services facade re-exports the shared binding functions and exception unchanged. Server startup registers a supplier. The first worktree operation imports service composition and builds the bundle. Cleanup uses the optional explainer root for task-owned retirement. An absent root leaves explainer files untouched. [24]
