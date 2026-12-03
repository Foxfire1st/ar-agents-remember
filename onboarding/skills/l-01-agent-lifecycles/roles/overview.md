# Lifecycle Role Sources

## Purpose

This area owns the canonical instruction file for each lifecycle role: the seat's responsibility, assignment, permitted work, refusals, communication and durable handoff. Its governing source overview is the parent `skills/l-01-agent-lifecycles` route. The native launcher exposes Architect, Investigator, Orchestrator, Manager, Worker, Reviewer, Curator, Consolidator and Bootstrap. The composition manifest names these nine launchable roles; the historical capsule registry also retains retired-role and launcher entries. Each role file states its core duties and reaches procedures through a Reference index table pointing to operations, templates and detail files under `reference/` (`coordination/{architect,shared}`, `curator`, `knowledge`, `review`, `tasks`, `worker`, `writing`, `bootstrap`, plus the flat files).

Architect owns the developer conversation, requirement meaning and semantic plan. One master normally receives one Manager; concurrent work on two or more masters receives one Orchestrator on the sprint and one Manager per master. Only the developer chooses direct Architect coordination or an Orchestrator above a single master. Worker implements the approved leaf; Reviewer independently examines the assigned candidate; Curator reconciles current intent, ruled intent and implemented reality and authors affected memory through its admitted surfaces. Coordinators retain acceptance and paired publication authority. Native host execution changes none of these ownership boundaries.

## Hot Path Summary

The Worker, Reviewer, Curator, Consolidator and Investigator retrieve briefs for their relevant files (`read_ar_files`). Fuller replies can include rule text; compact rows can retain a pointer even when the saved brief is missing; open the current saved brief when present. All eight non-Bootstrap roles use `knowledge_read` with role-appropriate views (including Curator's `curation_bundle` leaf-intake default returning `markdownReport`/`report`, alongside `impact`, `search`, `records`, and `dependent(staleOnly=true, compact=true)` triage where applicable; full `dependent` rows where an evidence receipt requires them) alongside their own file tools for source code, tests, briefs, and uncarried documents.

Worker and Bootstrap intake now obtain naming/orientation and open source/card/overview files natively; this changes reading, not grants, scratch placement, CODE/MEMORY ownership, question provenance or peer handover. Curator family authoring follows its operation and the family-obligations detail.

Landing cut/add observations are report-only; use the measurement owner and canonical Curator/Reviewer duties for independent memory judgment.

A native role launch selects an explicit supported role and applicable operation, resolves the canonical task selection, prepares the paired enclosure for leaf roles, and delivers the role instructions and handover. Its instruction stream contains the whole selected role followed by common and matching-role parts of one operation; task and workspace facts travel separately. Retained shared core is authored doctrine, not a prepended role instruction stream. Missing or unsupported bindings are refusals, never invitations to infer a role, repository, task, parent or substitute operation.

The first message also delivers the shared every-role digest beside the rendered capsule. The manifest declares it separately, and compilation returns its text apart from render_instructions(); the admitted digest revision contributes to semantic identity. This separate delivery does not prepend the larger retained core doctrine to the role/operation instruction stream.

The Architect hands execution coordination to its Manager or Orchestrator and continues the developer conversation and status reading without waiting for execution completion. When a second master begins, an Orchestrator reuses the existing Manager; the Architect's explicit message changes that Manager's reporting recipient, not its fixed launch parent. Coordinators record operational rulings, proposed requirement-sentence changes and current seat ownership in durable notes. Ordinary interpretations within the intended promise stay with them; new or dropped scope, a changed promise and human-pinned decisions return to the developer. In a case ruling, the Architect names only the outcome that needs it and leaves each decision belonging to the Manager with the Manager; an Orchestrator forwards a Manager's Architect matters unchanged.

For normal leaf delivery, the Manager uses individual `role_start` calls: Worker at build, Reviewer at the Worker freeze, Curator after code PASS; for a consolidation leaf (`consolidationList` present), the Manager starts Consolidator first and Reviewer at the Consolidator's freeze. Worker first tells Manager to start Reviewer and then sends its freeze directly once the seat exists. Reviewer first tells Manager of code PASS, then supplies its passed freeze and producer list to Curator. A separately assigned packet cold read remains possible before a candidate exists. Curator sends its memory candidate to Reviewer in a separate sealed lane. The Manager reads reports, receives the specified authority/recovery notices and readiness notice, inspects the complete diff and both verdicts, and decides acceptance and landing. It does not relay routine freezes, findings, verdicts or memory changes.

Before writing bodies, the Worker sends a skeleton to its Manager when the plan leaves types, modules or signatures open or it proposes a planned shape change, and follows the requirement's pre-edit report instructions. The Manager answers skeletons that fill only gaps the plan leaves open, and sends a skeleton directly to the Architect (also past an Orchestrator) only when the requirement asks for a pre-edit report, it changes a set placement or signature, or it adds an unlisted file, folder or public interface. The Architect shows the developer a skeleton that changes the planned shape, and the Worker writes bodies after the Manager or Architect answers.

Every handover names the leaf, exact object identity, report or verdict path and whole next stretch requested. Delivery alone is insufficient: a reply or report must name that object and show the requested work or its start. A busy refusal remains pending and is retried; a message accepted as held is retained and later delivered by the product without being resent. The leaf resolver refuses two live occupants rather than choosing by age. A repeated busy refusal, empty or doubled seat, or non-work reply is reported with its actual text. Agents continue independent work and never choose an uncertain recipient or create duplicate ownership. Cross-leaf messages require a dependency named by a requirement or Manager; other cross-leaf matters go through Manager.

A code concern from Curator reaches both Worker and Reviewer even after code PASS. Reviewer takes a valid concern into its findings and reopens that point, or explains why it does not hold; Curator records the answer. An unresolved disagreement returns to Manager. This duty coexists with the sealed-baseline restriction: it grants no general rediscovery or reset of review scope.

Ready leaves land successively; the coordination operation describes a train in which each synchronises once to the previous landing. Worker performs the supported leaf sync when its line moves. Native memory-file conflicts go to Curator for content repair; Manager captures, verifies and stages the resolution, and Worker continues the supported sync with the exact contract. None of these peer acts transfers transaction ownership.

Memory-lane review (routed from `roles/reviewer.md` to `criteria/onboarding-memory.md` and `reference/review/rounds-and-late-findings.md`) inspects `memory_quality_check` report-only findings for pre-base-stale dependent confirmations and `deferral_lifted` rows under `OM-6`, alongside the existing `cutCards`/`addedFiles` landing-evidence duties; Reviewers write verdicts in the handover's local report folder (`role-reports/` on a leaf, `notes/reports/` on other seams) and record memory `verdictRef` as an existing absolute path, `role-reports/<rel>`, or `notes/reports/<rel>` (per `templates/verdict.md`).

## Construction And Ownership

`roles/*.md` are canonical sources. The manifest owns routing metadata, role/operation applicability and capability declarations; it is not another doctrine source. The capsule vocabulary and selection code enforce the closed vocabulary and applicability. `mcp/.venv/bin/python scripts/renew-instructions.py` renews current instruction facts and package copies from the canonical tree. Its copy plan uses `scripts/sync-skills.py` and the `generated-copies.json` declaration to target the package-data tree from root `skills/`; that packaged copy is served as MCP resources, with no harness starter tree. A target declaration does not establish that the copy is currently identical. Canonical source is edited first and the generated copy remains a synchronization output.

Architect uses establishment, delegation and boundaries sections; Manager, Orchestrator and Investigator likewise use responsibility-specific layouts. Worker, Reviewer, Curator and retained roles use their own useful input/process/output sections. Each role has one canonical responsibility source and reaches procedures through referenced operation and template owners.

Architect authors requirements, plans, tasks and rulings, preserving exact stable IDs, versions, corpus authority and developer approvals across reconnects. Before planning repository work, its doctrine requires relevant source and invariant/family context; contradictions are surfaced rather than silently reconciled. It neither writes onboarding nor lets its own checks stand in for a leaf's build, review, curation or gate: it may check, measure, run and read on a copy for its own rulings, and only a check or investigation it does not do itself goes under delegation to the coordinators and their owning roles. In the developer-chosen direct-coordination exception, Architect may coordinate the existing paired transaction only under the already-delegated authority of the authorized closeout operation (`operations/closeout.md`) and the required independent review/curation evidence.

Copied developer words in a `From explainer ·` message count as those words only after their SHA-256 matches the filed message in `developer-messages/`. When no master-to-architect record names this Architect for a master, it claims that master with `explainer_control` (`action="claim"`).

Manager coordinates one selected master, its leaves, readiness and landing order. Orchestrator coordinates the accepted sprint objective through Managers and verifies their aggregate delivery without absorbing the leaf repair loop. Both preserve task, candidate, role-agent, report and publication identities, keep acceptance separate from review recommendations, and use existing AR task/data and paired-Git owners. An uncertain start is reconciled with the same request ID; a refused coordinating start is reported and never silently replaced by direct coordination. When a child seat reports an `IDENTITY MISMATCH:` notice, Architect, Manager, and Orchestrator each archive that seat, inspect both its task folder and the folder named by the reported binding for writes, and start a replacement.

Native start, finalize and abandon publish task stage and mirror the parent's row; Manager does not follow them with a redundant status write. Explicit corrections and organizational-master completion still use `task_doc set_status` under their existing authority. This instruction does not let Worker or Curator make task-state decisions, does not merge review with acceptance, and does not turn edits to rendered copies into canonical publication.

Worker changes only the selected leaf's approved primary requirement and explicit preservation constraints in its supplied code worktree. It reads memory as context, leaves the candidate uncommitted, reports exact changes/checks/limitations, and recovers the same assignment after compaction. It does not accept or review its work, edit memory, rewrite packets, change lifecycle/status, commit, merge or publish. Out-of-scope manifestations are named for their owners rather than repaired inside this leaf.

Reviewer is independently assigned at the reviewed seam's altitude: leaf route, atomic-master integration, master-exit, sprint plan or super-exit. A verdict is pass/block evidence for that seam's decider, never a gate decision. Baseline review covers the complete assigned diff, including unattributed changes, with durable coverage and reports for every material route. Invariant/family attribution adds a review dimension rather than filtering files. Bound catalogs and completion, implementation and onboarding lenses govern the work. Evidence must match the requirement class: mounted UI for rendering, operation-level proof for ordering, parsed artifacts for persisted shape, and source plus enforcing mechanism for doctrine. The reviewer reports every bound standing criterion, including those finding nothing.

Fix-verification preserves the agreed baseline and verifies only sealed outstanding IDs, with the same Reviewer for the repair stretch. It does not add routes, criteria or findings, rediscover catalogs or reset the cycle after a candidate, model, seat or report-label change. Missing, duplicate, rewritten, reintroduced or outside-list IDs, new criteria under old IDs and passes with unresolved IDs are protocol issues for developer decision. The ordinary budget is settings-owned; the effective task limit, including approved extra rounds, is read from `task_doc.reviewState.limit`. Previously raised repaired items are verified in an ordinary settings-limited round; beyond the limit Manager records architect/developer permission. D107 is no automatic extra-round authorization. Memory review has its own sealed reports, IDs and count with the same ordinary limit; it opens no code round and resets no passed code baseline. Extra memory passes beyond that settings limit require the task Architect's or the developer's word recorded by the Manager.

Reviewer independently adjudicates exact requirement revisions and attempts, with approved packets and durable corpus ruling. Missing approval, wrong-class evidence, absent rationale or invalid citations reject the requirement; no aggregate or sampled acceptance substitutes. Rejections have one of the five named classes: implementation defect, evidence gap, requirement contradiction/overconstraint, test/tool defect or external blocker. A truthful blocked handoff does not make the requirement deliverable or permit a PASS. Declared `expectedKnowledgeEffects` are compared with the packet: no required effect missing and none invented.

Master-exit reviews the accumulated master change and affirmatively accounts for each requirement, leaf, substep and accepted blank-fill; absent work cannot hide in a complete-looking packet. Super-exit reviews integrated portfolio behavior and surfaces cross-master conflicts, duplication and deferred work. Baseline non-leaf blocks produce scoped fix-leaf descriptors for the decider; successor verification returns only sealed IDs. Master/super integration branches are never repair workbenches. Organizational and atomic execution retain distinct proposed-candidate and isolated-branch review expectations; atomic child leaves defer a requested route review to accumulated master integration rather than fabricating a leaf route verdict.

Curator owns the normal leaf reconciliation and affected onboarding, not code repair, task decisions or Git publication. Intake binds the actual pre-closeout change set, approved packet revisions and corpus ruling, builder report, applicable candidate-bound verdict, existing affected contracts/entities, exact roots and enclosure contract. Producer hand-off fields are carried unchanged; Curator fills its own resolution, validation, record action, supersession, scope, admission, records and history judgments. Missing, unapproved, mismatched, rejected or builder-blocked requirements are reported as blockers/contradictions rather than written as ruled intent.

Converted cards follow `reference/curator/card-formats-and-citations.md`: no metadata or Update History; the citation owner resolves numbered references into sidecars. Ordinary updated/no_impact rows bind current source blobs, with updated requiring authored Markdown/reference change and source movement reopening a judgment. Realizes/proves-only edits do not count; sourceless legacy rows answer only from their own closed files. Amended rule 1 separately allows this leaf's own measured changed card with no unsupported updated/no_impact row or backfill. Overviews retain purpose-first construction/boundaries and trailing citations, not leaf/date logs. Changes use actual file/route/entity homes before Operational Notes. Continuing decisions preserve weighed alternatives rather than task-only sequencing. Citation phases remain batched over affected onboarding-relative documents.

For converted memory, ordinary leaf knowledge authoring uses `knowledge-ingest` with the selected contract, hand-off list, authorization reference and explicit file-write word `--commit`, or the mounted `knowledge_write`, which runs the same writer with the same arguments. Only a covered correct-input refusal admits the declared recovery for that same tool and input class; other writes keep their tools. This writes records, sidecar realization/proof entries and history into the leaf's memory worktree. It publishes no dataset and performs no Git commit. The CLI has no old baseline/publication options. Without the write word it plans, validates and reports without writing; legacy memory is refused rather than sent to a retired database route. The report's state, paths, IDs and individual refusal reasons establish what happened; a zero exit does not prove writing, and partial/refused work is never rounded up to success.

Every invariant has authored applicability, conditions and exclusions before ingest; provenance is not semantic scope. Every realization target has a specific authored rationale and optional role; the writer does not invent its explanation. Curator examines justified joint obligations without grouping by directory, route, label or common anchor. Current file authoring places families in `records`, with their own guarantee, member invariant IDs or handoff handles, routes and admission, and records examination/effects in history. The writer records revisions from the records it writes. External documents are external card-reference targets, never repository paths with Git blobs. Retired database entry keys `family` and `external_sources` are not current authoring fields.

Curator reads admitted baseline/candidate knowledge and its authored result through the scoped authority. Before semantic changes, Curator names the immutable baseline and candidate through scoped `knowledge_read`, opens the named records and reads the full `knowledge_diff` comparison report. Curator preserves the baseline and reads admitted records back under that authority. For memory handover, the Reviewer compares the leaf’s base and candidate in Git, including code trees and knowledge files in both memory trees; Curator records no separate Git comparison.

Normal authoring runs the complete contract-scoped memory-quality operation at intake and after each repair; a named subset never substitutes. Every curator-actionable finding is repaired or escalated as blocked with its exact returned code. The repair loop reads `curatorActionableCount=0` and raw `qualityChecklistStatus=ready-for-closeout`. Combined `checklistStatus` separately expresses coherence readiness: raw quality needing action remains uncleared; ready quality with missing/stale coherence becomes `coherence-required`; current coherence retains combined `ready-for-closeout` and sets `closeoutReady=true`. Publish and validate the structured candidate-bound coherence authority through its owner when required. Validate before closeout; later history/fingerprint writes do not turn that frozen authority into an attestation of the later live tree. Structured authority and its generated projection are the handoff, not a parallel handwritten certification or completion post.

Current curation continues from a report to the next authorized step without a new Manager go. It verifies card sentences against source, repairs wrong or missing memory encountered along its way beyond quality-check findings, names each repair and makes no broad sweep. Code changes, requirement decisions and another leaf’s work return to their owner. A correction qualifies every affected false body claim; full checks and the independent fact-check run before handover.

Before converted closeout, a non-author second reader checks each changed card/sidecar/record statement against final code, history disposition/effect/reason against the diff and important omissions; blocking findings are repaired. Author helpers are diagnostics, not that independent acceptance seat. This role obligation does not create a new transaction predicate.

Curator scopes leaf tools by the enclosure contract and checks returned roots; unscoped resolution can reach official memory, and route-index refresh writes. It uses the source-bound serving build admitted for that runtime, names its ruler and does not use the leaf's changed producer, another installation, an internal writer or a switched-off guard to evade refusal. Missing writer admission means required records are reported unwritten. An explicitly report-only assignment writes only its requested report and bound message; it performs no onboarding, indexing, MQC, coherence or comparison work and claims none of normal curation complete.

Repository-foundation curation is regular task work: after setup reports memory and baseline state, the user starts the Architect, which opens the real foundation task — a registered leaf under a master — and this seat starts on that task document with its actual enclosure contract for the registered repository, resolved context, available sources and current knowledge state. Onboarding is optional input; the procedure neither requires it nor writes it. No fake leaf, task, worktree or enclosure is made to satisfy an argument list. No instructed session substitutes for task admission: without a task, Bootstrap reads and reports the state and names the Architect. The writer is the task's leaf writer, `knowledge-ingest` under the contract (or the mounted `knowledge_write`), with authorization and the developer's write word. Partial scope remains partial with unreached areas named. Existing onboarding and baseline readiness do not establish knowledge-foundation completeness.

Bootstrap retains the read-and-report foundation responsibility and setup-surface boundaries; it does not author onboarding or knowledge. Its report preserves resolved state, actual steps, decisions, failures and absent capabilities. It never turns a working installation's later maintenance request into setup authority or rewrites/migrates an existing artifact around a refusal. Bootstrap is admitted by the nine-role native launcher for its taskless setup procedure.

Investigator handles one scoped concern of any kind at Projects, sprint, standalone-master or sprint/master scope; a leaf may be named in the concern but is never its selected start scope. The parent's first message supplies the concern, or a parentless launch uses the developer request. It distinguishes observations from root-cause hypotheses, writes a report before any explicitly authorized system remediation. Checks belong in scratch or an admitted repository sandbox. Code, memory, task, lifecycle and Git changes remain with their owners; a separate order does not grant Worker/Curator authority. The historical `system-specialist` spelling remains a canonicalized input alias. The selected Investigator capacity owner declares eight open IDs; taskless and selected-task identity must not be conflated with primary coordinator ownership.

The canonical roles share file-carried message evidence and replacement-transparent role/task ordinary report returns; actual-parent-ID questions and quoted-answer provenance remain separate. Bootstrap remains free-agent setup/report-only — it creates no task, starts no role and writes no onboarding or knowledge — Investigator remains bounded read/report, and leaf peer handovers remain direct. A carrier change or a host-authored silent-turn wake gives no role a new write/start/acceptance power.

For converted memory, the Curator names the family’s stable invariant-member IDs and authors retention/coverage bases without revising unchanged invariant meanings. Readback examines the stored family, members/revisions and routes. Legacy membership-row selectors and a published dataset roster are earlier interface evidence, not the converted family’s current selector/readback prescription. The role’s code, task-state and Git prohibitions remain unchanged.

### Landing evidence duties

The Curator keeps knowledge outputs in memory, but evidence in the task record and working files in the admitted scratch root. For every card cut by the quality check, it names the source evidence that makes the removed text untrue; text is never removed merely to clear a quality finding. The Reviewer's independent MEMORY check reads both reports and raises missing named cut changes and extra-knowledge added files lacking a place in the requirement. The reports themselves are descriptive, refuse no quality/gate/closeout operation and add no actionable count. The single generated packaged serving copy propagates these canonical duties without acquiring authority. Normal full contract-scoped MQC/coherence and the bounded report-only assignment exception remain distinct.

## Invariants And Boundaries

A leaf owns one approved primary requirement revision. Adjacent/inherited requirements remain dependencies or preservation constraints, not additional completion claims. Canonical packets state meaning; task projections are not a second requirement source. Exact supplied/resolved task, workspace, recipient, parent and candidate identities are preserved, never inferred from Projects or a title. Rendered task files are read with native file tools, but changes go through the task-document owner because edits to copies are not read back.

Requirement versions and candidate attempts are separate axes. Worker appends its candidate-bound attempt at review handoff, keeping internal implementation/check events separate; Reviewer appends an independent exact-attempt adjudication without altering prior bytes. Malformed pre-handoff records receive append-only correction and consume no formal attempt; malformed handed-off records are independently rejected and need a successor at the next handoff. Accepted attempts remain closed and do not float to later candidates. Master summaries are rebuildable observations, excluding experimental protocol events, not contracts, locks or gates. Durable evidence additionally needs a real stable contract/owner/executable consumer identity or an explicit expiry and replacement/removal event; that hold point never substitutes for requirement acceptance.

Canonical planning authority remains with its role owners, not a queue copy. Per-contract atomic activation records the selected contract's own reconciliation and activation, rather than excluding other masters. The documented graph-less planning account declares no dependencies: atomic-sequential describes commanded-master shape without serialization, but does not by itself prove task-authoring admission for an absent graph. Valid masters are not discarded or terminalized to free scheduling state. Retained source-conflict intent is recovery on the same public contract address or explicit cancellation; private journal/ref identities stay with their plane. Current native memory-sync content/staging/continuation responsibilities are stated above; older broader staging prescriptions must not overwrite them.

Worker's focused diagnostics follow actual repository commands and evidence contracts; a role does not invent a runner or fallback. Full suites, full quality, certification and independent review are not automatically acquired from a finished turn or transaction. Current closeout doctrine carries targeted results and completed required curation/coherence through the existing authorized paired transaction; it neither reruns curation nor reconstructs historical certification. Failed, blocked and not-run checks remain visible. Closeout, review, semantic acceptance, curation and Git publication are distinct facts, each reported only from its owning evidence. Real commits and commit-derived attribution belong to closeout; the consumer ledger is a derived cache, not a required ledger commit or freshness/repair transaction. Curation is a complete prerequisite and handoff evidence, not a new Curator-owned landing decision.

No seat absorbs another's mutation authority, accepts its own work, invents approval, duplicates uncertain work, fabricates a future code hash, advances a fingerprint onto an uncommitted tree or adds attestation prose to silence findings. Test-green does not establish intent-green, ownership, non-goals or control-plane separation. Historical oddities require causal applicability and a reconsideration condition before becoming enduring constraints. New incidents, opportunities and hypotheses are capture candidates with evidence/confidence, not automatic current intent. Operator harness/model/effort and related knobs remain settings-owned.

Within an assignment, each seat may organize harness work and helpers without a prescribed count/depth, but remains accountable, verifies and credits their contributions and alone performs boundary acts. Helpers share its permissions, working folder and assignment, hold no AR seat, start no role and cannot supply independent review of their author's work. A turn that waits for helpers, for a process the seat started or, after its request, for another agent ends with `WAITING FOR SUBAGENTS:`, `WAITING FOR BACKGROUND:` or `WAITING FOR <agent>:`, and the host treats a Worker, Reviewer or Curator end as silent only when it supplies no handoff, block or such declared wait. Curator still has one admitted writer and reports one deduplicated full-intake worklist, actual support and verification. Agent-authored temporary work belongs in the real handover scratch root; what must not live under the projects home, and one short `TMPDIR`, belong in the hand-over's outside scratch root, which the product removes with the enclosure; reports use the supplied report folder. Product/test-runner scratch follows its own owner.

Developer decisions go upward to the actual parent, with the question, held dependent work and recommendation; independent work continues. When no independent work remains, the Manager records its wait (for a pending answer or working child) in its end line and status file without sending a wait message, while other roles message their recipient; Manager routes Architect matters through an assigned Orchestrator (which forwards them unchanged) except direct qualifying skeletons. Busy-refused delivery stays recorded and is retried, not rerouted to the developer. Held delivery, including permission-pending delivery, is retained by the product and must not be resent; the named-chat permission notice still travels upward. Own-chat escalation is allowed without a parent or when it is genuinely unreachable, with the actual refusal stated. Parent coordinators answer within their authority or relay the unchanged question and originating identity, separating their recommendation. A relayed developer answer must identify the receiving agent and quote the developer's words; silence and the parent's own answer are not approval. Only the developer answers harness prompts in the waiting child's chat. Denied or unanswered permissions cannot be bypassed by another command, tool, helper or later turn. Permission notices travel upward unchanged; busy-refusal retries are occasion-driven. Seats add no background poller or second scheduler; the product's serving-lifetime loop delivers persisted held messages without a sender/model turn, and messages remain held while that loop is unavailable.

## Stage boundaries and review budget

The review budget is settings-owned (`orchestration.loops.defaults.maxRounds`), read at each begin; the task’s effective limit, including approved extras, is exposed by `task_doc.reviewState.limit`. CODE and MEMORY have separate counts under the same setting. Beyond-limit work needs recorded Architect or developer approval, which the Manager requests through its assigned reporting route and records.

The Worker passes the handover checks on a clean copy of the frozen candidate and hands the freeze report to the Reviewer. After code PASS, it runs the requirement’s listed final checks once on the passed tree and reports the results to the Reviewer and Manager. The Reviewer records whole-requirement coverage and its verdict. The Curator writes, checks and publishes knowledge through the installed build and obtains clean full quality/coherence evidence before handing MEMORY directly to the independent Reviewer. Each stage repairs its own input/instrument slips through the same admitted tool and continues; permission prompts, other correct-input refusals or unowned state, requirement-meaning questions and out-of-scope effects remain stops; covered correct writes follow only their scoped recovery.

When all candidate findings are closed and only a finding on the Worker’s record remains, the Worker repairs that record. The same Reviewer checks the repair on the last recorded round without `begin_review` or a new round, while the authority-resolved identity shows that the candidate is byte-for-byte unchanged. A changed or unproven candidate requires a new begin; ordinary successor results only shrink the outstanding IDs. A sanctioned addition seals a new ID and reopens that point without using a review round. A showing case is proof of the required property, not the entire finding; an unsuccessful repair or extra-round request must account for that property and its construction.

### Role-stage selection and step-local authoring

The composition manifest declares section audiences for marked operations and `all` for unchanged authorized closeout. A capsule keeps the whole selected role and the stage's common/matching-role text, not every role's method. Inputs, whole results and all-stage boundaries remain capsule obligations. Named step-detail references provide formats, command options and inspection method at their named step; a surviving heading does not prove a moved substantive rule still stands there. Curator serving-build/no-self-producer constraints stand inline in orientation's Curator-only section "Bind curation to the serving build"; curation and recovery point to that section.

The shared STE-inspired profile is the single writing guide for new or revised invariant statements, family guarantees, history reasons and walkthrough prose after adoption. It preserves actor, applicability, triggers, quantifiers, negation, conditions, exclusions and exact source/evidence identities. Independent non-author comparison and concrete conforming/violating/boundary cases precede a `clarify` judgment; real changes use the existing effect/history/revision route. Word-count/vocabulary heuristics approve no meaning. Clearer wording is not proof that meaning was preserved, and frozen records/closed history are not cosmetically rewritten. Migration procedures link the guide before their waves.

Worker marks only completed matching own build/evidence steps; Curator only its completed curation step; Reviewer only a matching review step after its last round is recorded passed. Missing matching steps are reported and not set. Incomplete, blocked, progress and escalation reports do not mark unfinished work done. Manager sets no step for another agent and retains status/acceptance/publication. Worker/Curator stop after three unsuccessful own repairs of the same check/finding and tell Manager; this local stop is distinct from product review-record try counting.

Reviewer records memory begin/result with `reviewKind=memory`: separate sealed reports, findings and count, the same limit, no code-state reset, and Manager-recorded architect/developer approval beyond it. Under-way memory reviews finish as begun; new recorded lanes apply after landing. Neither this rollout nor clearer prose rewrites prior reviews or history.

## Repair without an extra coordination stop

Worker repairs a sealed finding directly in its own task files. No plan, account, census, approval or Manager go-ahead precedes that repair. The supported whole commit check and the freeze remain required. The freeze gives each repaired finding its own ID, cause, files and line ranges, discriminating failing-before/passing-after test and result; unrelated changes are listed separately. After code PASS, the direct Curator handoff carries those same entries and changed paths.

Before escalating, Manager reads its own rulings and the Architect rulings for this master. Manager settles a same-kind occasion under the earlier ruling and names that ruling in its record. Only an uncovered question goes up through the existing route. Beyond-limit rounds, out-of-requirement scope and developer decisions keep their existing escalation owners; this is not a new scope or approval grant. A case reservation covers only what it names and leaves Manager decisions with the Manager. Manager's three-way authority split includes standing series authority for routine paired closeout across all masters (including standalone masters) when passing code/memory reviews, passing listed final checks, a clean preview, an unwaived evidence map and zero stale dependent-document rows from the Curator hold.

After a clean sync, the Worker reruns focused tests and reports the code and memory pair to the Manager; for a changed pair the Manager obtains the existing Curator's refreshed dependent-document read before routine closeout while keeping the existing review, and no clean-sync review round is created. Curator still writes memory only after exact passed-source intake. These instruction changes transfer no gate, task-state or publication authority.

## Earlier Memory-Base Context

The following accounts are retained from memory revision `81cfe4a89f5ffb222bd09640410d268d3fbef254`. They describe their earlier source epochs, observations and rationale; they are not new executions or current acceptance results. Current source corrections above remain in force.

### L109 scratch and family-sync account

Summary based on the earlier card account, base lines 11–11:

> The earlier role-route card records restoration of the canonical scratch paragraph removed by L109 from Worker and Bootstrap, with generated copies following the sync script. Its L109 sync3 account left the inherited RLZ-AHYBRR mismatch under mark60/ownerL142 rather than repairing it in this role route. It also recorded retention of newer landed role witnesses without changing their anchors, roles or rationales, and claimed no new launch, test or acceptance grade. These are the earlier change’s provenance, not a statement that the mismatch remains unresolved now.

### Earlier heading-layout correction

Summary based on the earlier card account, base lines 35–35:

> The earlier card rejected the dated L22 account’s universal section order. It preserved the construction rationale of one canonical responsibility source per role with operation/template owners, rather than treating a historical heading scheme or line count as the design target. The current role-specific layout description above retains that construction intent.

### Before-and-after evidence rationale

Summary based on the earlier card account, base lines 63–63:

> The earlier comparison account’s stated rationale was to preserve exact before/after evidence, unchanged knowledge where validated, and actual refusals rather than inventing success.

The current Git handover comparison remains Reviewer-owned, and Curator records no separate Git comparison. Curator’s pre-authoring read of the admitted `knowledge_diff` is a distinct obligation; it does not replace that handover boundary.

### Earlier writing-profile pilot boundary

Summary based on the earlier card account, base lines 115–115:

> The earlier writing-profile account distinguished three-real-revision pilot preparation and optional visual explanations from independent acceptance. That is retained preparation context, not a renewed pilot requirement or result. Current visual-explainer guidance likewise says an author’s comparison is not independent acceptance and an optional walkthrough cannot replace required checks, independent review or requirement acceptance.

## Retained Evidence Context

The Curator authors knowledge and supporting judgments while the product owns writer attribution and revision standing. The Reviewer checks the memory candidate, and closeout records the eligible pass for the tree it closes.

## Evidence

### Repo-Internal References

- The serving-build and ingest-report details supply the writer invocation and written/planned/refused report reading; the Curator report names writer state, written record and entry identifiers and paths, history rows and refusal reasons. [5]



- Normal knowledge authoring uses mounted knowledge_write or the admitted serving-build knowledge-ingest route. Only a covered correct-input refusal admits recovery for that same tool and input class; no other write gains the exception. [6]





- Curation keeps scope and producer-ownership boundaries; the serving-build and ingest-report details hold the invocation and report-reading method. [8]





- The curator owns affected onboarding and admitted knowledge authoring, with full diagnostics and a structured handoff; code, gate, lifecycle and closeout writes stay outside the seat, and task-document edits stay within its own assignment. [9]





- Manager is one master-scoped owner of the builder/reviewer/curator closeout chain. [10]




- Worker is one leaf-scoped builder whose terminal artifact is the turn report. [11]






- The capsule vocabulary holds nine roles — architect, orchestrator, manager, worker, curator, reviewer, consolidator, investigator and bootstrap — the same set the launcher can select; the launcher also accepts the system-specialist alias. [12]




- Worker and reviewer roles define the two independent halves of per-ID acceptance. [13]





- The graph-less atomic default describes sprint shape. Commanded-master order is a stable tie-break, and independent masters can proceed concurrently. [68]

- The graph-less atomic-sequential default describes sprint shape; nothing serializes the masters. Target: docs/reference/execution-topology.md. [69]

- The ordinary converted-memory onboarding row is updated with a counted card change or no_impact, and the writer binds it to every covered source file's blob. [17]


- The Curator's file-writer step uses mounted knowledge_write or the admitted serving-build command-line writer. [18]




- Taskless subject and one coordinating agent under the Architect. [19]



- Master coordination under the Architect and exact paired scope. [20]



- Bound uncommitted Worker duty. [22]






- Independent exact assigned review and sealed findings. [23]







- Bound and preserved normal Curator duties. [24]





- Taskless real concern and report-first remediation. [25]




- Current native Curator launch resolves and validates the canonical master and leaf, with the sprint when one commands the master; the removed generic task-binding module supplies no current taskless Curator admission, and the foundation task the Architect opens is an ordinary leaf on that chain. [41]



- The Curator keeps the admitted writer for normal records, sidecar entries and history, and never edits the derived index. A covered correct-input write refusal uses only its declared same-tool/input-class recovery, with owner notice, manual provenance and working checks. [26]




- The canonical role owns this concern and mutation boundary. [27]




- Stage boundaries, the settings-owned review budget, local working-child waits and recorded approval duties are carried by the role instruction sources, for example the Manager's stop list. [28]







- Role registry and native supported-role vocabulary are distinct; the prior Investigator spelling is canonicalized on input. [29]



- Independent MEMORY review reads both landing reports and raises missing cut-change reasons or extra-knowledge additions without a requirement place. [31]




- Architect delegates one master to Manager and concurrent masters to Orchestrator; direct coordination requires the developer. [32]


- Normal leaf starts are individual role_start calls: Worker at build, Reviewer at freeze, Curator after code PASS. Start notices reach Manager first; exact-object peer handovers remain direct, Manager retains gate and transaction ownership, and held delivery is not resent. [33]


- Worker leaves code uncommitted; sync conflict content, staging and continuation have separate owners. [34]





- Reviewer independently checks exact attempts, knowledge-effect declarations and separately sealed memory evidence. [35]






- Settings-bound fix verification preserves existing findings; beyond-limit work requires recorded architect/developer approval through Manager. [36]



- The retained repository-context admission helper refuses enclosure_in_scope; the current authoring route is separately admitted inside the actual Architect task/enclosure. [42]

- Developer answers require receiving identity and quoted words; unanswered/denied permissions have no bypass, and held messages are not resent. [45]


- Current closeout doctrine consumes exact authority (including the Manager's standing leaf authority for routine paired closeout) and evidence (including the Curator's refreshed dependent-document read after a pair-changing clean sync) without substituting raw Git or blanket full-suite gates. [46]





- Native start, finalize and abandon publish task stage and its parent mirror; Manager avoids a redundant status write while retaining explicit corrections and organizational-master completion. [49]



- Worker repairs owned findings directly and retains the per-finding freeze trail. [63]



- Manager settles covered precedents (with non-reclaiming case reservations) and adds no pre-repair go-ahead. [64]




- Families are authored as records with their own guarantee, members, routes and admission, name members only by identifier, and are read back through knowledge_read with view family. [3]


- The per-target authored rationale lives in the knowledge-ingest preparation detail and the report-state reading in the ingest-report detail. [4]

- The Curator report names writer-report state, written record and entry identifiers and paths, history rows and each refusal's own reason. [7]


- Lifecycle publication and recovery carry the actual code/memory outputs. [16]

- The decision-lifting duty is read in the governing-sources detail: lift decisions that keep governing code; task-only choices remain in the task. [1]



- The Reviewer checks declared `expectedKnowledgeEffects` during review. [2]






- Sprint coordination above one Manager per master and separate evidence. [21]




- Role selection checks operation applicability and selects no shared core for a dispatched role. For every card cut by the quality check, the Curator cites source evidence proving the removed text untrue; text is never cut merely to clear a finding. [30]



- Canonical skills feed the declaration-owned single package target through the shared generator; this source inventory is not a synchronization verdict. [48]

- Converted leaf ingest requires a contract/list/authorization, writes only with the file-write flag, and routes converted memory to the file writer. Anchor: `add_arguments`, `run` [37]

- Families are authored as records items and external documents as card references; the file writer does not read the entry keys family and external_sources. [38]


- Native enclosure preparation reads contract-scoped status and refuses unsuccessful preparation; this alone does not prove the historical whole-path lineage claim. [43]


- Graph absence declares no dependencies and resolves the atomic shape without serializing masters.  Anchor: `resolve_scheduling_mode`, `effective_execution_nature` [44]

- Non-author second-reader fact-check before closeout. [47]



- The composition manifest declares each operation's section audience ("sections", or "all" for authorized closeout) and the roles it applies to; these are source declarations, not execution acceptance. [50]



- The shared writing profile governs invariant statements, family guarantees, history reasons and walkthrough prose, and preserves conditions, exceptions, quantifiers and negation. [51]



- Worker, Curator, Consolidator and Reviewer each mark only the task step naming their own part done; with no such step they report and set nothing, and the Reviewer marks its step only after the last round is recorded passed. [52]





- Memory review keeps separate sealed reports, finding identifiers and pass count, recorded with reviewKind=memory, and changes no code review state. [53]



- The Architect verifies copied developer words against the filed message and claims a master when its record does not name this Architect. [65]


- Raw quality is retained separately; combined readiness changes only when coherence validation fails after quality is ready. [40]


- Current curation continues from a report to the next authorized step without a new Manager go. It verifies card sentences against source, repairs wrong or missing memory encountered along its way beyond quality-check findings, names each repair and makes no broad sweep. Code changes, requirement decisions and another leaf’s work return to their owner. A correction qualifies every affected false body claim; full checks and the independent fact-check run before handover. [67]



- The first message also delivers the shared every-role digest beside the rendered capsule. The manifest declares it separately, and compilation returns its text apart from render_instructions(); the admitted digest revision contributes to semantic identity. This separate delivery does not prepend the larger retained core doctrine to the role/operation instruction stream. [66]


- Curator authors scope, reads the full knowledge_diff before semantic changes and completes full MQC and candidate-bound coherence; Reviewer owns the Git base/candidate handover comparison, with no separate Curator Git comparison. [39]





- Architect, Manager, and Orchestrator share the child `IDENTITY MISMATCH:` recovery rule: archive the seat, check both its task folder and the reported binding's folder for writes, and start a replacement. \[70] [70]
