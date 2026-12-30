# Worktree Lifecycle Implementation Modules

## Governing Overview
[worktrees overview](../overview.md)

## Purpose

`worktrees/modules` implements the operations and focused adapters behind the public worktree-manager facade. Its responsibility is to turn an addressed task contract, explicit approval, exact Git candidates and configured services into start, attach, sync, closeout, landing, cleanup, abandon and finalization results. It also owns lifecycle guidance, CLI argument conversion, onboarding refresh and trace rules, candidate-pair identities, historical code-object release, and the stop-only atomic-master pause.

The route separates observing a lifecycle from authorizing its next mutation. A phase, preview, planned parent, published historical coherence digest or activation observation does not itself authorize implementation, prove a live process, certify a candidate or permit deletion. Reopen belongs to the task-document application route and `worktrees/reopen.py`; start consumes its reopened lifecycle state rather than owning the reopen operation.

Normal delivery is a code/memory transaction. The earlier automatic strict-quality, curator-coherence and independent-review sequence is historical delivery policy, while the explicit certification machinery remains under `quality/`. This does not remove the present converted-memory knowledge gates: closeout still asks the candidate gate before claiming approval, validates and gates the exact converted memory output at publication, and gates recovered memory output. Integration and record landing retain their own converted-memory and cutover predicates.

## Hot Path Summary

Finalization preserves existing task/master decision arrays instead of appending a landing decision. Named-parent resolution uses the shared master_json_path_from_ref with the actual leaf id and shared refusal text; invalid named refs do not fall back. This L61 address guard precedes cleanup and leaves the L162 completedAt/decision-preservation behavior intact. It writes completedAt only on the document actually completed, leaves parent row updates distinct from parent completion and does not backfill already-Completed legacy documents. Landing/status/row records retain their existing proof owners; changing decision presentation does not grant landing or cleanup authority.

The packet-owned landing and terminal routes preserve domain predicates, check order and refusal-before-write while returning recognized task-state failures as state/code/sentence answers. Dry abandon, cleanup and refused closeout agree with the blocked real call rather than promising success; recognized CloseoutQueueError retains its original code. Cleanup's archive-ready/non-rejudgment branch is now factored through _cleanup_terminal_branch, not a new cleanup permission or force override. Integration distinguishes unfinished checkpoint from completed master. Record landing's conversion next step consumes one central probe-made case: exact merge-memory arguments for a converted line, actual first-conversion argv plus shlex.join display for never-converted input, none for unknown. Unrecognized caller/I/O/internal errors remain fail-closed exceptions, and this presentation changes neither sync nor publication authority.

Pull-request-landed standalone masters (`kind == "series"`, `sprint_ref is None`, `integration_strategy == "pr"`, `integration_status == "completed"`, `closeout_status != "completed"`) finalize without prior closeout or `code_commit`: `finalize.py::_readiness` routes them through `standalone_master_status` and `pr_landed_standalone_blockers` (checking `master-abandoned`, `landed-commit-missing` for code and external-memory reachability, `not-landed-on-target-branch`, and `memory-carryover-incomplete`), while keeping cleanup-before-task-documents ordering and existing closeout readiness checks for sprint-commanded masters, checkpoints, leaves, and closed-out series. `record_landing.py::record_landing_result` imports `PR_STRATEGY`, `CONTRACT_ABANDONED_CODE`, and `abandoned_contract_reason` from `integration/standalone_pr_landing.py` and refuses abandoned contracts or task documents with `contract-abandoned` immediately after disabled-contract refusal and before the `already-recorded` short-circuit, without overwriting `cleanup: abandoned` or classifying missing/unreadable task documents as abandoned.

Start resolves the canonical task identity and branch plan through `startup/`, admits task-derived ancestry and configured repository authority, plans memory work, and materializes only on apply. Manager bootstrap and first-leaf start share the master-series contract owner. Its apply preflight observes the bootstrap journal-to-contract handoff under the same per-master mutex used for publication; dry-run observes without that lock or publication. Existing edge mismatches produce typed expected/observed admission facts instead of repairing the contract. Planned first-leaf parent authority reaches preview through `startup/start_plan.py`; it is a validated plan, not a published contract or implementation grant.

`start_task_publication.py` now owns the shared task-fact publication: start promotes planning or an admitted abandoned successor to `inProgress`, while attach binds the enclosure without promoting stage. Exact existing facts make retries no-ops; dry-run publishes nothing. Master-series activation is composed through `startup/series_contract_activation.py`, whose task/parent preflight precedes bootstrap mutation and whose admitted result publishes its native stage. A terminal task's ordinary reopen/finalize authority is not replaced by start.

Sync is contract-addressed and resumable. Preview skips fetch and delegates observation without publishing activation or journal residue. Apply refreshes upstream evidence, rereads the contract, refuses a changed contract, then delegates to the ordinary or selected atomic-series transaction. The inherited conflict contract retains code/memory resolution worktrees: continue validates the staged resolution, cancel restores only pinned operation-owned heads, and conflicts are not silently aborted. Each facade and transaction step reports a named progress phase, and the daily tool log records the phase durations.

> **Retained historical source account — superseded by the current route account:**
> Closeout validates effective input, enclosure and branch authority, source lineage and exact candidate identity. A series cannot use closeout to create workbench code: it records already-landed clean code. A leaf's changed-path worklist includes working files and the unverified committed range so transported changes remain visible. Before publication, converted-memory candidate refusal prevents spending approval or committing code. Inside the publication owner, the contract and candidate are reread/reproved; approval is claimed or its journal-authorized claim is resumed, code is published, and `closeout_external.py` performs memory refresh and output. The response names its own `contractPath` and reports refresh paths using source identity or the regenerated document identity, with bounded nonblank samples.

External leaf closeout refuses an unconverted-memory cutover lock before refresh, validates leaf review-fact document identity during `candidate_gate_verdict` (`_candidate_review_fact_refusal`) before claiming approval or committing code, and routes any post-code-commit `(RuntimeError, TaskDocumentRefError)` in `external_closeout_commits` through `_published_code_commit_detail`. Converted output closes the owner's latest history file with the qualifying review fact when available (mapping `verdictRef` to `notes/reports/<rel>` through `leaf_review_fact`, while `closeout_external.py::_review_note` returns `unmapped_verdict_ref_note` alongside `NO_PASS_SENTENCE` when a pre-existing reference could not be mapped), then refreshes entity fingerprints and generated route indexes. It computes the exact resulting memory tree with content exclusions, validates it against the parent line and paired code, and asks the mandatory invariant gate. The admitted memory branch/tip is rechecked after that work. A changed would-be publication tree refuses; successful publication uses the judged tree object, so later file writes remain uncommitted rather than entering that commit. A failed derived refresh restores the history closing while the history still holds the closeout's own bytes. On later failure the preparation rollback covers history and cache-ignore files while their bytes still match the closeout's writes. Git publication restores its index on refusal; a partial ref publication or a later proof failure has distinct recovery consequences and is not described as unconditional rollback.

The memory output is one substantive content commit rendered with Code-Commit attribution and a tree-bound Commit-Check-Pass in the same trailer block, or the actual admitted unchanged tip. Converted no-change and recovered outputs are still judged. Mutation intent precedes publication and proof follows it. The root ledger cache is excluded from content and refreshed after output; cache-only changes do not request another commit. Series memory output delegates to the series owner.

> **Retained historical source account — superseded by the current route account:**
> Integration requires explicit apply approval, completed approved closeout and exact code/memory outputs. Ordinary leaves require the expected checked-out branches and clean worktrees, excluding the root memory cache from memory cleanliness; series validates named work refs against closeout cells. Both sides must descend from the current named sources. The route checks transitive lineage, folds handover gates across lifecycles by exact task/parent enclosure address, reports unmatched open-gate spelling warnings, and asks the applicable knowledge/cutover predicate. Preview proves memory ancestry before promising a landing. Apply rereads the contract and source state, prepares the protected ref transaction, and publishes the exact pair through the shared ref transaction owner. The landing owner records its result and leaves reclamation to finalization; this local boundary does not exclude separately composed application receipt or seat effects.

L61 publication qualification: before protected ref movement, integration requires a matching candidate-tree check fact or checks that candidate in a detached worktree. This repository check is distinct from a full acceptance campaign.

> **Retained historical source account — superseded by the current route account:**
> Checkpoint landing is the separate publication for an unfinished atomic master. It captures live committed code/memory refs rather than unavailable closeout cells, retains approval, ancestry, lineage, handover and protected-ref checks, and records `checkpointed` rather than `completed`. It does not finalize or reclaim the open master. Record landing is the approval-controlled local recording route for commits already landed elsewhere; it does not infer them through GitHub or commit memory. Completed and checkpointed contracts are already recorded, preventing a checkpoint from being upgraded into terminal cleanup eligibility through this route.

> **Retained historical source account — superseded by the current route account:**
> Finalization proves completed closeout/integration, local ancestry of the landed code and exact code/memory carryover. It resolves task targets before cleanup, refuses unresolved declared leaf work, runs or verifies reclamation, then atomically reconciles selected task documents after source rechecks. Cleanup refusal preserves its blockers and prevents task-document completion; preview retains cleanup's own plan instead of claiming actual reclamation. A later task-publication refusal is reported separately from cleanup already performed. Series finalization completes the master and any proven single commanding-sprint row while retaining the master folder; individual master retirement and whole-sprint archival have separate task-document routes.

A forward converted leaf closeout prepares the tracked briefs ignore line with the ledger ignore line before the memory tree is judged. The completed result asks for a full refresh only after the closeout creates durable memory output. The refresh uses the verified paired code commit and returns any problem as a brief advisory.

## Construction And Ownership

A private kept index can serve successive captures. The native request owns its in-memory witness and revalidates it under the capture lock. A later request can run the settled private-index capture again.

checkout_holding_branch selects the actual non-bare, non-detached owner of the named branch so a series code mutation has a concrete intent/proof checkout. It reads repository facts; it is not a grant, code publisher or quality gate.

`start.py` coordinates start/status/attach. `startup/start_contract.py` owns durable structural bootstrap; `master_series_admission.py` owns persisted edge comparison and bounded refusal projection; `leaf_ref_start.py`, `start_memory.py`, `start_plan.py`, `start_result.py` and `series_attach.py` isolate resolution, planning, admission and response construction.

`args.py` supplies the frozen cross-layer argument DTO, including nested task selectors and normalized effective closeout input. `cli.py` converts namespaces and prints operation results. The historical explicit leaf-id heal command is a migration invocation, not normalization on ordinary contract reads. Legacy synchronous closeout apply is not an alternate delivery authority.

`git.py` owns Git helpers, candidate capture, staging and tree publication, importing the shared kernel runner rather than defining another runner. New tree publication runs the repository pre-commit check on the exact staged tree before commit-tree and records its Commit-Check-Pass fact; failing or mutating hooks refuse before refs move. Raw Git names/results preserve the runner's byte-decoding contract; raised diagnostics are made transport-safe. Name-only worklists deliberately filter to existing files. Committed worklist paths are the base-to-HEAD tree diff intersected with the last-verified-to-HEAD diff when applicable.

`landing_commit_check.py` resolves and judges the repository hook on the exact tree a landing will publish. Before spawning a runnable hook in a linked or temporary checkout carrying `dashboard/package.json` without `dashboard/node_modules`, `landing_commit_check.py` symlinks the primary checkout's `dashboard/node_modules` only on an exact byte-for-byte `dashboard/package-lock.json` match when gitignored, unlinking it in `finally`, and refuses pre-spawn as `unrunnable` otherwise. `commit_check_process.py` owns the shared session-isolated spawn, the commit-check bound with its TERM-then-KILL grace, the common-directory log and the escaped-holder cleanup for both a landing and a continued code-side sync commit; the landing module delegates its hook run to it. `commit_check_isolation_stash.py` takes back the gate's isolation stash a stopped hook run left behind, but only the entry that run provably created, and names any other; `git_stash.py` names stash entries by commit on the stack every worktree of a repository shares and drops one named entry under a per-repository lock, for this recovery and for the sync's parked work.

`git_changes.py` is the relocated counted-change owner. Its NUL-delimited status/numstat parsing preserves tabs, newlines, backslashes, destination names, deletions and unknown binary counts, with explicit malformed rename/copy refusal. Its Git read disables automatic index refresh, preserving the real index generation even for identical-byte replacements. The optional changed-path observer runs after status discovery and before numstat, so generation ownership can include the paths' attributes before their counts are read.

Candidate capture uses a unique temporary private index. It copies the actual index with its recorded time, restores HEAD starting entries, clears assume-unchanged/skip-worktree flags on the copy, and stages real working files with explicit derived exclusions. An unusable copy invokes the existing full private capture. The real index and user files stay unchanged, but tree objects may be written into Git. The conversion-rule limit is deliberate: an unchanged file whose cached timestamps still match is not rehashed solely because attributes, filters or autocrlf rules changed; touching the file makes both captures reread it. Private staging is also explicitly supported by `stage_worktree_content`; ordinary staging still uses the real index when no private path is supplied.

The read-local baseline memo now carries an optional capture observer, restored on scope exit even for nested memo use. It notifies only after the fresh post-capture baseline matches the pre-capture observation, allowing the native content-cache owner to observe objects just captured before resolving them. This does not extend memo lifetime beyond its read or turn a changed baseline into reusable proof.

`future_code_candidate.py` binds observed HEAD, configured code base and candidate tree in one frozen strict identity, rejects non-leaf use, checks HEAD across capture, and requires equality of the complete identity on revalidation. Its temporary index now lives in the system temporary directory, not the enclosure. `memory_candidate_pair.py` resolves the external-memory leaf's exact repositories, worktrees, work branches, recorded bases and ancestry after rereading the contract. Completed integration can admit the recorded integrated source heads. The ledger path is a derived consumer address, excluded from the contract digest; typed refusals name bounded field facts and repair actions.

`closeout.py` coordinates admission, approval and contract finalization; `closeout_external.py` owns external-memory refresh/output. Queue closeout recovery supplies typed outcomes and admitted-tip/recovery proof. `integration_recovery.py` retains exact authority-ref convergence and journaled external-memory output proof. Root lifecycle journals own operation generations and durable mutation evidence; historical DAG queue rows are not a second authority. Task truth publishes before derived queue projection invalidation/rebuild.

`landing_record.py` is the shared completed/checkpointed landing-cell writer. `integrate.py` coordinates landing and delegates exact ref preparation/publication to the integration subroute. Non-fast-forward recovery guidance names contract sync, retained code/memory resolution and renewed closeout; replay remains a supported strategy and carryover vehicle, not the preferred repair prompt for stale closeout sources.

`closeout_lineage.py` carries settleable behind-source edges, including ordinary diverged work branches, through the existing sync transaction and then rereads/reproves the contract. Preview reports the duty without mutation. Unavailable lineage escalates to the developer; retained conflict and refused sync return their exact resolution duties. Code resolution calls for targeted verification before retry, memory resolution calls for memory tooling first, and larger repairs return to the responsible worker/curator.

> **Retained historical source account — superseded by the current route account:**
> `guidance.py` owns phase and next-operation/tool vocabularies separately from recovery/block vocabularies. Terminal cleanup/abandon phases take precedence. Dirty status does not invent a commit-approval phase. Checkpointed series remain working. Carryover proof reads both accepted code and memory ancestry on their named sources, with the memory commit date as the milestone. Missing carryover now directs an open recovery leaf and `memory_carryover_plan`; successful carryover directs task-edge finalization. Interactive status and recurring projected status have distinct landing-observation boundaries: inherited policy permits fresh bounded probes at the explicit interactive surface, while recurring projection consumes an immutable pre-observed snapshot with missing/stale facts preserved.

`finalize_task_documents.py` owns target resolution and atomic document publication. A leaf's named master is checked directly; otherwise the folder-master helper may supply the parent that lists it. Missing folder master or absent exact leaf row refuses leaf finalization before completion; a caller assertion cannot restore the retired standalone fallback. Read targets must be in place; unreadable, mismatched, duplicate or invalid linkage refuses before destructive cleanup. Series resolution reads the master and single commanding sprint, completes only a proven typed/correlated row, and otherwise reports the row skipped unless a parent was asserted. Unreadable other sprint members are separately surfaced linkage facts rather than universally treated as an unreadable own target.

Task-fact projection receives exact canonical JSON-path/document pairs, including finalize's selected leaf/parent, rather than guessing document paths from the contract folder. Abandon validates its task/parent stage before destructive output and rechecks after the terminal reread. Its existing guard publishes contract abandonment with task/parent stage and provides task-source/contract restoration on that publication's failure; this does not promise rollback of worktrees already reclaimed. Projection failures retain the shared task-fact publisher's separate reported-effect semantics.

`cleanup.py` and `abandon.py` expose terminal operations, with admitted transactions extracted to `terminal_cleanup.py` and `terminal_abandon.py`. Terminal archive authority is obtained and reread before destructive output. Their capability/identity helpers constrain exact owned worktree, branch and remote deletion targets; branch ancestry and real edits remain protected. Cleanup retires the current child edge, preserving parent/source branches. `terminal_group.py` owns move-out, preview, and whole-folder removal, and `terminal_retry.py` owns completed-generation residue retry. For leaf (forced or not) and modern series contracts, cleanup and abandon remove the entire `worktree_group` folder (including any leftover `provider-runtime/` directory directly without a provider teardown step) in full after move-out rather than checking emptiness; only a legacy series (`worktree_group == task_root / "enclosures"`) retains subfolder removal. Preview inspects directory writability, move-out blockers, and seat readiness before anything is deleted. Move-out preserves role reports, any real `messages` directory, and a leaf's own tool-call lines (in master notes, omitting `detail` and replacing removed paths with the leaf ID); any move-out or keep failure blocks before deletion and leaves the folder intact. `terminal_validation.py` carries preview interpretation into drift-snapshot expectations. `cleanup_report.py` shapes successful real reclamation and owns no operation.

`terminal_agents.py` inspects (on preview) and archives (on apply) recorded seats for both leaf and modern series contracts before destructive output, and `terminal_agent_blockers` turns `not-bound` (when launch receipts exist), `failed`, `owed`, or `leftAlone` outcomes into terminal blockers that prevent folder removal; completed cleanup and abandon retries re-check and finish remaining seats and residue through `terminal_retry.py`. The review-artifact archive hook likewise runs only for an actual/would-be archive, uses the task-root name for the review namespace, and reports unbound/failure rather than raising after a task has moved. Current series finalization receives the archive owner's skip, so hook existence is not evidence that a master was archived.

`pause.py` releases only the addressed series activation and returns control without a next call. It calls the existing release authority, runs no Git locally and owns no landing or closeout. Already-vacant succeeds only after a fresh vacant observation; unreadable or foreign ownership remains refusal. Checkpoint publication is a separate verb. Activation is contract-keyed, not a protected-source-pair lane: inherited IAS policy allows independent graph-less masters concurrently, retains explicit authored predecessor dependencies, reconciles pinned sources before active selection, and never reconstructs missing/malformed authority from a queue or legacy reader. Terminal release may clear only the exact addressed terminal selection.

`code_object_retention.py` reads/releases historical retained-code pins; it creates no new pin or frozen canonical generation. Custody counts only explicitly named durable tips and recorded commits, not a history walk or an arbitrary feature branch. A deeper historical copy therefore remains conservatively retained. Object absence is a distinct observation. Explicit release measures custody, refuses a moved ref, deletes only the recorded expected commit, and converges when the ref is already absent. The caller owns release policy and durable unavailable-history publication.

The `integration_gate` module owns pre-publication invariant admission for preview and apply via `integration_gate_check` / `landing_gate_verdict`: exact leaf-pair rejudgment or master validator/staleness/history plus chain proof, surfacing rule-grouped refusals (`ruleTotals`, `findings`, non-silently bounded `detail` / `fullDetail`) and non-refusing `inheritedOpenHistory`. Refused admission persists neither contract nor worklist. Recorded landing (`record_landing.py`) verifies both code and external-memory target reachability and judges supplied landed endpoints rather than mutable tips. For a final series recording (`checkpoint=False`), once validator (`hard_refusal is None`), dual reachability, and independent chain proof pass, a debt-only verdict (`STALE_AT_LANDING` and/or verifiable `DEPENDENTS_STALE`) is staged atomically in fsynced `<contract_dir>/.ar-sidecars/post-landing-debt.json` (with `os.lstat` ENOENT-only legacy fallback, write migration, verified `prePrGate`, and `repairRoute`) before `landing_record.py` publishes `integration_status="completed"` (while clean final landings run legacy-first `clear_post_landing_debt` and clear `contract.stale_entries`); `checkpoint=True` acknowledges a standing master's partial landing in `.ar-sidecars/partial-landings.json` before contract publication without closing it, and `unrecorded_landing_refusal` enforces `landing-unrecorded` across `start.py`, `sync.py` (pre- and post-fetch), and `integrate.py`. Pre-merge `worktree_integrate`, leaf `worktree_record_landing`, validator errors, `UNVERIFIABLE_AT_LANDING`, `RUN_INCOMPLETE`, mixed findings, and chain failures all remain hard refusals. Series cleanup names the recording route for an already-landed master; leaf cleanup retains integration guidance. Git object/ancestry unreadability is a named refusal, never absence. On final series landings (`integration_gate.py` outside `worktree_checkpoint_landing`) and recorded series landings (`record_landing.py`), the `LandingGateRequest` carries `master_end=True` and `document_base=master_document_base(...)` (checkpoints pass `master_end=False` and `document_base=None`) so master-end dependent-document staleness judges only this master's own debt. Both `integration_gate.py` (`checkpoint=(operation == "worktree_checkpoint_landing")` via `_series_chain_refusal`) and `record_landing.py` (`checkpoint=checkpoint` via `_master_chain_or_conversion_refusal`) thread explicit `checkpoint: bool` into `landed_chain_refusal` independently of `require_all`.

[quality/master_full_check.py](quality/master_full_check.py.md) and [quality/master_full_check_attestation.py](quality/master_full_check_attestation.py.md) own the pure read-only standalone `pull-request` pre-PR preview (`pre_pr_master_preview`, routed from [integrate.py](integrate.py.md) before `integration_targets` for `dry_run=True` only, separating `final` vs `checkpoint` intents and enforcing `MIK-R09` with explicit `checkpoint=(pair.release_intent == "checkpoint")` into `landed_chain_refusal` + optional `masterFullCheck` attestation), the local closed-series toggle gate (`local_series_master_full_check_gate`), isolated-clone Dagger full-mode attestation production with certifying manifest retention under `outside_scratch.root/master-full-check/` (`produce_master_full_check`), and read-only pre-push verification (`verify_master_push_target`). [args.py](args.py.md) adds `landing_workflow: str | None = None` to `WorktreeArgs`.

## Invariants And Boundaries

The worktree argument contract carries accepted inputs to synchronous closeout and integration. Direct landing owns its own exact-generation journal controls.

Removed disabled-memory semantics are not a current code-only delivery option. Closeout, integration, checkpoint, record landing, sync, pause and finalization have explicit opt-out refusals; start distinguishes removed requests and existing-contract observation. A local non-external shortcut in an observational helper does not override those route admissions. Abandon remains the discard route and can reclaim carried memory branches/worktrees regardless of the old contract mode; that exception grants no conversion or normal delivery authority.

Closeout approval is a mutation-attempt claim, not a promise to remain reusable until success. Fresh claiming follows reversible admission and precedes code publication. Durable recovery can resume a recorded claim and proven commits; it must not replay completed irreversible work. A crash or failure after claim does not imply a fresh reusable approval. The inherited rejection of late success-only consumption and timer-reopened claims remains design intent. Integration's local handover consumer is a cross-lifecycle enclosure guard; these inspected functions do not claim that gate. The historical unresolved spend policy needs an enclosure-addressable key and must account for legitimate re-integration. No whole-call-path non-consumption conclusion follows from this local observation.

Converted memory is recognized by `knowledge/layout.json`. Closeout preflight and preview share the candidate verdict; exact memory publication independently validates/gates fresh, unchanged and recovered outputs. Unconverted closeout and record landing refuse through the central legacy-format boundary regardless of converted memory elsewhere. Leaf integration consults the lock only when neither landed memory nor its landing line is converted; series/checkpoint landing asks the landing gate against current code/memory sources. Record landing probes the source line and recorded base first; converted lines require a named readable memory output. A converted leaf pair requires its recorded memory base; landed parents do not replace a missing base. When the judged memory commit equals or descends from the recorded completed-closeout memory commit, history closed in that recorded commit's parents stays frozen while additions remain checked. Outside that ancestry nothing is frozen; unreadable recorded objects/ancestry refuse judgment.

Converted onboarding traces replace Update History/lastVerified metadata. Affected card and nearest-route subjects carry exact candidate code blobs, counted Markdown/reference facts and current eligible row identity. References-only sidecar counting excludes mechanical fields and realizes/proves-only empty-reference changes. Ordinary updated needs a counted change and source binding; no-impact needs current unchanged-contract meaning. Winning rows retain their own file-closed provenance across attempts; sourceless rows answer only from closed files. Input/readability problems stay named, and unnecessary rows retain their subjects. The stored counted-change sentinel is not an ordinary current-row answer. L53's amended rollout rule separately credits its own measured changed card under the old producer, with no changed-card history row or future backfill. Converted refreshers stamp no lastVerified metadata.

Unconverted onboarding retains the body/history rules: changed source cards and nearest governing route bodies need meaningful review plus history, or explicit no-content/no-route-impact attestation. Ancestor overview stamping is report-only. Directly edited overviews since the memory baseline are included even when source drift predates the leaf. Only sanctioned final reference-cell coordinate changes receive the narrow generated citation exception; prose, claim, anchor, path and table-shape changes do not. Candidate-bound no-impact acceptance moves matching unchanged stale classifications to attested while preserving untraced authored content. Missing-card blocking is limited to working paths; transported committed paths remain a nonblocking unonboarded report. Route indexes use resolved storage authority.

Integration and checkpoint must publish the same admitted pair preview proved, with source-tip and contract rechecks at the protected boundary. Checkpoint never grants completion or reclamation. Cleanup requires exact carryover before retiring resources that recovery needs. Abandon without force protects dirty work and unlanded commits; explicit force is its discard exception. The root cache alone is disposable. Terminal seat closure and archival are enforced before task-folder removal (unresolved seats, failures, or missing bindings with receipts block deletion), alongside terminal archive proof and destructive target capabilities.

Unconverted ordinary memory inputs refuse even in a repository that has never converted. A series preview judges format before publication authority; a converted landed candidate on an unconverted line reaches its own validator instead of being classified from the prior tip. Named unreadable probes remain errors, never format facts. The source line either crosses from a converted source or follows first conversion; ordinary and certified prepared closeout keep their separate gate/preflight and transaction owners. Legacy refusal persists no blocked contract.

## Historical And Verification Limits

This is a source-adjudicated narrative for the specified checkout, not a test run, delivery receipt, certification, or acceptance verdict. The complete input card was read in five bounded chunks and its supplied SHA256 matched. Original numbered references, targets, route/status/coverage metadata and excluded tables remain parent-owned. Historical assertions below retain their meaning without treating old measurements as current proof.

EFA L1/L3/L4/L16/L17 and L23/R39/R43 describe earlier wrapper-discovery, interpreter selection, staged-index quality, citation-before-suite and targeted-leaf/full-master delivery. The enduring intent is fail-closed configured acceptance, correct checkout identity, created/deleted-file scope, linked-worktree refusal before index reset, conflict refusal before destructive staging, exact candidate/source revalidation and separate diagnostic altitude. The old flattened module paths, optional-wrapper delivery behavior, leave-staged refusal account and automatic gate ordering are not a description of today's normal coordinator. The named historical staging and approval replay-window suites were removed according to the inherited account; their historical outcomes are not renewed here. The old decoy-selector, remote-timeout and same-second/index tests are likewise historical cited protections, not executed evidence.

Explicit quality tooling retains configured repository-profile authority rather than wrapper presence. The inspected strict reader declares schema 3.1, candidate/profile/plan/selection/adapter identities, dependency inventory and runtime-authority digest; schema-1/2 descriptions are migration history. The inherited certification contracts require the exact frozen lane and candidate, complete terminal catalogs including red/interrupted results, physical original/publication readback and no green promotion of omitted or uncertified terminals. Zero-start reuse must bind supplied originals and actual generation bytes; journal selection, not a historical scan, selects authority. Pruning preserves exact gate-record and selected-generation pins; publication reads remain confined.

The inherited Dagger execution account distinguishes executed pass/fail/skipped handles, complete same-gate outcomes and zero-start later gates; observed empty output from unavailable streams; exact bounded bytes from producer file handles; and execution handles from evidence handles. Green rails require required observed evidence. Stable relative locators and separate dashboard publication names do not replace bytes. Retained bytes/files survive until profile publication, base64 preserves arbitrary tails, required files are checked on the actual report branch, and octet-stream capture declarations bound transport. Playwright browser JSON, provider pytest phase reports, two teardown checkpoints and their identities, and the separate Vitest suite-result writer remain named producer obligations; the `.dagger/` realization was not re-adjudicated here.

The inherited host Dagger authority is a connection-only existing runner/store declaration with immutable admission, exact consumer registration, PID-safe ownership, transition barriers, crash reconciliation and exact-owner release. Neutral kernel file locking does not replace checkout durable-store guards. Diagnostic real-Codex execution is optional, one replication and non-certifying; final Gate-4 execution requires two fresh no-retry repetitions, exact green Gate-1..3 plan identity and fresh clients/processes, with abort teardown and no pass for unpublished slots. Neither controller may retire another operation's runner/store. These remain retained policy/intent, not newly established execution outcomes.

The earlier selected-closeout/default-continuation accounts are historical. Current build_default_worktree_services installs neither PreparedCloseoutContinuation nor PreparedMemoryCertificationAdapter. Surviving memory-quality, citation, certification rails, knowledge gate/validation/crossing/worklist and leaf archive ports retain their separate ownership and missing-port refusals; wiring or retained helper presence proves no finalization, telemetry or acceptance.

Historical DAG sequential-lane ownership, queue claim/consume rows and queue task-authoring veto were superseded by IAS/CLIVE contract activation and root-journal operation evidence. Graph-less `atomic-sequential` expresses atomic master shape, not dependency serialization. Old ledger commits and tracked-table prefix/order validation were superseded by substantive attributed memory output and disposable cache rebuilding. LCA-L11's removed ledger-history dimension has an explicitly named historical cost whose detailed old witness is outside this adjudication; it is not silently assumed harmless. The five-producer/zero-untrailered census at `5bb124d4`, L32 five-in/five-out filename measurement, L29/L30 premature-done incident, unconverted byte-identical delivery comparison, and R12/R13/R14 commit-specific delivery claims remain historical observations, not present acceptance.

Memory attribution intent remains object-bound: render the closeout message with the shared kernel `Code-Commit` trailer before object publication, never amend after proof or substitute notes. The historical producer surface includes closeout, direct landing, preparation memory output, carryover and baseline. Code legs, merge commits with two memory parents, cache/ledger legs and no-op paths have named reasons not to invent a single-code attribution. The complete current producer census was not repeated here.

> **Retained historical source account — superseded by the current route account:**
> The inherited terminal-status typing limit remains named: the application terminal projection can emit `worktree_cleanup` or `worktree_abandon` through flexible response extras outside the summary vocabulary; the old exhaustiveness file was reported to have lost its enforcing bodies. Correct retry guidance is not repaired by deleting a valid cleanup tool. That cross-route typing/test account was not freshly proved here.

KS-L47's stored-anchor reader/reuse mismatch repair belongs to memory/knowledge and application intake, not this route. Its recorded closeout/reopen/startup citation remeasurement was not a behavior change. MIK-R25 review-ref/dataset cleanup details, registered preview daily logging/detail/river records and causal directory-mtime proof, remote landing probe/environment/timeouts, activation diagnostic catalog ownership, and old removed-test receipts retain their named historical scope; their external owners were not fully re-adjudicated in this bounded source pass. A local function's lack of a guard or import is never used to claim the whole public call path lacks it.

## Retained Route And Coverage Metadata

These inherited tables are retained verbatim for navigation and custody. Their status/coverage cells are not a new lifecycle, test, or acceptance verdict.

| Field                  | Value                                      |
| ---------------------- | ------------------------------------------ |
| sourceRoute            | `mcp/src/agents_remember/worktrees/modules` |

| Source File | Onboarding | Responsibility |
| --- | --- | --- |
| `quality/certification_run.py` | [certification_run.py.md](quality/certification_run.py.md) | Actual terminal recording, selected callbacks and complete original code-prefix readback |
| `quality/certification_terminal.py` | [certification_terminal.py.md](quality/certification_terminal.py.md) | Typed publication outputs and exact planned rail catalog decoding |
| `quality/certification_reuse.py` | [certification_reuse.py.md](quality/certification_reuse.py.md) | Original-object and physical-publication validation of zero-start rows |
| `quality/execution/` | [Execution overview](quality/execution/overview.md) | Canonical suffix DTO, frozen declaration bounds and prepared sandbox manifest |

`start.py` resolves the addressed leaf and checks its canonical intent-review answer before contract construction, and checks again before enclosure creation. `pending` and `review-first` return `intent-review-open` with ask-Architect guidance; an absent answer or `go` continues existing admission. Attach applies the guard only to a planning leaf, so re-entry at a later stage is distinct from starting work. The refusal creates no worktree, branch, contract or task-stage write.

## Retained historical wording

These superseded descriptions retain their historical wording; the current account and the re-authored evidence below govern.

> - **Retained historical source account — superseded by the current route account:** Future-code identity uses system-temporary capture and complete equality.

## Evidence

- **Retained historical source account — superseded by the current route account:** Future-code identity uses system-temporary capture and complete equality.

- **Historical source-bound reference account, not an operative override:** Future-code identity uses system-temporary capture and complete equality.

- Retired at the fifth freeze d59c3493: mcp/src/agents_remember/worktrees/modules/future_code_candidate.py:79-106 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 806649b91bdce18f7b915bfbbf6727967f4e7a88. Retired means the anchor no longer stands, not that the cited subject was deleted.

- Retained reference account (no fresh execution or acceptance inferred): Record landing probes first, then asks the gate over the landed commit. Anchor: `_line_converted` `_knowledge_gate_refusal` [2]



- Retained reference account (no fresh execution or acceptance inferred): Master and checkpoint landing wait for valid, current knowledge. [3]



- Parent resolution validates the named or exact folder master and refuses a missing leaf, master or matching row; standalone completion is not an admitted fallback. [4]

- Retained reference account (no fresh execution or acceptance inferred): The folder master through the master sync's helper, with the named-master checks. [5]

- Retained reference account (no fresh execution or acceptance inferred): The placement guard on the leaf and on every master read. [6]

- Retained reference account (no fresh execution or acceptance inferred): Each unnecessary-row finding names its subject. [7]

- Retained reference account (no fresh execution or acceptance inferred): The archive result gains the hook's report; unbound or failed is reported, never raised. [8]

- Retained reference account (no fresh execution or acceptance inferred): The route's new gate over two memory sides. [9]

- Retained reference account (no fresh execution or acceptance inferred): The stored item's open state, as the live gate decides it. [10]

- Retained reference account (no fresh execution or acceptance inferred): The shared missing or unsupported sidecar refusal, called by the curator trace entry. [11]

- Retained reference account (no fresh execution or acceptance inferred): Retained historical pin identities and exact reader check. [12]

- Retained reference account (no fresh execution or acceptance inferred): Release checks the recorded ref instead of creating a deterministic pin. [13]

- Retained reference account (no fresh execution or acceptance inferred): **Custody over named history only, and the empty set as a statement.** [14]

- Retained reference account (no fresh execution or acceptance inferred): **The third observation, which a record never stores.** [15]

- Retained reference account (no fresh execution or acceptance inferred): The explicit release: a moved ref refused, an absent ref converged, and the custody measured before deletion. [16]

- Retained reference account (no fresh execution or acceptance inferred): Real release guards over refs and named custody. [19]

- Retained reference account (no fresh execution or acceptance inferred): The package is imported through the public worktree manager facade. [20]

- Retained reference account (no fresh execution or acceptance inferred): Focused worktree tests exercise the facade and operation payloads. [21]

- Historical MIK-R38 reference account, not the current R55.9 permission: the earlier tests included standalone success. Current missing-master/row cases assert refusal before any write; no test execution is inferred here. [22]

- Reclamation belongs to finalization (260831-LOCR-L31): it runs the terminal cleanup procedure and shapes a real successful reclamation through the pure report shaper, deliberately not on a dry run or a nonzero return code. A completed cleanup cell still archives its recorded terminal agents. [23]

- Retained reference account (no fresh execution or acceptance inferred): Integration lands the refs through the shared writer and stops, promising reclamation only at the task edge. [24]

- The explicit route-index builder takes code, onboarding, repository and storage authority and honors dry_run. [25]

- The exact-pair resolver, and the branch/base/ancestry proof it performs without mutation. [50]

- Retained reference account (no fresh execution or acceptance inferred): The lifecycle state carries the optional worktree phase the panels render. [26]

- Retained reference account (no fresh execution or acceptance inferred): Master-series startup compares task, repository/memory, and branch edges before protected-branch admission and carries bounded expected/observed refusal facts. [27]

- Retained reference account (no fresh execution or acceptance inferred): `GateStore.claim_approval` — the compare-and-swap this route spends approvals through, and `CONSUMED_APPROVAL_GATE_KINDS`, which stops the resulting `applied` snapshot from being reclaimed. [28]


- Retained reference account (no fresh execution or acceptance inferred): Carryover completion is actual memory ancestry. [31]


- Retained reference account (no fresh execution or acceptance inferred): Returned terminals are recorded and selected before recording/process refusal propagation. [32]

- Retained reference account (no fresh execution or acceptance inferred): Recording requires exact admission and physically verified evidence. [33]

- Retained reference account (no fresh execution or acceptance inferred): Gate-record publication bindings retain exact semantic authority and physical generation. [34]

- Retained reference account (no fresh execution or acceptance inferred): All runnable sibling rails retain observed terminal facts. [35]

- Retained reference account (no fresh execution or acceptance inferred): Executed outcomes distinguish unavailable streams and retain exact bytes/files. [36]

- Retained reference account (no fresh execution or acceptance inferred): Bound artifact metadata names actual observed producer bytes. [37]

- Retained reference account (no fresh execution or acceptance inferred): The report branch persists retained bytes and exports the authoritative payload. [38]

- Retained reference account (no fresh execution or acceptance inferred): Required files are checked on the actual publication branch. [39]

- Retained reference account (no fresh execution or acceptance inferred): Execution progress retains per-step outcomes, the gate catalog, publication bytes/file handles and environment reconstruction observations. [40]

- Retained reference account (no fresh execution or acceptance inferred): Fail-closed cleanup result.  Anchor: `cleanup_result` [42]

- Retained reference account (no fresh execution or acceptance inferred): Integration recovery requires exact authority-ref convergence and exact journaled memory-content proof. [43]

- Start helpers live below the dedicated startup package marker. [109]

- Retained reference account (no fresh execution or acceptance inferred): Selected execution recomputes canonical reuse, validates exact green retained prefix publications, and refuses Dagger starts outside code gates 1–4. [45]

- Retained reference account (no fresh execution or acceptance inferred): Retained transport membership and byte limits come from frozen producer declarations. [46]

- Retained reference account (no fresh execution or acceptance inferred): The prepared sandbox reobserves actual comparison source selection before manifest publication. [47]

- `_leaf_landing_lock` rejudges a converted landed or landing-line memory pair and falls back to `leaf_cutover_refusal` only when neither side is converted. [52]


- Record landing probes conversion first and freezes parents only for recorded closed-out output. [72]


- `integration_gate_block` and `record_landing._landing_request` supply `master_document_base(...)` as `document_base` on master-end series requests and `None` on checkpoints or leaves. [104]


- Historical unconverted-memory lock account. Current record landing probes the source line and recorded base, but admits a converted supplied memory output to its own leaf/master judgment even when those prior inputs are unconverted; otherwise the central legacy-format refusal applies. [53]

- Retained reference account (no fresh execution or acceptance inferred): The onboarding gate reads all of a leaf's history files. [54]

- Retained reference account (no fresh execution or acceptance inferred): The validator and the mandatory gate over the leaf's exact memory output. [55]

- Retained reference account (no fresh execution or acceptance inferred): Series finalization selects the master and any proven typed or correlated seat row; absent or ambiguous correlation is reported as skipped unless a parent was asserted. [58]

- Retained reference account (no fresh execution or acceptance inferred): The selected master-only or master-plus-sprint documents are previewed or published atomically after source rechecks. [59]


- Retained reference account (no fresh execution or acceptance inferred): The finalization result carries the archive step's skip for a series contract. [60]


- Fresh approval claim precedes code output, then external-memory output; journal-authorized resume uses its recorded claim. [65]



- Integration/checkpoint apply shares handover and knowledge admission before ancestry proof and preview/apply split. [69]


- Series landing uses the landing gate; leaf landing uses the precise conversion/cutover predicate. [70]


- Protected publication rereads contract/source identity, delegates exact pair ref movement, clears staged post-landing debt on clean final integration, and runs advisory `briefs/` refresh. [71]


- Carryover proves both named code and memory ancestries (using current post-checkpoint closeout commits when advancing past a checkpoint); missing carryover routes to a recovery-leaf plan. [73]


- Converted trace comparison excludes mechanical anchor fields and joins every leaf history attempt. [76]

- Finalization resolves targets before cleanup and reports cleanup/task-publication failures separately. [77]

- Master folders are retained through the archive owner's series skip. [78]

- Admitted terminal transactions reread archive authority and run `prepare_terminal_group` (folder preview, seat archival/blocking, and move-out) before destructive outputs. [79]

- Abandon authority includes carried memory resources even under the removed mode. [80]

- Bootstrap apply preflight and journal/contract publication use the same per-master exclusion owner. [81]

- Explicit quality admission uses a configured profile; strict publication reader declares schema 3.1. [82]

- References-only counted changes. [83]

- Typed current-row answers and own closed provenance. [84]

- Source-bound item construction and stored predicate. [85]

- **Retained historical source account — superseded by the current route account:** Fresh approval claim precedes code output, then external-memory output; journal-authorized resume uses its recorded claim. [65]

> Retained historical source account — superseded by the current route account: Carryover proves both named code and memory ancestries; missing carryover routes to a recovery-leaf plan. [73]


- Private candidate capture preserves index-time evidence and explicitly limits conversion-rule rereads. Existing historical descriptions retain their own source extent; the moved helper and shared entry are the current owners. [75]


- **Retained historical source account — superseded by the current route account:** Converted trace comparison excludes mechanical anchor fields and joins every leaf history attempt. [76]

- **Retained historical source account — superseded by the current route account:** Finalization resolves targets before cleanup and reports cleanup/task-publication failures separately. [77]

- **Retained historical source account — superseded by the current route account:** Master folders are retained through the archive owner's series skip. [78]

- **Retained historical source account — superseded by the current route account:** Abandon authority includes carried memory resources even under the removed mode. [80]

- **Retained historical source account — superseded by the current route account:** Bootstrap apply preflight and journal/contract publication use the same per-master exclusion owner. [81]

- **Retained historical source account — superseded by the current route account:** Explicit quality admission uses a configured profile; strict publication reader declares schema 3.1. [82]


- **Historical source-bound reference account, not an operative override:** Retained reference account (no fresh execution or acceptance inferred): Final memory staging removes and excludes the cache. [30]


- **Historical source-bound reference account, not an operative override:** Retained reference account (no fresh execution or acceptance inferred): The frozen strict future-code route identity, and the capture that derives it without touching the real index. [48]

- **Historical source-bound reference account, not an operative override:** Retained reference account (no fresh execution or acceptance inferred): Currentness is exact equality of the whole bound route identity. [49]

- **Historical source-bound reference account, not an operative override:** Retained reference account (no fresh execution or acceptance inferred): The index made exactly one tree. [57]

- **Historical source-bound reference account, not an operative override:** Retained reference account (no fresh execution or acceptance inferred): One Git command runs against a private index file; a failure keeps its name. [61]


- **Historical source-bound reference account, not an operative override:** Retained reference account (no fresh execution or acceptance inferred): Staging writes a private index file when asked; otherwise the worktree's own index. [62]


- Start/attach share native task-fact publication, preserving attach stage and making exact retries no-ops. [87]

- Master-series activation validates task-stage publication before bootstrap mutation and publishes stage only for an admitted contract. [88]

- Counted native change sets have their own relocated NUL parser and changed-path observation hook. [89]

- A capture observer runs only after an unchanged post-capture baseline is established. [90]

- Abandon publishes contract/task/parent facts with explicit restoration of those publication inputs. [91]

- start_result and attach_result place canonical intent-review checks before their admitted create/re-entry paths, with planning-only attach behavior and a second pre-create guard. [92]


- External closeout reads the review before closing history, closes before derived refresh and calls the closing's restore operation if refresh fails. [96]


- Retained reference account (no fresh execution or acceptance inferred): Closeout public execution boundary. [41]
- Retained reference account (no fresh execution or acceptance inferred): The preview answers the refused preview for a leaf the gate refuses. [56]

- Ordinary converted closeout closes its history file and validates and gates the exact memory output. A failure before memory publication returns restores the preparations still holding the bytes closeout wrote. [1]
- External closeout selects the substantive memory output and refreshes the cache afterwards. [29]
- A fresh leaf closeout checks the cutover lock if its memory is unconverted. Recovery of an already recorded memory output takes the recovery path first. [51]

- The packet-owned landing and terminal routes preserve domain predicates, check order and refusal-before-write while returning recognized task-state failures as state/code/sentence answers. Dry abandon, cleanup and refused closeout agree with the blocked real call rather than promising success; recognized CloseoutQueueError retains its original code. Cleanup's archive-ready/non-rejudgment branch is now factored through _cleanup_terminal_branch, not a new cleanup permission or force override. Integration distinguishes unfinished checkpoint from completed master. Record landing's conversion next step consumes one central probe-made case: exact merge-memory arguments for a converted line, actual first-conversion argv plus shlex.join display for never-converted input, none for unknown. Unrecognized caller/I/O/internal errors remain fail-closed exceptions, and this presentation changes neither sync nor publication authority. [86]

- Closeout asks the converted candidate gate before publication, then rereads authority/candidate inside the publication owner. [64]

- Fresh leaf closeout checks unconverted-memory cutover, closes owner history, commits or reuses the admitted memory output, and refreshes the cache. Converted recovery separately gates an already recorded output. [66]
- The validator and mandatory gate judge the exact converted memory output, including recovered output. [67]
- Memory publication rechecks the admitted tip and judged tree. A failure before publication returns restores its owned preparations where their bytes still match. Proof of the published commit runs afterwards. [68]

- The terminal keep owner copies exact leaf call lines to the master report ahead of log removal. [99]

- Before capturing the exact memory tree, the memory leg prepares the cache and brief ignore lines. A newly committed closeout reports an advisory if the derived brief refresh returns a problem. [100]

- `commit_check_process` owns the shared bounded hook run, log and escaped-holder cleanup for landings and continued sync commits. [101]

- The landing check prepares and cleans up lockfile-matched `dashboard/node_modules` borrowing pre-spawn and delegates its hook run to `commit_check_process`. [102]
- Pre-spawn `dashboard/node_modules` borrowing requires primary directory presence, byte-identical `dashboard/package-lock.json`, and gitignored candidate target, refusing as `unrunnable` otherwise. [103]


- `finalize._readiness` routes PR-landed standalone masters through `standalone_master_status` and `pr_landed_standalone_blockers`, and `record_landing_result` refuses abandoned contracts with `contract-abandoned` before OID canonicalization and `already-recorded` checks. [106]


- Retained reference account (no fresh execution or acceptance inferred): The registered proof preserves startup/Git state and checks the call records. [63]

- The isolation recovery takes back only the gate entry its own run provably created. [107]
- A stash entry is dropped by its commit under a per-repository lock, never by a moved position. [108]
