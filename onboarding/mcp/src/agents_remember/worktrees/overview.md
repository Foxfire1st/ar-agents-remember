# Worktree Coordination, Exact Pair Publication, And Recovery

## Governing Overview
[mcp overview](../../../overview.md)

## Purpose

This route supplies the worktree-enclosure, contract, source-lineage and protected-source coordination primitives beneath the public lifecycle commands. It keeps four authorities distinct: canonical task documents describe work, intent and authored stage; per-contract activation selects implementation exposure; disposable queue projections describe scheduling; durable lifecycle journals and exact Git identities authorize transaction progress, publication and recovery.

An atomic master has its own activation record even when another master shares its protected code/memory source pair. Activation does not exclude sibling masters. The documented graph-less sprint atomic-sequential default describes independent atomic-master planning without invented dependencies or serialization; this projection intent does not by itself establish graph-less task-authoring admission. Actual sprint dependencies belong to the task execution graph; protected-source synchronization and integration retain their own repository authority.

Pause is the developer's stop operation: it releases the addressed master's selection and returns control without proposing another call. Checkpoint landing is the separate, explicitly approved publication of an unfinished master's committed line. Neither operation stands in for the other. A checkpointed master remains working and resumable; its own landing is not a child-admission seal.

## Hot Path Summary

Native worktree start mirrors admitted task stage and any matching master row through shared task-fact publication; attach binds while preserving stage. Abandon publishes abandoned task stage with contract/cache terminal facts, retaining task/contract restoration on publication failure but not recreating already reclaimed worktrees. Canonical stages feed TaskEntry; per-contract activation, implementation exposure and durable landing-operation journals remain distinct. Start/attach adopt no process-owned ambient lifecycle.

Task recovery guidance never invokes removed get: an established safe leaf can offer task_doc.replace with the exact slug, contract and fields, while an unknown leaf or parent path offers file repair without a guessed mutation. Launch copies contain the own leaf plus declared local requirements, name missing sources without failing launch solely for absence, and refresh/reclaim on canonical publication under the existing rollback and copy budgets. Status copy drift is informational; missing notice is not universal byte equality. Packet-owned refusal presentation preserves the central conversion sentence and single probe-made case, with exact sync args or quoted separate first-conversion argv and no step for unknown. These accounts change neither canonical-file authority, checkpoint/pause distinction, cleanup/reclamation eligibility, paired source lineage nor sync behavior.

A selecting start, attach, dispatch or sync identifies the canonical series contract. Source refresh supplies remote-tracking evidence without authorizing local source movement. The earlier IAS account placed fetch before protected-source serialization; current sync_contract_under_authority states that no lock is held across its call, so this overview does not claim the historical whole-transaction lock guarantee. Before a fresh sync publishes selection, its exact memory-side preflight, judging the memory branch the sync will read (the repository's default branch on a `sync_source="repository-default"` sync), refuses a certain all-unconverted input without writing the selector. Other or uncertain sides proceed to the transaction's exact judgment; existing continue/cancel recovery is unchanged. Admitted selection publishes this contract as `reconciling`, delegates exact source synchronization and exposes `active` only after the admitted source bases are current. Continue and cancel address the exact existing selection rather than selecting some other master. A stuck reconciliation must identify its contract, observed state and supported exits rather than juxtaposing a successful subordinate sync result with an unfinished selection.

Managed sync pins base, pre-sync and source commits for code and external memory, journals progress below the enclosure root and advances the participating sides. A dirty, non-temporary side that will actually move parks its candidate, including untracked files, and records the identity of the stash entry its own push created, proven by the park's message, head and index tree rather than read from the stack's top, which every worktree of the repository shares; it also records a bounded path sample and the total path count. Dry run performs preflight and returns a preview without parking. Unmerged indexes and unprovable checkouts remain refusals. Restore is part of completion, resumption and cancellation; finalization refuses while a candidate remains parked. An unprovable restore retains recovery material and reports the proof failure. Restoration proves the complete stash-derived reapply, not whole-file equality or the bounded journal sample: an edit the carried line already holds is restored even beside unrelated landed changes. A failed proof keeps the stash, names failed paths and cancellation recovery, and prohibits editing until the transaction is closed. With `sync_source="repository-default"` the sync pulls each repository's default branch instead of the contract's own source line: it pins each default tip under a default-source ref whose name carries the branch, keeps the contract's base pair, and appends one sync-log entry naming the source branches, incoming tips and produced heads; resume and cancel read the journal and its pins only, and a continue refuses with `sync-source-moved` when a recorded default is no longer the repository's default. A continue of a resolved parked reapply measures the parked authoring against the resolved tree: while authored lines or files are missing it answers `sync-resolution-incomplete` with an omission report in the enclosure's scratch, keeps the stash, and settles only when each omission is restored or reconciled with evidence the sync re-measures.

The staged check compares a retained resolution against both verified merge parents. A normal finding must match the same path, staged line and diagnosis in both comparisons. Automatic memory merges share the check. Git comparison failure returns resolution evidence, while a failed commit command may enter repository-hook diagnosis.

Cancellation proves all-side ownership before record or tree mutation. Restore and cancel both first require the recorded stash to be this sync's own park; a recorded entry another sync parked refuses with both entries named and nothing changed, and its work is then returned by hand. Exact operation-created worktree and index state may be discarded because the kept stash still holds the parked candidate; already-restored sides are returned again after rollback. Later owner work and unproved crash-window bytes are saved by the product before discard and rollback; exact patch/path/mirror files and digests are named. Unknown attribution is never blessed as transaction output. A save or discard failure retains the saved state and journal for public cancel retry. Interrupted converted-memory replay includes the same structural merge, paired code and owner before it can earn fingerprints. Stash authority survives restoration and is retired only after terminal publication.

A genuine merge conflict stays in the operation-owned worktree. The restore proof and cancellation share one native carried-first reapply expectation in the actual reapply worktree, using carried-head attributes and effective configuration, including an explicitly handed-over diff algorithm. Reproducing a different algorithm's bytes or succeeding through a plain-file fallback is not ownership. Staged binary bytes are compared without text newline conversion. Native acquisition failure retains recovery authority. Restoration inline command/exit/reason is conditional on native acquisition being needed and failing during recomputation of the first ten named failures; a later native-dependent failure need not supply that inline reason. Cancellation carries the fault actually observed by its ownership assessments; exact raw stash holders and retained fingerprints keep their separate, narrower cancellation admission. These repairs preserve complete inventory, pre-mutation ownership assessment and terminal-before-stash-retirement rather than replacing them.

Knowledge content is repaired as files, with Markdown and its sidecar resolved together; the Curator owns semantic memory resolution, while the Manager's admitted workflow owns verification, staging and transaction continuation. This overview grants no independent staging authority. Continue validates the staged resolution and completes the admitted merge; cancel restores only provably operation-owned history and returns the parked candidate. Missing or malformed authority fails closed; explicit recovery may use complete pinned refs, while incomplete authority remains available for manual repair.

Finalization proves completed branch results and settled parked work, writes the new contract base pair and sync-log entry (a repository-default sync keeps the pair) and the completed journal, then removes temporary worktrees and pinned authority. If the official source moved again, the completed generation reports that observation and a later generation may be admitted. Worklist recomputation runs after completion and on completed-generation continuation replay; absent capability, inapplicability or any recomputation failure leaves the completed sync successful without that summary.

Closeout and landing use exact code/memory Git history. The current consumer ledger derives mappings solely from committed `Code-Commit:` attribution; a cached `memory.md` table cannot contribute missing mappings or Git proof. Absent, malformed or unreadable cache bytes are a cache miss, while unreadable Git history remains a distinct refusal. Invalid code attributions are reported. Current publication uses code plus at most one substantive memory output rather than the historical third ledger-commit leg. Memory content/status/index comparisons exclude root `memory.md`; ordinary code-file semantics, substantive conflicts, ancestry and compare-and-swap checks remain.

A managed memory merge with any converted side obtains its structural knowledge/onboarding plan before Git starts. All-converted inputs merge structurally as they stand; crossing inputs convert legacy sides first. The plan overlays only modeled knowledge and onboarding paths. Git retains the mode, object and stage entries for unmodeled paths. A durable report is selected for conflicts, conversion, renumbered references, kept evidence lines or skipped cards; an otherwise clean plan does not gain a report merely because cards aligned. Before a memory merge commit, the route closes applicable crossing history, validates the exact staged tree against both parents and its settled code partner, and proves the resulting commit has the pinned parents. A master that pauses on a structural content conflict opens history for crossing writes. A validation refusal retains the merge for repair and reopens only checkpoint-owned closing history. Fast-forward plans do not enter the staged-merge validator, but incoming converted-memory trees now validate separately before refs move; their refusal names source repair and a fresh sync. Skip and already-current plans do not invent a memory movement.

A continued code-side sync commit runs the repository's commit check under the shared bound and session ownership. A timeout, an escaped output holder or a hook that changes a tracked file is a typed stop: the pinned `HEAD`, `MERGE_HEAD` and staged index remain, and `sync-commit-check-failed` names the limit, log, judged paths and recovery calls.

After persistent sync durably settles a changed converted memory side, it refreshes briefs for the exact settled code/memory pair. A preview, skipped memory, temporary side, equal heads or a ledger-only delta leaves briefs alone. A staged persistent converted merge with content changes prepares the tracked briefs ignore line before validating the tree and restores its preparation on refusal. The completed answer carries a refresh advisory when present.

Live converted-memory sync and its scratch proof share the generated ignore-rule settlement. They remove the canonical briefs stanza, terminate nonempty authored stages with a newline if needed, and restore the stanza after a clean three-way merge. Authored conflicts and owner edits to the conflict file remain for resolution.

## Construction And Ownership

`start_task_publication.py` prepares current leaf-enclosure binding and stage together: start promotes planning or an admitted abandoned successor to inProgress, whereas explicit attach does not promote stage. An already-exact binding does not skip needed promotion. Completed documents keep reopen/finalize gates; absent documents are not invented and dry runs publish nothing. `task_stage.py` captures exact sources, prepares matching master-row synchronization, revalidates before writing and uses the rollback-safe JSON/Markdown batch writer. Shared task-fact publication derives affected sprint scopes from explicit (path, document) candidates, publishes truth, then records invalidation/rebuild effects; these derived effects grant neither truth nor publication permission.

`abandon_task_publication.py` uses the terminal guard to publish task stage/master row with the updated contract; its restoration writes back the prior contract and captured task sources. This is publication restoration, not rollback of prior resource reclamation. Leaf/series reopen likewise pass exact JSON path/document pairs for scope planning, preserving their generation/ref/review-reset authorities. Stage changes do not replace the durable lifecycle-operation journal or derive acceptance from host activity.

Transient pre-contract start progress is admitted observability, not a record of every refusal. `start_progress.write_start_progress` returns before constructing or writing an artifact for `source-lineage-blocked`; other admitted beats keep the existing best-effort behavior. This adds no start, exposure or transaction authority.

Granted direct leaves reuse admitted master series checkouts without their own enclosure. Direct create judges the exact pair before one code publication and completes memory under the same generation; verify-existing remains separate. Shared-checkout guards name a competing active direct leaf, with no OS/shell confinement claim.

Route reviews and closeout doors bind current canonical task intent and the content-digested evidence required by their owners. Ordinary closeout executes through the synchronous worktree route. Direct landing instead binds the granted canonical leaf on its admitted request, not a claimed closeout door or canonical task-intent identity. The direct control handler accepts a bound leaf as its reuse authority. Public status advertises exact legal controls only when the task-intent identity is available. Completed doorless ownership is derived from the stored kind, fingerprint-derived key, generation, status and disposition. The caller can retire an exact unintegrated owner with an idle integration claim. Supersede has no direct-landing control. Earlier door-bearing direct records remain readable but offer no controls. Exact request replay normally retains its generation. An unpublished self-cancelled refusal permits the same request to start a fresh generation. Only a changed request may replace retired terminal evidence, and a converted successor needs its own open leaf history. Public recover continues the accepted interrupted generation and settles the retained closing on completion. Omitted stored generation uses model default 1. Ordinary closeout rules remain separate. Task publication classifies semantic versus observational edits before deriving affected queue scopes.

`worktree_contract.py` is the contract read/write owner. Its read is walk-free and uses `observed_exists` and `observed_text`, allowing recording consumers to retain the exact bytes consumed, absence or unreadability. Missing documents and invalid structural contract identity refuse with the actual read path. Vocabulary tolerance is deliberately narrower than a claim that every damaged contract refuses: unknown vocabulary cells can degrade to declared defaults with quarantine observations; writers enforce persisted vocabulary. Unsupported schema majors refuse, absent versions retain the documented original-schema meaning, and additive minors remain readable. Legacy leaf-id normalization belongs to writes and explicit migration rather than task-tree traversal during reads.

`activation/atomic_series_activation.py` owns the replace-in-place, fingerprint-addressed selection snapshot. Release and terminal bridges prove exact ownership before vacancy. Selection states are `vacant`, `reconciling` and `active`; unreadability is an observation. Ordinary readers do not infer activation from task text, queue rows or ambient Git. Explicit selection repair is distinct from ordinary observation. Cleanup must release the matching selection before deleting the canonical pointer needed to prove it.

Master bootstrap lives in `modules/startup/start_contract.py`. Applying preflight observes the transient journal-to-contract handoff under the existing per-master mutex. A later locked recovery/publication phase adopts the completed edge or finishes its own journal. This prevents a concurrent starter from treating the winner's protected branches as orphaned after journal retirement. Dry run remains outside this apply lock and performs no publication. Bootstrap store authority finishes before activation-store access; the design does not require a second lock namespace or an alternative reader.

`sync_transaction.py` composes admission and the state machine. `sync_transaction_state.py` owns the durable enclosure journal and bounded identity model; `sync_transaction_authority.py` owns source/contract admission and pinned refs; the `sync_transaction_git` facade preserves imports while its `_read`, `_proof`, `_stash`, `_cancel`, `_merge` and `_base` modules own qualified Git implementation; recovery owns terminal publication and cancellation; results own previews, conflict guidance and replay. `sync_source_strategy.py` answers every question the source choice raises (the branch per side, the bases a finalized sync records, its sync-log keys, pins and undo); `sync_transaction_sources.py` resolves the chosen branches to tips and reads and removes the default-source pins; `sync_transaction_cutover.py` holds the memory cutover preflight; `sync_transaction_completion.py` builds the completed-sync answer, live or replayed; `sync_parked_omissions.py` measures parked authoring a resolution dropped, and `sync_omission_report.py` owns its report file. The canonical journal is `reports/sync-operation.json` below the enclosure root, independent of readable task prose. The reader tries that file first and tolerates `.lifecycle/sync-operation.json` only when the canonical record is absent; this describes actual code without endorsing legacy tolerance as doctrine. Its old-journal adapter drops only empty retired `knowledgeConflict` and `knowledgeReconciliations` values. Nonempty opaque values remain serialized, block unsupported continuation and retain public cancel; transaction phase, refs, conflicts and parked work remain. `retainedTreeDigests` is serialized with an empty default for old-journal reads, without an executed old-runtime compatibility claim. Database-row reconcile decisions and `knowledge_resolution` are not current operations. Resolution inputs are only continue/cancel; memory choice is only merge-memory/skip-memory; the sync source is omitted or `repository-default`. The facade and the transaction driver announce the concrete sync phases (`sync-validate`, `sync-fetch-source`, `sync-transaction`, `sync-code`, `sync-memory`, `sync-knowledge-validation`, `sync-finalize`), and the daily tool log records their durations beside the call.

`modules/closeout_lineage.py` carries settleable stale source edges through the same owning contract's managed sync, then rereads lineage. A work branch's own ahead commits are normal; stale behind history is the carry trigger. Preview observes and refuses without performing that carry. Unavailable proof escalates to the human developer; retained conflicts identify both worktrees and their duties; refused admission directs recovery through the named sync state. Replay remains a distinct memory-carryover route.

`series_leaf_contracts.py` defines the canonical census used by `series_closeout.py`. Non-abandoned master rows require unique, exact leaf identities and enclosures. Abandoned rows require no enclosure or landing, but existing enclosure files are still parsed and checked: unreadable, foreign or duplicate contracts do not become harmless because their row is abandoned. A completed integration on an abandoned row refuses explicitly. Only the non-abandoned contracts enter the landing chain. A master with rows all abandoned can produce an empty chain, but the chain's origin/spine rules still constrain the master's history; a master with no rows is refused.

Series closeout proves an atomic master's exact `Completed` state, completion blockers and leaf landing chain through a shared preview/apply authority. An abandoned master is terminal without being completed and is reclaimed through abandon. Every leaf is proved landed; pair-ancestry ordering requires exactly one next minimum among nonempty pairs. Empty pairs must lie on the origin, recorded sync positions or ordered landing pairs and do not create an ordering step. Duplicate pairs refuse only when both landings are nonempty. Origin and both pair spines then constrain the series ref. Step proof (in `series_merge_admission.py`) enumerates non-merge additions rather than subtracting a recorded position's entire ancestry. Recorded official positions may be admitted directly; their ancestry is admitted only when the position lies inside the step, reachable from its end and not from its start, which includes the default line's tip a repository-default sync recorded. A position beyond the endpoint cannot erase foreign history. Memory enumeration excludes `memory.md`. Dirty integration checkouts cannot be used to create series workbench commits.

Checkpoint eligibility captures live code and memory work-branch tips independently of closeout cells. It refuses an already Completed master, retains contract binding, landing/source-lineage, source-state, handover, explicit approval and compare-and-swap authorities, and rechecks the captured pair at publication. It does not require the final route's master completion and completed-leaf census. `modules/landing_record.py` is the shared integration-cell writer: checkpoint records `checkpointed` without changing cleanup; final landing records `completed` with cleanup pending. Implementation/landing guidance describes a checkpointed master as `worktree-started` with continue-work guidance, retaining checkpoint truth in its worktree summary. This operational label is not dashboard TaskEntry stage/activity, which comes from authored task status and bound host observation. Record-landing's already-recorded behavior must not turn a checkpoint into completed cleanup authority, and `record_landing_result` refuses abandoned contracts or task documents with `contract-abandoned` before that short-circuit without overwriting `cleanup: abandoned`. Abandon refuses a master that records either kind of landed line. Branch retirement distinguishes cleanup's `Completed` requirement (with its narrow PR-landed standalone-master admission via `standalone_pr_landing.py` when `sprint_ref is None` and `pr_landed_standalone_blockers` is empty) from abandon's `Completed`-or-`abandoned` terminal permission.

> **Retained historical source account — superseded by the current route account:**
> `task_leaf_binding.py` delegates composite master-row/child identity to `tasks/leaf_binding.py`: row number and file, canonical direct-child JSON reference, repository/directory, child id and stem must agree. Missing derived `seriesContractPath` is a named registration failure whose repair is start/attach binding publication, not a task replacement that cannot derive that field. Task-path vocabulary belongs to `tasks/task_paths.py`; `task_resolver.py` retains worktree-facing task resolution, active-series/enclosure discovery and root archival behavior.

> **Retained historical source account — superseded by the current route account:**
> `task_document_copies.py` retains the own-leaf rendered document and index outside both Git worktrees. Refresh walks only written documents' parent task folders using the task-domain enclosure iterator. Readable unrelated siblings are not fully loaded; filesystem-resolved foreign positional nonmembers are skipped and named. An indeterminate unreadable/unparsed file is tolerated only after an own contract staged refresh writes; otherwise its error reaches canonical publication rollback. A malformed candidate explicitly naming a written document raises immediately even if another own copy refreshed. A gone worktree group or loaded unrelated document stages no refresh. This bounded selection is not a roster proving the identity of every damaged own enclosure. The copy writer retains atomic rollback of prior copy bytes, and the canonical publisher owns rollback of the written sources.

`reopen.py` owns public and leaf reopening; `reopen_series.py` owns series planning and publication. Series planning distinguishes in-flight work, terminal collected address and interrupted reset. Existing refs are adopted or recognized as attributable same-line advance, never silently moved; unexplained movement refuses. Recreating retired refs preserves the recorded landing: use the source tip when it still contains that landing, otherwise reconstruct at the landing and report the need for ordinary sync. Arrival decides reset versus successor publication. Reopening clears prior completion review history, including spent counters and approval history, while absent/all-zero state stays unchanged. A task already carrying the reopen tombstone answers `reopened` again and writes nothing, so the reset is the first reopen's act and not a repeated one. A completed master whose cleanup never ran is collected before planning, through the product's own cleanup transaction rather than a manual `worktree_cleanup` first, because `cleanup: pending` on a finished closeout is housekeeping left undone rather than a lifecycle state; a master still in flight keeps its refusal. The series chain origin is the master's line rather than one exact commit: an oldest leaf whose base is a later position on that line is accepted in either direction, which is what a leaf that landed, was reopened and landed again presents, and a position off that line refuses naming `worktree_integrate` or `worktree_sync` rather than a contract-cell edit. A master's missing series source branch is reported with its commanding sprint's status, because a sprint that is no longer active no longer carries the integration branch its masters are restored from; the leaf preflight's parent refusal names the missing series contract file. A missing or malformed series task document is a report fact rather than an unconditional reopen blocker; an existing document of the wrong kind refuses. This permits contract/ref/generation recovery before task-document repair.

Finalize and leaf reopen use the task domain's shared folder-master rule when a leaf names no master. Finalize completes the matching parent row when one exists; without the appropriate master/row it retains standalone behavior. The rule excludes a light document that is itself the folder's task.json. Leaf/master placement guards prevent a read path from being written through another canonical target. Named masters now use the same `master_json_path_from_ref` rule in master sync, finalizer and reopen, with uniform missing/escaping/nested-target refusal. Earlier named-master differences are historical, not current behavior.

`task_resolver.py` skips archival whenever the task holds a series contract, naming the commanding sprint or explicit `task_doc.retire_master` route. Finalizing a master therefore retains its folder. `task_retirement.py` provides read-only readiness: open leaf work and unfinished/unreadable current operation authority refuse; own resources, identity discrepancies, historical report observations, commit-matched `post_landing_debt` read via `post_landing_debt_for_retirement` (appending sidecar bytes to `evidence` and refusing corrupt sidecars with `ContractError`), and cleanup pending without open work remain reported facts carried into `RetirementReadiness`. A live locator determines whether lifecycle remedies can act; otherwise guidance names a manual remedy.

`services.py` is the downward composition boundary for canonical task observation, memory quality, citations, retained certification rails, knowledge validation/crossing/worklist/gate (including `KnowledgeGatePort.landing_verdict` and typed `LandingGateFinding`, `StaleEntryDebt`, `StaleDocumentsDebt`, and `LandingGateVerdict`), review-artifact cleanup and leaf-agent archival. `knowledge_gate.py::landing_gate_verdict` returns `LandingGateOutcome(hard_refusal, verdict)` keeping cutover, probe, unbound-port, and validator refusals strictly separate from typed post-landing debt. Higher memory/application implementations bind these capabilities rather than being imported upward. The application bundle no longer installs the retired prepared-memory producer or PreparedCloseoutContinuation. Core Gate-5/finalization evidence and surviving exact-pair publication remain separate authorities; a missing or former port never supplies approval.

The child quality and integration routes retain selected immutable certificate generations, original certificate readback, journal-selected admission and suffix execution. Their host-registry versus checkout-store lock ownership, curator-coherence manifest and content-addressed generation, and certification publication boundaries remain distinct from ordinary sync authority. The inherited coherence contract binds isolated future code tree, paired memory tree, task topology and structured memory-quality attestation, with candidate judgment and selector-last publication. Candidate observation uses an invocation-private index in a caller's scratch namespace; Git tree identity, not scratch names, carries semantic identity. The current exact memory candidate resolver is `worktrees/modules/memory_candidate_pair.py`, after its historical closeout/memory-quality moves: it proves requested contract/repository, roots, repository membership, checked-out work branches, source/base equality and ancestry without queue/report fallback or branch switching. Those detailed child contracts are retained here as inherited intent, not newly exhaustive adjudications.

Generated route indexes remain mechanically produced from explicit roots, not authored evidence. Private-index staging and tree construction preserve the real index on dry run, refusal or exception; converted baseline adoption's detailed private-index guarantee remains an inherited adjacent-owner contract.

Historical code-object retention measures custody and explicitly releases earlier pins; it creates no new pin. Only caller-named durable history counts, not arbitrary disposable branches, and custody examines named tips rather than searching their deeper history. A conservative retained observation does not itself release anything. Release requires the ref still point at its recorded commit and returns a record explaining unavailable history; comparison policy and lifetime stay with the caller.

Review-artifact cleanup runs only after archived/would-archive results. Series archive skips invoke none. An absent hook reports not-bound; exceptions report failure without failing an already completed archive. The inherited application policy confines deletion to the task's review refs, exact legacy retained-code refs and content-matched legacy dataset copies, including unconverted tasks and curator scratch copies. Its accepted filesystem TOCTOU limit is retained below. Terminal seat archival likewise has an explicit port (with no fallback service): both leaf and modern series contracts inspect seats on dry run and close/archive them on apply (only legacy series skip it), and `not-bound` (when launch receipts exist), `failed`, `owed`, or `leftAlone` outcomes become terminal blockers that stop folder removal before deletion.

The landing chain includes ordinary and merge commits. Final uses every canonical non-abandoned leaf; checkpoint and recorded landing use the landed population up to their actual endpoints. For explicit `checkpoint=True` routes (`master_full_check --intent checkpoint`, `worktree_checkpoint_landing`, and `worktree_record_landing(checkpoint=True)`), `landed_chain_refusal` may apply a paired upstream-verified contract base cutoff `B = (series.code_base_commit, series.memory_base_commit)` without `git fetch` (falling back to local `source_branch` only when `branch.<source>.remote` and `.merge` are both proven absent, withholding cutoff on off-upstream `B`, `remote="."`, non-`refs/remotes/` upstreams, broken/missing tracking config, or uncertain prefix order), proving the incoming interval above `B` separately on each side (including explicit step `0` and straddling boundaries, with legacy sync entries never excusing merges above `B` and position-based merge admission scoped to official positions inside the current step); `checkpoint=False` final and recorded-final routes retain the full historical proof unchanged. A line with no landed leaf contains only recorded bases and reconciled parent positions. Sync logs record produced code/memory heads for merge admission; legacy logs retain their explicit no-head compatibility. A repository-default sync's entry also records the default tips it reconciled with (`codeSourceCommit`, `memorySourceCommit`), which count as official positions, and a pull-request merge that publishes one recorded landing (two parents, the second a landed leaf commit, the merge's tree equal to it) is admitted by that shape.

## Invariants And Boundaries

Task authoring and publication permission belong to tasks/application task-document owners, upstream of disposable scheduling and activation. Activation and queue state must not veto authoring; canonical source publication retains owner-specific source identity and rollback checks, without a claim that the deleted task-publication lock survives. Public MCP transport/schema translation belongs to registration/tools. Ordinary closeout keeps approval and paired commit evidence with its transaction owner. Ordinary integration revalidates both source branches and requires fast-forward ancestry. A source tip that changes during admission returns `source-moved-during-preflight` and asks for a fresh integration preview. An ancestry failure returns `blocked-non-ff` and directs the caller to sync, settle any conflict and close out again before retrying integration. A policy-gated direct landing serves an explicitly selected unenclosed leaf and keeps its own generation.

The mandatory invariant gate enforces exact structured knowledge-maintenance judgments; it is not report-only and does not substitute for Curator semantic judgment. Converted applicability comes from knowledge/layout.json in the relevant candidate/base/official/landed trees. The validator refuses missing paired code or missing validator capability. Landing combines exact-tree validation and the gate port's leaf-history/master-staleness judgment, including unverifiable changed-current entries. Leaf integration's local `_leaf_landing_lock` rejudges the actual closeout CODE/MEMORY commit pair when the landed memory commit or parent memory tip is converted. `_closeout_pair_refusal` uses that parent tip as base and calls `leaf_pair_refusal(..., persist_worklist=False)`; missing parent authority and unreadable sides/bases refuse by name. With no memory output there is no memory landing judgment; nonconverted sides fall through to the cutover lock. This local pair gate does not automatically run full code quality, certification, Curator semantic judgment or independent review. For master-end dependent-document staleness, `knowledge_gate.master_document_base` walks `contract.sync_log` newest to oldest for the latest synced pair whose code and memory commits are both ancestors of the judged pair (using `(codeSourceCommit, memorySourceCommit or memoryBaseTo)` on `repository-default` entries and `(codeBaseTo, memoryBaseTo)` otherwise, falling back to `original_base_pair`), and `landing_document_answer(..., master_end=True)` supplies `series_contract` and that standing `document_base` alongside the gate's own request. On managed syncs, `sync_transaction_sources.unpushed_default_source_refusal` guards fresh admission against unpushed or diverged local default branches (`sync-source-unpushed`), `services.KnowledgeGatePort.sync_stale_entries` evaluates sync-time `RLZ-*`/`PRF-*` debt persisted by `sync_transaction_recovery.finalize_sync` into `<contract_dir>/.ar-sidecars/sync-stale-entries.json` (with `os.lstat` ENOENT-only legacy fallback via `kernel/coordination_context/contract_sidecars.py`), and `sync_transaction_completion._name_memory_repair_debt` surfaces that debt in `memoryRepairDebt`.

> **Retained historical source account — superseded by the current route account:**
> When all relevant sides are unconverted, the current public routes refuse legacy operational input unconditionally, including never-converted repositories. The shared `legacy-format` detail names crossing sync with `merge-memory` from a converted source or first conversion. Converted-location probes word the recovery message rather than decide permission. A failed Git probe keeps its named error; a definite non-repository or absent repository path is a distinct local no-repository case, not permission on an actual legacy line. A converting candidate proceeds to the converted gate. Fresh managed sync performs its exact-side preflight before selecting reconciling; no memory side, skip and already-current shapes do not invent a memory movement, and existing continue/cancel recovery retains its owner. Legacy card reads remain available with no knowledge section, but card writers require converted memory; citation_migrate and memory-citations --migrate are unregistered. DEC-FCNRNT and DEC-VMMJDN retain superseded historical choices, not current permissions.

History closing changes the latest attempt-qualified owner file, or the plain file when no attempt exists. It creates a missing file closed with no rows, preserves existing judgment rows, and keeps already-closed files byte-identical. When a memory review fact qualifies, closing stores it in the same write that sets the flag. The memory review lane must have no open findings, and its last recorded round must pass, carry a usable verdict reference, and name the exact pre-write checkout tree. `worktrees/memory_verdict_ref.py` validates supplied memory `verdictRef` paths against existing files under the bound leaf contract (never a series contract) and maps qualifying references through `worktrees/role_reports.py::collected_report_ref` (`COLLECTED_REPORT_DIRECTORY`, shared by `collect_group_reports` and role-launch `taskReportRoot` producers) to task-relative `notes/reports/<rel>` using exact relative paths under `role-reports/`, legacy `task-reports`, or task `notes/reports/`; `review_fact_source.py::owner_review_fact` applies this mapping for both closeout and direct landing, returning `None` solely on completed zero-match `task-document-not-found` and failing closed on invalid, ambiguous, outside-root, or vanishing task documents (`task-document-vanished` / `task-document-invalid` in `_review_fact`, converted to `DirectLandingError` before writes in `direct_history_closing.py::reviewed_closing`), while unmappable pre-existing references stay as recorded and are named by `closeout_external.py::_review_note` and `review_note.py::committed_review_note`. An open finding withholds the review fact while closing proceeds through its ordinary checks. The earlier passing row stays recorded. Malformed history is left for the validator to refuse. Restoration compares exact written bytes and preserves later edits. Only the memory commit recorded by a completed leaf closeout freezes earlier closed history; a hand-closed file does not acquire that authority. LeafPublication and LandingGateRequest carry the recorded frozen commits to validation.

Direct landing keeps history-closing receipts per generation until landing or cancellation decides them. Receipts retain exact closed-blob identity, refuse unreadability and restore only without overwriting later edits. An exact in-flight retry reaches retained generation authority before creating a new closing. Cancellation checks receipts before movement. Prepared certified closeout remains a named converted-memory refusal: its candidate is curator-attested and the current path cannot add the required closed history flag. Unconverted prepared paths are independently subject to the cutover lock.

Structural merge intent keeps mechanical anchor edits out of authored conflict: one-sided changes are taken whole, authored beats mechanical, and both-mechanical takes incoming. JSON crossing-conflict markers and Markdown conflict markers require real repair and validator acceptance; crossing is not an authored database reconciliation. A descendant line crosses from converted official history, while first conversion is a separate route. The retired canonical database conflict engine, stage-copy settlement, accepted row-decision recovery and retraction offers are historical mechanisms rather than supported operations.

Removed memory opt-out is an additional current boundary. Disk contracts carrying disabled remain readable for status/attach/guarded abandonment, but mutation/publication routes refuse the removed mode with named memory-opt-out facts. Pause checks this refusal before its series-kind/release behavior. Missing/unknown vocabulary quarantine must not be mistaken for permission to operate in that mode. The source checkout's refusal owners decide the applicable reason and known remedy; this overview introduces no alternative migration or repair.

Pause permits only the addressed usable series contract. Exact owned selection releases; absent selection succeeds only after fresh observation proves vacancy. Foreign/unreadable records remain refusals. The response has no next tool/arguments/operation. Its local source composition supports the stop-only intent; historical import-closure and real-world boundary measurements do not establish unrestricted process-wide absence of publication today.

## Historical And Verification Limits

This proposal is source adjudication at the stated checkout HEAD, with the entire supplied card read and its byte hash confirmed. No tests, product operations, imports, network calls or publication were performed. Historical pass counts, fixture measurements, delivery claims, invariant identifiers and source-review stamps are not fresh execution, acceptance or complete call-path proof. Reference keys/targets, route/status/coverage metadata and excluded tables remain the parent's preservation responsibility.

The inherited CCR-R12@v5 distinction remains: ordinary transaction composition is not automatic strict code quality, memory-quality certification, independent review, curator coherence or full-suite execution; certification owns its explicit continuation path, and historical policy required an explicit developer request for full suites. This is not a new acceptance verdict or a waiver of applicable current gates. Aggregate execution, provenance publication and acceptance require separate closeout evidence.

The L30 checkpoint reachability account describes an earlier unreachable closeout-dependent design. L34 repaired live capture and shared preview/apply eligibility; current checkpoint eligibility explicitly says closeoutRequired=false. Its old ledger projection, ledger-commit, source-prefix and preserved-ledger-history details were subsequently superseded. Preview/apply parity remains enduring intent, not a guarantee proved for every tool by this review.

Retain the exact named L34 limits: worktree_start's reservation compare-and-swap preview omission was reported, not fixed, because it was not safely separable; memory_carryover_plan/apply additionally differed on ordinary-checkout and cleanliness enforcement; abandon/cleanup evaluated blockers but differed in ok/state vocabulary, and cleanup's summary was generic. Their current whole-call-path status is not adjudicated here. The test_checkpoint_landing_end_to_end.py note UNREPRODUCED FLAKE above test_checkpoint_landing_requires_explicit_developer_approval remains a named historical uncertainty, not a reproduced failure or a fresh clean bill.

L2/L11's ledger-table/trailer union, three-leg commit design and row truth/header/fixed-point gates are historical. Present read_ledger_source uses attribution alone. Preserve the rationale: full reachable ancestry matters on merged memory history, and abbreviated commit identities must be resolved as objects rather than text-compared. Measurements at 5e4899ea and f5edc613, including the 476/479-row accounts, first-parent/off-parent counts, truncated 684c33b2 discrepancy, 466-kept/13-excluded observation and sparse trailer population, were not remeasured. They describe named historical states, not current population sizes.

L11's accepted reordering could change first-row resolution for another code commit while the landed pair remained protected. That was explicitly a known gap pending a decision, not blocked. Current attribution-only derivation supersedes the cached-table authority involved, but this review does not prove every downstream ordering/resolution exposure eliminated. Retain the unresolved L34-versus-L35 attribution of checkpoint interleaving acceptance and the recorded removal, rather than weakening, of derived-file authority. The old dropped-row sync refusal and its permanent already-current dead end are retired historical behavior.

The KS-L35 7db50f8f → 8dfc11b8 merge with official 8dd62345 and its 22 added commits are a historical example of admitted reconciled ancestry, not a new observation. The running plane's validator revision decides enforcement; an earlier admission under an older validator is not proof under the current one. D-45/D-60 diagnoses and case-budget claims are retained as history without rerunning witnesses.

The pause account's measured 60-module closure, five direct imports and zero-of-twelve publication modules, plus real temporary-world stop/playthrough claims, are historical. Its stated static-AST limit remains: dynamic imports were not followed and the proof was per module, not process-wide. The seal-removal policy remains inherited intent; a local helper's lack of a seal is not by itself whole-call-path absence. The inspected pause also has the later removed-memory-mode refusal.

MIK-L09's former rule-6 gap was subsequently implemented through L37's cutover lock and strengthened by MIK-R46's unconditional legacy boundary; completely unchanged unconverted behavior and inertness are historical pre-cutover claims, not current never-converted exceptions. The prepared-closeout history-closing limit is historical. Ordinary converted-leaf closeout closes the owner’s latest history file before validating the exact memory output. Candidate invariant claims were marked not ingested and gain no new invariant status here. The unconverted.sh comparison at base 904e804b and memory tree 20ccf39a…, ONT crossing at 48b06d96b with 46 jointly changed cards, fixture corrections, fifteen master-row repair count and historical public-route test claims are not fresh verification.

Retain the inherited review-artifact deletion policy's accepted TOCTOU window and the named-master resolution differences excluded from MIK-L38. Detailed old decision records, receipts, real repository measurements, child quality/coherence/candidate-resolver contracts and inaccessible prior witnesses cannot be replaced by invented current proofs; where not examined here they remain inherited intent or named uncertainty. The original assertions that no cross-repository or domain-documentation source was configured are memory-context observations, not newly verified configuration facts.

## Retained Route And Coverage Metadata

### Direct landing route

| Route | Source | Current boundary |
| --- | --- | --- |
| Direct landing | [`direct_landing.py`](direct_landing.py.md) | Apply selects the exact history source, reads a qualifying review fact before memory writes, and closes the owner history with that fact when available. It judges and validates the retained closed tree and restores the owned closing on refusal. The proven bound leaf takes precedence over optional supplied leaf_id; only absence of both permits legacy sole-open inference. Exact in-flight retry reuses the retained record without preparation/admission or another gate/review claim. A newly admitted generation keeps its closing until decided. |

These inherited tables are retained verbatim for navigation and custody. Their status/coverage cells are not a new lifecycle, test, or acceptance verdict.

## Message and evidence transport

A leaf workspace may expose the shared task-owned messages folder through a link. Whole-folder terminal cleanup and abandon move out regular files from a real workspace `messages` directory into the canonical task-record folder before deleting the task folder, while removing a `messages` symlink without following it so canonical message files are never deleted (`remove_group_role_folders` keeps symlink-only unlinking for directory-only sprint-archive retirement). Canonical report collection/fsync/readback and transaction/removal authority remain with their existing owners; message filing is not a new report-read side effect.

| Field | Value |
| --- | --- |
| sourceRoute | `mcp/src/agents_remember/worktrees` |

| File | Role | Why It Matters | Onboarding |
| --- | --- | --- | --- |
| `activation/atomic_series_activation.py` | selector store | single per-contract activation authority and strict observation | covered |
| `activation/atomic_series_activation_release.py` | selector transition | exact cancellation and terminal vacancy | covered |
| `activation/atomic_series_activation_transaction.py` | admission state machine | binds selection to exact sync-before-exposure | covered |
| `activation/atomic_series_activation_terminal.py` | terminal bridge | releases only this exact contract's record | covered |
| `modules/pause.py` | stop-only pause | the developer's stop verb: releases this contract's selection, publishes nothing, proposes no next call | covered |
| `sync_source_refresh.py` | pre-lock evidence | shared bounded upstream refresh without local authority | covered |
| `sync_transaction.py` | transaction driver | public start/resume/continue/cancel routing | covered |
| `sync_transaction_state.py` | stable journal | state survives task/contract readability failures | covered |
| `sync_transaction_authority.py` | identity/admission | pins exact code and memory source refs and admits their Git history | covered |
| `sync_transaction_git.py` | Git proof | retains conflicts and proves exact operation-created history; validates a staged memory merge before committing it; routes a crossing sync's knowledge paths through the crossing plan | covered |
| `knowledge_validation.py` | knowledge-validator gate (MIK-R22) | probes the layout marker and, for converted memory, calls the validator through `KnowledgeValidationPort`; refuses when the validator or the paired code commit is missing | covered |
| `knowledge_crossing.py` | crossing sync and unconverted-line refusal (MIK-R24) | plans a crossing sync's structural merge through `KnowledgeCrossingPort` before Git runs, applies it with conflicted paths unmerged, writes the crossing report, closes a master line's crossing history file; refuses legacy leaf memory with crossing/first-conversion recovery | covered |
| `sync_transaction_recovery.py` | finalization/recovery | terminal publication, rollback, and malformed/missing journal escape | covered |
| `sync_transaction_results.py` | public evidence | consistent previews, conflict guidance, and terminal replay | covered |
| `sync_source_strategy.py` | source choice | one strategy per sync source answers the branch, bases, sync-log keys, pins and undo | covered |
| `sync_transaction_sources.py` | source resolution | resolves the chosen branches to tips; reads and removes default-source pins; refuses a moved source on continue | covered |
| `sync_transaction_cutover.py` | memory cutover preflight | judges the exact memory sides before anything moves | covered |
| `sync_transaction_completion.py` | completed answer | the completed-sync answer, live or replayed, with crossings and memory repair debt | covered |
| `sync_parked_omissions.py` | parked omissions | measures parked authoring a resolution dropped and re-measures reconciliation evidence | covered |
| `sync_omission_report.py` | omission report | report home, read-back and full write; an unreadable report refuses | covered |
| `series_merge_admission.py` | chain step proof | merge admission and step proof of the master chain | covered |

| Source File | Onboarding File | Status | Reason |
| --- | --- | --- | --- |
| `modules/pause.py` | [`modules/pause.py.md`](modules/pause.py.md) | covered | the stop-only pause: release one selection, publish nothing |
| `cutover_lock.py` | [`cutover_lock.py.md`](cutover_lock.py.md) | covered | legacy memory is read/converted; ordinary operations refuse regardless of conversion elsewhere |
| `knowledge_crossing.py` | [`knowledge_crossing.py.md`](knowledge_crossing.py.md) | covered | the crossing sync in the managed sync, and the MIK-R24 rule 9 refusal |
| `knowledge_validation.py` | [`knowledge_validation.py.md`](knowledge_validation.py.md) | covered | memory commit routes' gate to the MIK-R22 knowledge validator |
| `sync_source_refresh.py` | [`sync_source_refresh.py.md`](sync_source_refresh.py.md) | covered | shared pre-lock fetch evidence |
| `sync_transaction.py` | [`sync_transaction.py.md`](sync_transaction.py.md) | covered | transaction driver |
| `sync_transaction_authority.py` | [`sync_transaction_authority.py.md`](sync_transaction_authority.py.md) | covered | source/contract authority |
| `sync_transaction_git/` | [split Git implementation](sync_transaction_git/overview.md) | covered | qualified exact Git mutation/proof owners |
| `sync_transaction_recovery.py` | [`sync_transaction_recovery.py.md`](sync_transaction_recovery.py.md) | covered | finalization and recovery |
| `sync_transaction_results.py` | [`sync_transaction_results.py.md`](sync_transaction_results.py.md) | covered | result and guidance construction |
| `sync_transaction_state.py` | [`sync_transaction_state.py.md`](sync_transaction_state.py.md) | covered | stable journal model/store |
| `sync_source_strategy.py` | [`sync_source_strategy.py.md`](sync_source_strategy.py.md) | covered | sync source choice |
| `sync_transaction_sources.py` | [`sync_transaction_sources.py.md`](sync_transaction_sources.py.md) | covered | source branches, tips and default-source pins |
| `sync_transaction_cutover.py` | [`sync_transaction_cutover.py.md`](sync_transaction_cutover.py.md) | covered | memory cutover preflight |
| `sync_transaction_completion.py` | [`sync_transaction_completion.py.md`](sync_transaction_completion.py.md) | covered | completed-sync answer |
| `sync_parked_omissions.py` | [`sync_parked_omissions.py.md`](sync_parked_omissions.py.md) | covered | parked-omission measurement |
| `sync_omission_report.py` | [`sync_omission_report.py.md`](sync_omission_report.py.md) | covered | omission report file |
| `series_merge_admission.py` | [`series_merge_admission.py.md`](series_merge_admission.py.md) | covered | master chain step proof and merge admission |

L61 retained source qualification: completed direct ownership uses the shared doorless-record predicate; complete parked reapply proof accepts already-held edits without a sample fallback. Report selection does not include aligned-card count alone, and staged memory merge validates before commit. These qualifications preserve the split implementation account without reviving the quoted historical route claims.

## Clean sync preserves a bounded review

The closeout door checks the verdict before comparing candidate trees. A sanctioned addition
publishes a BLOCK for the reviewed tree and retains the prior route units. A generic repair result
can close the finding while the route verdict remains BLOCK.

For a passing verdict, the door first allows the recorded candidate tree itself. For a different tree, it calls clean_sync_keeps_route_review: the plane-stamped baseCommit must be an ancestor of the current base; the reviewed and incoming changed-path sets must be disjoint; and the current-base-to-candidate after-image map must equal the recorded-base-to-reviewed map exactly. Map identity includes each raw pathname byte sequence, blob and mode. An absent stamp supplies no exception. The door preserves the existing review record digest as its fingerprint and still checks task intent, evidence bytes and dependencies. The door owns the tree comparison and its clean-sync exception. The leaf review reader checks the verdict, task intent and evidence bytes.

A NUL-delimited Git pathname is an exact byte identity. Ordinary run_git still uses text transport, whose universal-newline handling can collapse CR and LF pathnames. run_git_bytes selects raw output through the same _git_run environment, identity guard, working directory, timeout and session options. _tree_change_after_images splits b"\0", keeps pathname keys as bytes, and decodes only the ASCII mode/blob fields. It raises on failed or malformed raw diff output; it does not normalize, rename-pair or infer path equivalence.

The process service binding lives in the neutral kernel holder and is re-exported unchanged by `services.py`. Startup can name a supplier; the first dependent lookup constructs and retains its bundle, and reset clears both the bundle and supplier. Open intent review refuses a new leaf start before enclosure creation and a planning attach before re-entry; task-stage publication also refuses planning/abandoned-to-`inProgress` while review is open. Existing later-stage attach behavior remains.

The explainer reads canonical reports from the selected leaf's execution receipts after local access folders are reclaimed. The canonical reader includes text reports and regular JSON measurements explicitly cited within their own collections. It excludes generated launch handovers, frozen detail carriers (legacy `.detail-*` and nested `.details/**`), and Turn-1 opening/held-batch offload sidecars (`.opening-message.md`, `.held-batch-*.md`).

## Evidence

- History closing writes the eligible review fact in the same update and preserves already-closed bytes. [116]

- Direct landing reads the selected owner's review against the checkout before the cache-ignore or history writes. [117]

- Ancestry, disjoint byte paths and equal reviewed after-images define the clean-sync exception. [104]

- The door keeps the original record-digest provenance while checking its other inputs. [105]

- Retained reference account (no fresh execution or acceptance inferred): Current custody/release of historical pins; no creation. [1] [6]

- The worktree service bundle exposes typed ports for memory-quality task observation, knowledge validation, crossings, worklist recomputation, review-artifact cleanup and the invariant gate. The optional brief service receives the memory root and exact code pair. [8]

- Retained reference account (no fresh execution or acceptance inferred): The activation record is a strict per-contract fingerprinted snapshot with explicit selection states. [9]
- Retained reference account (no fresh execution or acceptance inferred): The route's stop: release this contract's selection, refuse a non-series contract, report a released master as `paused` or a master that held no selection as `atomic-series-already-vacant`, and propose no next call in either success. [10]

- Retained reference account (no fresh execution or acceptance inferred): The stop cannot reach a publication, asserted structurally over the module's import closure. [12]
- Retained reference account (no fresh execution or acceptance inferred): Selection observation treats absence as vacant and refuses a record that is not this exact contract rather than inferring from task or queue state; the record address is the contract's own digest. [13]
- Retained reference account (no fresh execution or acceptance inferred): Selecting admission publishes reconciling, delegates exact sync, and publishes active only after the current source pair is proven; the public admission explanation stays contract-grounded and never names a foreign master as a precondition. [14]

- Sync recovery reads its canonical enclosure-root reports journal first, with the old lifecycle location only a legacy fallback; operation observations do not derive transaction state from task prose. [15]

- Retained reference account (no fresh execution or acceptance inferred): Cancellation restores only operation-owned heads; malformed or missing journals recover only through explicit pinned-ref proof. Anchor: `cancel_sync` `recover_unreadable_journal` `recover_missing_journal` [17]

- Every sync proof is Git state — the admitted head, the already-current decision, the staged resolution (validated by the MIK-R22 knowledge validator before its commit when the memory is converted, after a crossing sync's history file is closed), and the completed branch — and none of them reads a ledger row list. [18]
- Retained reference account (no fresh execution or acceptance inferred): A mid-flight selection reports the stuck contract and both exits, and a succeeding pass beside it never reports its own success state. [19]
- Retained reference account (no fresh execution or acceptance inferred): Checkpoint captures the current code and memory branch tips without a ledger mapping prerequisite. [20]
- Retained reference account (no fresh execution or acceptance inferred): Consumer source rows are derived only from Git attribution. [21]
- Retained reference account (no fresh execution or acceptance inferred): Real memory source ancestry remains a landing requirement. [22]

- Converted memory uses structural file plan. [27]
- Retained reference account (no fresh execution or acceptance inferred): Exact series rule retained in extracted owner. [28] [29] [30] [32]
- Retained reference account (no fresh execution or acceptance inferred): Master review history reset in extracted series owner. [31]
- Retained reference account (no fresh execution or acceptance inferred): Each landing is an ancestor of the ref, and each step is proved by enumeration against the positions the chain's own contracts record. Source caption: `_require_landing_spine_side` `_require_admitted_step` `_landing_source_positions` [35]

- Retained reference account (no fresh execution or acceptance inferred): Inside means reachable from the step's end and not from its start, so a position that only descends from the step is outside it while a line merged in from the side is inside. Source caption: `_positions_inside_the_step` `_reached_by_the_official_positions` [36]

- Retained reference account (no fresh execution or acceptance inferred): Both directions of the step rule are pinned by one collected case, because both lanes sit at exactly their budget, and the descending-position counter-case is untouched. [37]
- Retained reference account (no fresh execution or acceptance inferred): The order the spine walk consumes: non-empty leaves are proved landed before ordering by the pair predicate, refusing unless exactly one minimum exists; empty landings are excluded from that ordering and separately proved at a joint chain position. Source caption: `_require_exact_atomic_landing_chain` `_ordered_atomic_landing_chain` [38]

- Retained reference account (no fresh execution or acceptance inferred): The route helper: marker probe, fail-closed on unreadable trees, refusal without a paired code commit or a bound validator. [42]

- Retained reference account (no fresh execution or acceptance inferred): The port the helper calls (since MIK-R09 with a `leaf_refusal` twin) and the bundle field that carries it (beside `knowledge_crossing`, since MIK-R24, `knowledge_worklist`, since MIK-R08, `review_artifact_cleanup`, since MIK-R25, and `knowledge_gate`, since MIK-R09). [43]

- The sync validates the staged memory merge before its commit, against a converted base when a parent is unconverted (MIK-R24 rule 7). [44]
- Retained reference account (no fresh execution or acceptance inferred): The route never commits converted memory unvalidated, and an unreadable tree is refused. [46]
- Retained reference account (no fresh execution or acceptance inferred): The plan before Git, and its application to the started merge. [47]

- The structural plan reports conflicts, conversion, renumbered references, kept evidence lines and skipped cards. A master's content-conflict park also reports its open history; aligned-card count alone does not select a report. [48]
- Retained reference account (no fresh execution or acceptance inferred): The port and its request and view. [49]
- The unconverted-line refusal (MIK-R46 rule 1): a tree whose official line is converted converts only through the crossing sync, and the cutover lock refuses any other attempt by name. [50]
- Retained reference account (no fresh execution or acceptance inferred): The durable report and the master-line history file closed at commit. [51]

- Retained reference account (no fresh execution or acceptance inferred): The port and the bundle field (which since MIK-R09 also carries `knowledge_gate`). [52]

- Retained reference account (no fresh execution or acceptance inferred): The completed result gains the summary; every failure leaves it unchanged. [53]

- Retained reference account (no fresh execution or acceptance inferred): The `continue` replay recomputes too. [54]
- Retained reference account (no fresh execution or acceptance inferred): The archive hook's request and port. [55]
- Retained reference account (no fresh execution or acceptance inferred): The conditional finalizer helper acts only on archived or would-archive results; a series archive skip invokes no cleanup. [56]

- Retained reference account (no fresh execution or acceptance inferred): Finalize resolves a leaf naming none through the shared helper. [57]

- Retained reference account (no fresh execution or acceptance inferred): Reopen resolves a leaf naming none through the same helper. [58]


- Retained reference account (no fresh execution or acceptance inferred): The port, the landing request and the direct verdict. [63]


- The unconditional legacy-input refusal and its recovery wording. [65]
- Task recovery guidance never invokes removed get: an established safe leaf can offer task_doc.replace with the exact slug, contract and fields, while an unknown leaf or parent path offers file repair without a guessed mutation. Launch copies contain the own leaf plus declared local requirements, name missing sources without failing launch solely for absence, and refresh/reclaim on canonical publication under the existing rollback and copy budgets. Status copy drift is informational; missing notice is not universal byte equality. Packet-owned refusal presentation preserves the central conversion sentence and single probe-made case, with exact sync args or quoted separate first-conversion argv and no step for unknown. These accounts change neither canonical-file authority, checkpoint/pause distinction, cleanup/reclamation eligibility, paired source lineage nor sync behavior. [99]
- Retained reference account (no fresh execution or acceptance inferred): The closeout closes a reopened leaf's latest attempt. [68]

- The rollback restores the cache before the merge abort. [69]
- Retained reference account (no fresh execution or acceptance inferred): The commit whose closed history files are frozen: the recorded, completed closeout's. [70]
- Retained reference account (no fresh execution or acceptance inferred): The memory trees of a commit that publishes a leaf. [71]
- Retained reference account (no fresh execution or acceptance inferred): The contract is probed and read once through the read recorder. [72]
- Retained reference account (no fresh execution or acceptance inferred): A read is recorded with the identity of its exact bytes, or as absent or unreadable. [73]
- Retained reference account (no fresh execution or acceptance inferred): A missing file is recorded at the probe. [74]
- Retained reference account (no fresh execution or acceptance inferred): Only non-abandoned rows need an enclosure, and a landed abandoned row refuses. [75]
- Retained reference account (no fresh execution or acceptance inferred): The chain proof is built from those enclosures. [76]
- Retained reference account (no fresh execution or acceptance inferred): A task holding a series contract is skipped with the commanding sprint or the retire route named. [77]

- Retained reference account (no fresh execution or acceptance inferred): Retirement readiness refuses actual open leaf work and unfinished or unreadable current operation authority, and returns evidence and retained facts. [78]

- **Retained historical source account — superseded by the current route account:** Attribution alone supplies source rows; invalid code objects are separately excluded [79]

- The retained repository-lock account checks local marker blobs and working-tree marker files and distinguishes absent paths from non-repositories. [107]


- **Retained historical source account — superseded by the current route account:** Sync lock skips absent, already-current and skip sides; moving candidates alone park [82]

- **Retained historical source account — superseded by the current route account:** Report selection does not include aligned-card count alone [83]

- **Retained historical source account — superseded by the current route account:** Memory merge validates exact staged tree before commit and proves pinned parents [84]


- **Retained historical source account — superseded by the current route account:** Completion publishes journal before cleanup; worklist failures omit summary [85]


- **Retained historical source account — superseded by the current route account:** Malformed explicitly selected copy contracts raise; indeterminate failures depend on own refresh [86]
- **Retained historical source account — superseded by the current route account:** Checkpoint captures its own refs and rechecks them at publication [87]
- **Retained historical source account — superseded by the current route account:** Abandoned rows omit required enclosures but existing contracts still parse and completed landings refuse [88]
- **Retained historical source account — superseded by the current route account:** Chain enumerates additions and bounds ancestry admission to positions inside the step [89]
- **Retained historical source account — superseded by the current route account:** Pause checks removed memory mode, exact series identity and observed vacancy [92]
- **Retained historical source account — superseded by the current route account:** Series reopen preserves landing on reconstruction and tolerates missing/unreadable task document as a report fact [93]

- **Retained historical source account — superseded by the current route account:** Retirement refuses unfinished/unreadable current authority and selects remedies by locator availability [94]

- **Retained historical source account — superseded by the current route account:** Terminal archival is explicit, skipped on preview/non-leaf and best effort after admission Anchor: archive_terminal_agents [95]

- Direct recovery continues the admitted generation and settles its receipt. Direct cancellation checks the receipt and proves current Git output before settling cancellation. [80]

- Exact direct replay retains its generation. An unpublished self-cancelled refusal starts a fresh generation on replay, and a changed request can replace retired terminal evidence. [81]

- Shared native reapply expectation uses the carried-head rule and effective worktree context, never an alternate or plain-file fallback. [96]

- Binary staged bytes remain exact in cancellation ownership comparisons. [97]

- Cancellation assesses both sides before publishing its cancelling state. Later work joins the save extent before discard. A successful cancellation reports saved files and any deduplicated merge-fault evidence associated with that saved state. [98]

- The start-progress owner suppresses lineage-refused beats before any progress write. [100]

- Start binds and mirrors admitted stage through task-fact publication; explicit attach preserves stage and dry-run publishes nothing. [101]
- Native stage preparation preserves absent documents, promotes only admitted input stages and prepares matching master-row synchronization. [102]
- Abandon publication restores task and contract sources on publication failure; this does not recreate prior reclaimed resources. [103]

- The neutral process holder supports an explicitly named lazy supplier: first lookup retains its bundle and reset clears bundle and supplier. Start/creation checks every leaf stage, planning attach checks before re-entry, and task-stage publication refuses planning/abandoned-to-inProgress while intent review is open; existing later-stage attach remains separate. [106]

- Retained continuation validates the staged merge against both recorded parents. [110]

- The closeout validator and landing routes use their respective knowledge gate entry points. [61]

- Direct landing keeps and settles its history closing per generation. [62]

- The worktree helper names the leaf's line when it reports a cutover refusal. [66]

- Retained reference account (no fresh execution or acceptance inferred): Reopen's placement guard on the leaf and the master. [59]
- The worktree layer probes whether the converted leaf gate applies, refuses an unbound gate, and defines closeout's separate owner-history write. [60]
- Direct apply selects the history source, closes it, then judges the retained closed tree with restore on refusal; exact retry reuses the retained generation. [64]


- Persistent sync uses its settled committed content before asking for a full brief refresh. The reply keeps a brief advisory if the refresh has a problem. [119]


- Live converted-memory sync and its scratch proof share the generated ignore-rule settlement. They remove the canonical briefs stanza, terminate nonempty authored stages with a newline if needed, and restore the stanza after a clean three-way merge. Authored conflicts and owner edits to the conflict file remain for resolution. [120]

- The continued code-side commit is bounded and its stop keeps the staged merge. [121]


- Retained reference account (no fresh execution or acceptance inferred): The driver maps the refusal to its own state with a recovery line. [45]



- Retained reference account (no fresh execution or acceptance inferred): The managed sync asks the lock at admission. [67]


- Only a retained merge commit failure enters hook diagnosis. [111]


- Retained reference account (no fresh execution or acceptance inferred): The sync driver retains content conflicts for continuation, permits only continue or cancel as resolution actions, and validates a staged retained merge before completing it; knowledge content is resolved in the memory worktree, not through an authored-reconcile action. [16]



- Retained reference account (no fresh execution or acceptance inferred): Continue/cancel inputs and specific old-journal read tolerance. [40]


- Supported staged continuation and cancellation guidance. [41]

- The commit itself runs through the shared bounded owner. [122]

- Completed closeout alone freezes history; the latest owner attempt is closed with reversible exact-byte restoration. [90]
- `master_document_base` resolves a master's standing document base from `sync_log` ancestry (with `repository-default` and `original_base_pair` fallback), and `landing_document_answer` passes it with `series_contract` on `master_end=True`. [123]

- Retained reference account (no fresh execution or acceptance inferred): The child-admission seal is deleted: the parent-series helper is now resolution only and no lifecycle cell refuses a leaf. [11]
