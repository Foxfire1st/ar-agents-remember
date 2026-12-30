# Integration Authority, Publication And Recovery

## Governing Overview
[worktrees overview](../overview.md)

## Purpose

This route owns task-derived branch authority, exact code and external-memory landing, direct-landing journal recovery and terminal enclosure evidence. The admitted candidate, the actual Git output and the protected-ref update each have their own evidence owner.

The public integration route calls the landing implementation in process. Direct landings retain a journal generation for their accepted input and recovery. Older closeout and integration journal rows remain readable for audit.

The governing route is [worktrees](../overview.md). Original route/status/coverage metadata and reference identities remain parent-owned.

## Hot Path Summary

Direct landing can append a no-pass sentence to its success result. It takes that fact from the latest closed owner history in the verified memory commit, after the publication decision.

Configured admission binds a contract to the configured coordination root, canonical task artifact and contract path, code repository, separate external-memory repository, and candidate ownership. Candidate Git-identity checks may be delegated through `require_candidate_identity=False`; this does not disable the remaining configured repository, task, group or separation checks. The removed disabled-memory mode has a narrowly explicit allowance for observational/retirement routes; normal integration refuses it rather than landing code without memory.

Normal integration validates completed, approved closeout and the recorded code/memory-content pair. A leaf must have the expected branches checked out, exact recorded HEADs and substantive cleanliness; memory cleanliness excludes root `memory.md`. A series proves its named branch tips instead. Integration checks live source ancestry and transitive lineage. A source outside the candidate ancestry routes to a refusal or the explicit replay-resolution handoff; the operator guidance calls for `worktree_sync`, resolution of retained code/memory conflicts, targeted test utility execution after code resolutions, and a new closeout before retrying.

The handover seam evaluates cross-lifecycle `master-handover-approval` records addressed exactly to the task or parent task. A matching open or policy-invalid gate blocks apply. With no matching gate, the existing approval channel remains authoritative; unrelated open gates produce a spelling/address warning rather than blocking another master. Dry run reports the same gate verdict without enforcing or persisting that seam mutation.

Integration also checks converted knowledge. Series and checkpoint landings call the landing knowledge gate for the selected memory commit and source base; the local leaf helper rejudges the exact closeout CODE/MEMORY commit pair against the parent memory tip when either landed/source memory is converted, without persisting a worklist. A missing parent memory tip or unreadable paired input refuses; nonconverted sides fall through to the cutover boundary, and no memory output requires no memory landing judgment. This is distinct from automatically running a complete code-quality suite, selected Dagger certification, curator coherence or independent review. The older statement that integration has no quality-related reference is too broad for this checkout.

`integration_ref_transaction.py` admits exactly two outputs: code and memory-content commits. Before movement it proves target ownership, unchanged source tips, fast-forward ancestry, accepted output authority and target-checkout cleanliness. For each code or external-memory side whose protected ref advances, preparation accepts a matching tree-bound Commit-Check-Pass fact or checks that exact candidate tree. A side already at its candidate does not rerun this admission. Movement performs code CAS followed by memory CAS, then refreshes owned checkouts. It is not an indivisible transaction across two Git repositories: a memory CAS race can occur after code has landed, and the refusal explicitly preserves that partial output as recovery evidence. No ledger commit or cached ledger row authorizes this transaction.

An unfinished atomic master uses checkpoint landing. It captures its own committed refs rather than requiring completed closeout cells, rechecks its mandatory captured candidate before publication, refuses an already `Completed` master, records `checkpointed`, and retires nothing. Final series landing additionally requires the master to be `Completed` and every canonical leaf to have landed.

The landing implementation records the integration fact and leaves reclamation to `lifecycle_finalize_task`. The application wrapper separately attaches a receipt/observation and may automatically complete execution seats under retirement configuration. Thus “stops there” describes the landing owner's reclamation boundary, not the absence of every application-level post-landing effect.

## Construction And Ownership

Direct code intent/proof resolves the checkout actually holding the series work branch. Create and interrupted memory convergence retain one accepted generation; ordinary integration preserves dirty-checkout refusal and additionally names the active direct leaf when present.

`integration_branch_authority.py` derives protected default, sprint-super and atomic-integration surfaces from repository identity and canonical task topology. It prevents ordinary workbench writes or retirement from treating those protected surfaces as ordinary branches, exposes `standalone_master_status` to prove when no sprint commands a series master, and admits pull-request-landed standalone masters to `worktree_cleanup` before `Completed` when their shared readiness blockers are empty. `standalone_pr_landing.py` owns that shared PR-landed standalone master boundary (`PR_STRATEGY`, `CONTRACT_ABANDONED_CODE`, `is_pr_landed_standalone_candidate`, `pr_landed_standalone_blockers`, and `abandoned_contract_reason`) across `finalize.py`, `integration_branch_authority.py`, and `record_landing.py`. Nested subpackage `landing_debt/` (`__init__.py`, `format.py`, `sidecar.py`, `unrecorded.py`) owns rule-grouped non-silent refusal formatting (`format_landing_refusal`, `bound_unstructured_refusal`, `rule_totals_dict`, `stale_entries_answer`), crash-safe atomic sidecars under `<contract_dir>/.ar-sidecars/` via `kernel/coordination_context/contract_sidecars.py` (`.ar-sidecars/post-landing-debt.json` with legacy-first clear, `.ar-sidecars/pre-pr-attestation.json` verification, bounded `.ar-sidecars/partial-landings.json` acks, `os.lstat` ENOENT-only legacy fallback, and commit-matched `post_landing_debt_for_retirement`), and final-vs-standing master `landing-unrecorded` enforcement (`unrecorded_landing_refusal`, `is_master_final_completed`). A completed atomic task retains ownership of its canonical branch name until archival, even when cleanup deletes the ref. `atomic_series_landing.py` checks current canonical series collisions without persisting a blocker; an exact declared parent whose owned targets equal the leaf's landing targets is the intended exception. Present unreadable, nonregular or noncanonical series authority refuses rather than being ignored.

Preview parent admission is narrow. `require_parent_series` reloads an existing artifact. Only explicit dry run may use a supplied exact-path preview parent when the canonical path neither exists nor is a symlink; the same series identity predicate still applies. Organizational direct-super work retains its separate topology route. This is not a general missing-parent loader or durable-publication bypass.

Lifecycle location owns locator/manifest/journal addressing and publication. Binding owns pure canonical identities, serialization and digest construction. The store strictly reads schema 3.0, checks canonical operation-kind filenames, distinguishes absence from unreadable or malformed state, and serializes its own observations and mutations with `exclusive_access`. Record revisions advance exactly once; meaningful revisions advance only for meaningful changes. Candidate identity, task intent, input, generation, integration authority and other accepted envelope fields are immutable, with separate monotonic/fill-only checks for mutation, certification, publication, preparation, cancellation and termination evidence.

Generation recovery, controls and observation have separate owners below `lifecycle/`. A matching direct fingerprint observes its generation. An admitted direct recovery keeps that generation and its mutation evidence. Status projects historical closeout and integration rows for audit, without controls or next-step guidance. An addressed control request returns a typed refusal naming the corresponding synchronous tool.

Closeout admission owns candidate and plan normalization. The synchronous closeout tool proves current authority against its contract and returns the state reached and its actual paired commit outputs. The queue is a readiness projection. Historical door evidence remains readable through its own classifiers.

Door reading has a specific observation limit: `read_published_door` returns absence for unreadable, malformed or invalid journal contents, and `live_closeout_door` can fall back to that reader when located-store observation fails. This local behavior does not prove that a complete mutation path accepts invalid authority. The initial-door recovery classifier separately requires developer decision for a canonical closeout record lacking create-time door intent, except its explicit legacy-migration case; it does not synthesize normal recovery intent.

Selected closeout certification publishes/readbacks objects and selects them through operation CAS. Frozen run, authorities, admission, recovery and terminal references belong to the selected operation; a latest report, result payload or another generation is not a substitute. An unchanged selected red terminal requires an explicit corrective successor. `integration_quality_checkout.py` retains the detached exact-commit checkout owner, and `certification.py` retains frozen-run integration certification machinery; their existence is not evidence that the current public integration route automatically executes them.

Retained preparation models and selection separate private output identity from published mutation authority. Default services no longer expose a prepared-memory producer or continuation. Core finalization independently validates exact green Gates 1–5 and current memory/pair/task/journal authority; the removed prepared finalization caller supplies no production publication. Ordinary closeout retains exact candidate, approval, invariant gate and code-then-memory publication through its transaction owners.

Direct landing retains accepted input and journals memory mutation before proving its actual output. A proven commit or retained recovery commit is reused; an accepted clean memory snapshot may reuse the existing memory HEAD without manufacturing attribution or a cache-maintenance commit. Changed memory content receives the shared `Code-Commit:` trailer at object creation. The disposable mutation snapshot excludes root `memory.md` from status and from isolated head/index/candidate trees. Direct publication stages the exact judged tree and confirms the admitted state around publication; it does not merely trust whatever the live index contains. Cache refresh follows output proof and is informational. A new direct memory commit also refreshes the file briefs using the operation's paired code commit. The returned result carries `briefsProblem` if the derived refresh encountered a problem. A provably unpublished refusal cancels/restores its preparations so a new request can judge current state; an irreversible or ambiguous output retains same-generation recovery or developer decision.

Completed-integration reopening is an ancestry decision over newly produced legs: differing code or memory output reopens only when it is not already on the recorded source branch. Exact source-head admission belongs to `modules/closeout_source_heads.py`: permitted heads include the recorded base and, for completed or checkpointed integration, that contract's recorded landed head. Unrelated source movement still refuses. The older settings-only description should not be used as the complete current reopen predicate.

Terminal evidence reading and archive publication have separate owners. The reader accepts owned enclosure artifacts, checks operation-kind filenames and archivable records, and bounds archived entries to 1,024 files and 64 MiB. It requires the exact terminal status, valid cleanup disposition and resolved mutation or publication evidence.

Finalization resolves task targets and unresolved-work blockers, performs or verifies cleanup, and only then reconciles task documents. Cleanup refusal leaves documents unchanged. Successful reconciliation completes the bound leaf and its immediate parent row; it does not infer that the parent master is completed. Series finalization has explicit master/sprint target machinery. Terminal atomic-series activation release precedes root-task archival in that finalization flow; release failure blocks archival and preserves the canonical identity needed to retry.

The nested subpackage `sync_debt/` ([sync_debt/stale_entries.py](sync_debt/stale_entries.py.md)) owns atomic no-symlink persistence of sync-staled `RLZ-*`/`PRF-*` debt in `<contract_dir>/.ar-sidecars/sync-stale-entries.json` (via `contract_sidecars.py`, with `os.lstat` ENOENT-only legacy fallback, crash-safe legacy migration, and preservation of unresolved debt across `already-current` syncs) and ancestry-bound `stale_entry_paths_for_leaf` union across leaf and parent-master sidecars for follow-up leaf worklists. [landing_debt/sidecar.py](landing_debt/sidecar.py.md) additionally recognizes verified outside-scratch `ar-master-full-check-attestation/v1` `final` attestations (requiring `mode == "full"` and verified retained manifests when `masterFullCheck` is enabled) in `verify_pre_pr_attestation`.

## Invariants And Boundaries

- Configured/native host roots do not authorize replacement topology, shared code/memory repository identity, protected-ref shortcuts or weakened canonical task identity. The inherited native Paseo launch/replay and independent model/effort/tier validation account belongs to its launch owners; this route's configured authority proves repository/task roots, not every host launch predicate.
- Accepted Git inputs, selected certification references and proven outputs retain their own owners. Queue projection, consumer cache, task status and attached observations cannot substitute for those facts. Read-only observation and authoritative mutation remain different responsibilities.
- Memory-domain content observations exclude root `memory.md`; non-cache content changes or conflicts remain substantive. Disposable snapshots preserve index modification time through `copy_git_index`, which reads bytes and timestamp from the same open file before restoring the timestamp on the copy. This preserves Git's racily-clean content check for same-size rewrites.
- Code and memory-content are the landing outputs. Source ancestry, live ref identity, substantive cleanliness and CAS determine publication; no current ledger shape, prefix, header or per-row cache validation is an admission rule here.
- A final landing, a checkpoint and terminal reclamation report different facts. Checkpoint cannot downgrade a completed master; it leaves the master open. Finalization refusal must not be represented as completed reclamation.
- Series cleanup requires the master's own document to be `Completed`, except for a pull-request-landed standalone master (`sprint_ref is None`, `integration_strategy == "pr"`, `integration_status == "completed"`, `closeout_status != "completed"`) whose `pr_landed_standalone_blockers` list is empty; sprint-commanded masters, locally integrated series, checkpoints, and abandoned masters keep the `Completed` requirement. Abandon accepts `Completed` or `abandoned`, but refuses an abandoned master whose integration status is completed or checkpointed: work already taken upstream cannot honestly be abandoned as a whole. The intended route is to abandon never-integrated rows and complete the master. Abandoned masters are not final-series closeout candidates.
- The organizational completion module still defines plan, preparation, publication and published-proof functions. A source-wide name search found their definitions without other source callers; retained `publication.organizationalCompletion` is still classified by `integration_operation_decision.py`. This supports a retained-evidence boundary, not deletion of those definitions or a fresh inference from every landed leaf.
- Inherited master-completion intent requires a reviewer report to exist without reading, parsing, hashing or grading it, plus a recorded approval carrying approver role/altitude and tentative/final authority; orchestrator approval is tentative and developer sprint handover is final. These are preserved design obligations, not established guards from this source adjudication. The sweeping historical claim that master completion is nowhere reachable must be narrowed because current series finalization has explicit master-document machinery.
- The inherited acceptance boundary assigns certifying evidence to the selected Dagger graph and existing lifecycle owners and rejects a host-quality fallback. This review provides no execution evidence, installed-runtime verdict or candidate acceptance.

## Historical And Verification Limits

All card prose was read in two bounded chunks, and the card's actual SHA256 matched the supplied parent digest. The checkout HEAD matched `8d2e754789e30f0d3be10fdd33f83cf6fe367141`. This proposal used source reads and source-name searches only; it ran no tests, product imports, product tools, network operations or mutations. Original reference keys/targets, sidecars and excluded metadata remain the parent Curator's preservation responsibility.

The card's 260821-CLIVE-L1/L2 and final door-to-journal accounts preserve the separation of admission, accepted candidate identity, mutation proof, crash projection and worker termination. Their repository-wide lifecycle lease, short task CAS, stable external operation lease and total-observation claims are historical architecture assertions whose complete earlier witnesses were not reopened here. Present store/locator locks do not re-establish that older whole-call serialization contract. Conversely, their removal does not prove an absence of all locking: the current operation store explicitly uses its own authority lock.

The IAS frozen activation account says activation and sync shared protected-source serialization, with remote fetch before authority and local tips/pins/finalization under it. Current activation still records reconciling, syncs, rereads the contract/source pair and publishes active only when both bases are current; terminal release remains exact and preserves a different selection. However, current sync explicitly says no lock is held across the call. Older activation docstrings still mention repository integration authority. The inherited whole-transaction serialization promise therefore remains a named historical limit, not a proven current guarantee or a conclusion that every surrounding caller lacks a guard.

The closeout-door cut attributed to `fad9808e` and de-entanglement cuts attributed to `a583beb8`, `1a0919c1`, `6982c6a7`, `173bb01e`, `0b63d6fc`, `be517eec` and `deb032fb` were not historically replayed. The present tree supports absence of the named legacy package and removed integration-quality/claim-transfer/publication-fence/organizational-completion-integration files, and presence of the relocated memory-quality/private-preparation owners. Door evidence, operation record decoding and locator publication survive. BUG-R15 removes the detached worker package and ordinary operation launcher. The old accepted concurrent-task-write loss and the eight-importer closeout-input support hub remain historical limits whose old witnesses were not examined; they are not measured current outcomes.

260824-PDLS preserves the intent that collision classification, topology repair, archive proof and direct-landing execution have named owners without creating a second authority or permanent compatibility reader. CCR-R18@v1 / 260831-CCR-L18 recorded the earlier worker-exit archive boundary. The current archive evaluator checks terminal state, retry disposition, and resolved mutation and publication evidence. CCR-R12@v5's prepared-pair/ref-safety boundary remains relevant, but its broad absence-of-quality language is limited by the current converted-knowledge predicate.

260831-LOCR-L29/L30/L31's unreachable-finalization incident explains why landing and reclamation were separated. Its report about task documents remaining planning/inProgress is historical incident evidence, not a reproduced current failure. LOCR-L30/L34 checkpoint admission and candidate revalidation remain visible; L36's reconciled-memory distinction and 260913-LCA-L11's route-specific `LandingAdmission` survive as historical design context. Current checkpoint capture calls `series_memory_closeout`. The former exact ledger mapping, preserved ledger prefix/shape, per-row truth, source-blob/header promises and the developer ruling dated 2026-09-14T08:15+02:00 belong to the superseded ledger account. None becomes a current cache-admission rule by being retained here.

260918-TSIP-L6/T34 preserves the absent-default-branch condition boundary: `BranchAuthorityUnavailable` represents missing authority, while malformed authority or an unresolved recorded target remains a different refusal. The old measured application repair and authority-test claims were not rerun. 260928-MIK-L37 / INV-656CYW's timestamp-preserving index snapshot has a current source witness; its original acceptance evidence is not renewed by reading that implementation.

Inherited native Paseo launch/replay/model/effort/tier claims, L5 archive acceptance, full-suite delivery claims, zero-test-reference claims, historical caller/importer counts and the intended reviewer-report/approval scheme are not fresh acceptance. Historical commit witnesses and sidecar evidence were not reopened. No new invariant, repair, lifecycle decision or publication record is proposed.

## Retained Route And Coverage Metadata

These inherited tables are retained verbatim for navigation and custody. Their status/coverage cells are not a new lifecycle, test, or acceptance verdict.

| Field | Value |
| --- | --- |
| sourceRoute | `mcp/src/agents_remember/worktrees/integration` |

## Evidence

- The direct-landing success response carries an optional review note after publication proof. [33]

- Retained reference account (no fresh execution or acceptance inferred): Exact integration selection and original-publication readback precede suffix execution. [1]
- Retained reference account (no fresh execution or acceptance inferred): Completed organizational proof binds original selected references through the operation owner. [2]
> Retained earlier citation wording: - Retained reference account (no fresh execution or acceptance inferred): Locator-manifest-journal authority and all publication I/O/state transitions. [3]
- Retained reference account (no fresh execution or acceptance inferred): Pure immutable binding, canonical serialization, digests, and bounded conflict evidence. [4]
- Retained reference account (no fresh execution or acceptance inferred): Task-addressed controls consume the central action vocabulary, exact admitted command, current generation and legal-action evidence under the lifecycle lease. [5]

- Direct projections derive current controls and recovery facts. Older closeout and integration projections preserve their saved outcome and state for audit. [7]

- Retained reference account (no fresh execution or acceptance inferred): The landing output carrier has only code and memory-content commits. [8]

- Retained reference account (no fresh execution or acceptance inferred): Only actual memory ancestry determines this integration proof. [9]

> - Retained reference account (no fresh execution or acceptance inferred): Direct memory writes exclude the consumer cache. [10] [11]

- Retained reference account (no fresh execution or acceptance inferred): The disposable snapshot copies the index with its time. [12]

> - Retained reference account (no fresh execution or acceptance inferred): Current imported source owns this scoped route boundary. [13] [14]

- Configured authority returns checked roots while preserving task/repository separation and optional candidate checks. [15]
- Preview parent admission requires explicit dry run, an absent nonsymlink path and the same series identity proof. [16]



- Public integration evaluates handover and converted knowledge before ancestry preview/apply. [17]




- Landing admits two outputs and performs ordered CAS, retaining partial code landing on memory race. Anchor: `IntegratedCommits` `prepare_integration_ref_move` `merge_integrated_commits` [18]


- Checkpoint publication requires the captured candidate and revalidates it against live capture. [19]

- The canonical lifecycle journal validates schema 3.0 and the operation kind for its path. Its authority lock serializes record transitions, which preserve the generation identity and durable input. [20]

- Ordinary closeout and integration run in their tools. Direct landings keep generation-bound journal controls. [21]

- Default services bind the current memory/gate ports without a prepared producer or continuation; separately, explicit core finalization authority requires exact green Gates 1–5 and current Gate-5 memory inputs. These contracts do not make certification an ordinary closeout prerequisite. [22]

- Memory cache exclusion occurs in isolated tree capture; direct publication stages the exact judged tree. [23]

- Index copy obtains bytes and timestamp from one open file and restores the timestamp. [24]

- Terminal enclosure evidence checks the exact stored disposition and preserved ownership. [25]

> Retained earlier citation wording: - Landing and finalization have separate reclamation/task-publication owners; application integration has configurable seat effects. [26]

- Sync explicitly permits conflict resolution between calls without a lock held across the call. [27]

- The internal leaf-enclosure adapter starts this build in a child process, passes the backend-held repository roots, and accepts only a successful JSON reply. [14]

- Configured-contract mutation authority rereads the canonical contract, re-proves configured repository identity, and requires its matching lifecycle location before returning current authority. [13]

- Direct memory writes exclude the consumer cache. [10]

- Direct memory writes exclude the consumer cache. [11]



- Landing and finalization have separate reclamation/task-publication owners; application integration has configurable seat effects. [26]



- Locator-manifest-journal authority and all publication I/O/state transitions. [3]


- Reopen projection uses changed-output ancestry; exact source-head admission also accepts recorded checkpoint landings. [28]


- Retained reference account (no fresh execution or acceptance inferred): Direct landing recovery. [6]

- The direct route records its normal publication result and then refreshes file briefs only for a newly made memory commit. [34]


- `standalone_pr_landing.py` centralizes PR-landed standalone master eligibility, readiness blockers, strict hex OID canonicalization (`canonicalize_commit_oid`), and `contract-abandoned` refusal; `landing_debt/landing_policy.py` owns the pure zero-IO A1–A5 decision core, and `integration_branch_authority.py` admits PR-landed standalone masters on `worktree_cleanup` before `Completed` while unconditionally refusing `worktree_abandon` on landed series and completed leaves. [35]
