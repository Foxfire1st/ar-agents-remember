# skills/l-01-agent-lifecycles

## Purpose

This area owns the canonical instruction sources and routing metadata for Agents Remember role capsules: role responsibilities, selected operations, preparation and intake templates, reports, review criteria and detail files. `templates/` holds the task, requirement-packet, report, verdict, brief, handoff and onboarding layout templates; `reference/` holds the detail files that role pointers name, grouped into `coordination/architect`, `coordination/shared`, `curator`, `knowledge`, `review`, `tasks`, `worker`, `writing` and `bootstrap` beside a few flat files; `capsule-budgets-current.json` holds authored word ceilings and renewal measurements (while live Turn-1 wire-token and compiled-capsule token ceilings live in `wire_budget.py`), with `capsule-budgets.json` as the historical registry and `capsule-budgets-d694.json` as the frozen predecessor. `SKILL.md` selects supplied bindings; `roles/` owns seat duties; `operations/` owns procedures; `composition-manifest.json` owns routing metadata. Canonical task facts and paired workspace bindings arrive separately in the handover.

The native launcher exposes Architect, Investigator, Orchestrator, Manager, Worker, Reviewer, Curator, Consolidator and Bootstrap. `system-specialist` is an earlier Investigator spelling, not another responsibility. The composition manifest holds exactly these nine roles and ten operations. The historical capsule registry `capsule-budgets.json` still keys retired `designer/` and `strategist/` capsules, and both it and the current budget record `capsule-budgets-current.json` also key `launcher/` capsules beside the nine roles. Native role capsules compose the selected role followed by one applicable operation, without shared core blocks. `core/` doctrine and `reference/` detail files are reached through the role and operation pointers; its existence does not mean it is injected into every role capsule.

The first message also delivers the shared every-role digest beside the rendered capsule. The manifest declares it separately, and compilation returns its text apart from render_instructions(); the admitted digest revision contributes to semantic identity. This separate delivery does not prepend the larger retained core doctrine to the role/operation instruction stream.

Paseo hosts agents and supplies host delivery. AR persists held role messages and its serving-lifetime loop attempts later delivery without a sender/model turn; while the loop is unavailable, messages remain held. The bound `agents-remember-task` server owns canonical AR task, requirement, knowledge, curation and paired-Git operations. The shared every-role digest binds all AR tool calls to `agents-remember-task` (never `agents-remember`), so role and operation text names bare AR tools such as `task_doc`, `role_message` and `knowledge_read` without repeating the server suffix. Projects is an execution workspace, not a registered repository. Manual taskless Architect and Investigator launches use the supplied outcome/repository or scoped concern without manufacturing a sprint, master or leaf. Investigator is report-first for a concern of any kind, may be selected at sprint, standalone-master or sprint/master scope, and is never selected on a leaf.

## Hot Path Summary

Ordinary closeout apply and integration return the state reached in their own calls. Read saved ordinary operation records as history. For direct landing, read the current generation and use only the controls it advertises.

A file brief can supply bounded rule text. Use `knowledge_read` (on `agents-remember-task`, per `core/every-role.md`) for the complete attributed record. Changing only an invariant’s title preserves its meaning and revision.

The canonical frame, roles, review criteria and handoff/impact templates ask AR where governing knowledge lies and open those files with harness-native tools. `context_packet` supplies compact orientation, `read_ar_files` card/overview locations and `knowledge_read` record locations; no provider argument or old resolver call is prescribed. The existing peer loop, exact scoped readers, writer-owned fields, effect/revision obligations and role powers remain.

A launch uses explicit supported role, operation, canonical selection and workspace facts. Missing, conflicting or inapplicable bindings are reported rather than inferred from chat titles, nearby documents or runtime directories. Task-bound seats read the selected requirement packets and rendered task documents through their admitted interfaces; edits to rendered copies are not canonical task changes. Existing approvals survive reconnects and compaction.

After a new leaf’s task document exists and before any start, the Architect asks the developer once, “go, or review first?” It explains that up-front review uses the planned comparison without a task workspace and creates the explainer workspace on the first Explain. The Architect records `review-first` or `go` (with `agreedRevision`) in `intentReview` through `task_doc`. A start refused as `intent-review-open` waits for the Architect’s `go`; the Manager does not retry it.

Architect delegates one master to one Manager, or concurrent masters to an Orchestrator on the sprint with one Manager per master. Direct Architect coordination and an Orchestrator above a single master are developer choices. A refused coordination start does not authorize direct coordination. Hosted coordination normally uses individual `role_start` and `role_message` on the bound task server; the unchanged `role_start_set` API is not the normal leaf-start policy, preserves returned IDs and artifacts, and reconciles an uncertain or partial start with the same request ID before creating anything else.

An individual role start takes its permission mode from launch-time resolution. After a start with overrides, the shared instructions give the starter responsibility for checking and setting features.

Normal delivery starts Worker at build, Reviewer at the Worker freeze, and Curator after code PASS, using one individual `role_start` per stage; consolidation leaves (`consolidationList` present) start Consolidator together with a held Reviewer via `role_start_set`, and Consolidator's memory freeze handover releases the held Reviewer (`roles/manager.md:16`, `operations/consolidation.md:14`, `registration/role_agents.py:137`). Worker first tells Manager to start Reviewer, then sends the freeze directly once that seat exists. Reviewer first tells Manager of code PASS, then sends the passed freeze and producer list to Curator. A separately assigned packet cold read remains possible before a candidate exists. Curator and Reviewer exchange the memory candidate and memory verdict directly. The Manager reads reports, decides delegated gates, and owns task acceptance, closeout, integration and landing order; it does not relay ordinary freeze, finding, verdict or memory contents.

Native start, finalize and abandon already publish task stage and its mirrored parent row. The Manager must not repeat those transitions with a separate status call; `task_doc set_status` remains for an explicit correction or organizational-master completion. This narrows redundant coordination work without granting a new task-state, review or paired-Git power to another role. Canonical Manager instructions own this account; the single packaged serving copy is generated propagation, not separate authority.

Normal curation reconciles existing intent, ruled change and implementation, places durable meaning in affected cards/routes/records, writes through the admitted serving-build producer, or only its scoped correct-write recovery with declared provenance, and clears complete leaf-scoped quality/coherence. A seat that wrote none of the changed cards/records then independently checks every statement against final code, every history disposition/effect/reason against the diff and important omissions; blocking findings are repaired before closeout. This is role evidence, not a new transaction predicate. Report-only admission still performs only its requested report/message and claims no normal authoring pass.

Handoffs carry actual code/memory candidates, report and verdict paths, unresolved facts and scoped evidence. They do not require a ledger commit, cache-freshness proof or cache-repair transaction. A finished turn, implementation delivery, independent review, curation, semantic acceptance and paired-Git publication remain separate facts.

## Construction And Ownership

The canonical tree is `skills/`. `mcp/.venv/bin/python scripts/renew-instructions.py` renews current instruction facts and declared package copies; `--check` reports stale values without writing. Its copy plan uses the targets owned by `scripts/sync-skills.py` and declared in `generated-copies.json`: the MCP package-data tree only, served to a harness as MCP resources, with no harness starter tree or coordination-root skill tree to maintain. The generated copy is a propagation target, not an independent doctrine owner, and the generator's declared target does not establish that this candidate was synchronized or installed.

The pure capsule compiler consumes admitted bindings, source bytes and optional verified task projection, resolves instructions and narrows requested capabilities. Its semantic digest covers composed bytes and admitted facts, not timestamps or unselected sources. Source admission and launch preparation remain separate boundaries. Native role selection has no nearest-role or fallback-operation rule. The compiler vocabulary and older ambient-launcher composition must be distinguished from the nine-role native launcher.

Role responsibility is structural and artifact-based. Architect owns sprint composition and semantic planning; Orchestrator coordinates its sprint and master handovers; Manager coordinates one selected master and its leaf gates; Worker implements one leaf in its paired code worktree and leaves publication to the transaction owner; Reviewer independently adjudicates the assigned seam; Curator owns affected memory and admitted knowledge on ordinary leaves; Consolidator runs memory-only consolidation passes over a leaf's `consolidationList`; Investigator investigates and reports before authorized remediation. A dashboard-started role needs no invented parent.

Reviewer scope is explicit: organizational leaf, atomic-master integration, master exit, portfolio plan or super exit. Its verdict goes to that seam's recipient. Reviewer identity is independent of authorship, and a helper of the author cannot supply independent review. Rendering claims need mounted-UI evidence, ordering claims operation-level evidence, persisted shapes parsed artifacts, and doctrine its source and enforcing mechanism. An unstamped or underspecified seam must not acquire authority by guessing between plan and super review.

The retained planning doctrine keeps planning truth upstream of scheduling. Otherwise-valid task authoring is not permissioned by a queue or atomic-series selector. Material changes invalidate disposable projections and require frontier recomputation. The documented graph-less atomic-sequential sprint describes execution shape rather than serialization; it is not proof of graph-less authoring admission at every task API; only explicit dependencies hold a master for predecessors. Multiple atomic masters on a protected source pair remain normal: activation belongs to each exact contract, `reconciling` does not suspend another master, and conflicting protected-ref landing is a separate exclusion. Organizational leaves branch from the current super line and may land independently; atomic masters keep an integration branch and expose no partial result. Integration lines are not repair workbenches. These are inherited semantic contracts, not a fresh runtime certification of the complete scheduling path.

Free chat takes no role and makes no start call; work on a repository is routed to the dashboard's role launcher, which starts the seat with its own bound server. Current native role coordination names individual `role_start` and `role_message`; the unchanged `role_start_set` API does not establish the normal leaf-start policy. The current leaf resolver refuses two live occupants rather than selecting by age; `retire_child` enforces role/scope-authorized retirement (rejecting self-retirement, allowing Architect across other seats, and checking master or sprint scope for Manager or Orchestrator without requiring the original starter), with explicit permission to interrupt an active turn. Source-lineage and exact-brief correlations remain control-plane responsibilities; stale lineage must not be repaired by invented source identities or a retry through another transport.

Requirement completion preserves the exact stable-ID/version set dispatched to Worker and Reviewer. Worker supplies one independently inspectable acceptance envelope per owned requirement; Reviewer adjudicates every requirement against an exact attempt and candidate. Wrong evidence class, invalid citations or missing required rulings cannot be rounded into aggregate PASS. Non-code deliverables use real artifact paths and stable section anchors.

Requirement revisions require developer authority; delivery attempts and internal implementation/test/evidence events are distinct. Attempts are immutable at review handoff, reviewer adjudications are separate append-only records, and rejection advances through linked successors with a named failure class. Accepted attempts remain closed; only an approved requirement revision invalidates affected acceptance. The leaf journal is authority; a rebuildable master summary excludes protocol events and does not gate lifecycle, tasks, closeout, integration or queues.

### Curation inputs and authoring

Leaf intake binds the captured base-to-candidate change set, approved requirement corpus and exact packets, applicable reports/verdicts, producer handoff lists, existing route contracts/entities, paired roots and enclosure contract. Missing, unapproved or mismatched packets are structural blockers. A rejected or worker-blocked requirement is a contradiction to surface, not current intent to publish. Candidate requirements and the durable developer ruling are separate inputs. Atomic-child route-review availability follows its own seam; it is not invented to fill intake.

The handoff list is data. Its nine producer fields are `id`, `statement`, `kind`, `target`, `found_at`, `disposition`, `disposition_source`, `evidence` and `authority`. The Curator owns `resolution`, `validated_at`, `record_action` and `supersedes`; producers leave those null. Producer dispositions remain verbatim. Curator adds semantic `scope`, admission and the appropriate records/history rather than re-deriving the producer's verdict. Applicability, conditions and exclusions must be authored; workflow or provenance prose is not semantic scope, and absent or malformed scope is `unfilled_curation_scope`.

A target names the place that carries the obligation, not merely where the producer looked: path, explicit locator, optional governing route, authored rationale and optional role. Locators explicitly select file, symbol or one-based inclusive range. Each target's rationale explains that construct's responsibility. Entry-level realization rationale/role are explicit defaults, with target values taking precedence; an omitted role is ultimately `unclassified`. The writer does not generate rationale. Non-text values, unsupported roles, missing rationale, rationale over 20,000 characters and the placeholder route `absent` are named refusals. Current file-writer input parsing checks the list on every run, including reruns; the older database operation's exact-committed-retry exception is not the current file-writer rule. `incidental` is accepted template vocabulary and stored as `support`.

The admitted leaf command is `agents-remember knowledge-ingest --contract <leaf contract> --list <list> --authorization-ref <ref> --commit --json`; the mounted `knowledge_write` runs the same writer with the same arguments. Knowledge is text under the leaf memory root: records under `knowledge/`, realizations/proofs in onboarding sidecars and authored history. There is no dataset to publish and no `--baseline`, `--publish` or `--publish-to` option on this CLI. `--commit` writes files; it does not commit Git or grant acceptance. Call `knowledge_write` directly with `commit: true` when ready (reserve `commit: false` for exploratory checks): pre-publication validation refusals write no memory file and publish no question, whereas if a `raise` batch appends external task questions before a subsequent memory-file refusal, those published questions remain durable in `questionsPublished` and `writeManifest.external_written` (`writer.py:246-254, 518-551`, `report.py:160, 174, 193, 201`). Read the report's `written`, `planned` or `refused` state, IDs, paths and problems rather than treating exit zero as publication evidence. Legacy memory is refused by this route with `legacy-format`; conversion or crossing is a separately owned operation.

If the CLI cannot publish a `raise` through trusted MCP authority settings, it refuses the whole batch, writes nothing and publishes no question. The Curator sends the same hand-off through mounted `knowledge_write`, supplying absolute `contractPath` and `handoffPath` plus `handoffName` and `authorizationRef`, using `commit: true` directly when ready (or `commit: false` for an exploratory check).

On development installs the serving build is the producer ruler. A leaf changing the writer or checker does not become its own production memory producer; fixture/scratch evidence does not authorize installation, disabled guards or substitution for a refused producer. If the capsule admits no writer command, required records remain explicitly unwritten rather than using another installation or an internal writer.

The writer accepts a list or an object with `entries`, `records` and `history`. It owns identities, schema, origin, revisions, anchor resolution and canonical formatting. New records have writer-minted IDs; exported IDs derive from legacy identity. Records do not repeat their own locations, tests, families or decisions. Each relationship lives on its owner's side. `handoff:<key>` handles refer to records authored by the same document. A meaning change advances revision relative to the memory base; admission, status and origin alone are not meaning. Reruns reuse attributed identities and may remove this leaf's no-longer-named entries, never another leaf's entries. A document/model/anchor or refusing validation problem refuses the operation; reported-only findings remain visible. Family-route rules are reported within the writer so several runs can place routes, while commit routes retain their enforcement.

For conflicting dependents on a master crossing, the ingestion template names the existing record, the open crossing and the one-sentence confirmation. Its writer plan is reviewed before apply.

### Families, external evidence and proofs

A family is explicitly authored in `records`, with its own joint guarantee, member IDs, routes and admission. No directory, label, route or shared anchor implies a family. One obligation may belong to several families. Member or membership changes require fresh examination of the affected guarantee; implementation changes alone do not rewrite intent. Read recorded members and unchanged sibling realizations, name what was examined, and explain retained obligations. Do not revise an unchanged invariant merely to populate a family. The old successor/exact-membership/no-family plane account preserves this retention intent but is not the current file schema: `family` and `external_sources` entry keys are retired and ignored.

Family routes are authored at useful local depth: member realizations need coverage and each route needs a member realization, not a proof. Root spelling remains dot and breadth remains human judgment. Retired families are exempt. Unrealized-family and gone carried-route findings use merge_reports rather than permanent maintenance immunity. Genuine exported unassigned-route debt reports only as actual base-carried incomplete migration debt; new debt refuses and completion removes that reporting boundary. Added routes need code directories. Mechanical suggestions never author routes.

External documents are card reference targets of kind `external`, with document identity and version when known, and record origin evidence identifies the document used. They are never fabricated as repository paths with Git blobs. The current file writer keeps no external-source manifest. The older manifest account's intent remains: a reader must know what document/version or retrieved material supported a claim, and unexamined or unrecorded evidence must not become a zero count or proof of absence.

Test evidence may identify `path::name` or a Python path plus a single symbol selection `path -k name`. A proof needs an authored facet saying what that test demonstrates, not a copied invariant statement. Resolvable evidence without a facet is `needs_facet`; an unresolved test or a bare test file with no proof written in that file is `unresolvable` (a bare test-file mention is suppressed once the entry writes a proof in that file). Converted invariant/family views expose proofs. The list of invariants without proof is information, not a gate; migrated evidence can be turned into proofs through the writer. No present test execution is implied by a stored proof or historical evidence string.

### History, admission and decisions

History rows answer the leaf's persisted worklist. The writer fills omitted `items` with the items the row answers. Covers re-anchor entries, change locators, remove entries, cover handoff-produced entries or replace a realization rationale in place while retaining identity. A proof has a facet, not a rationale. Naming a row again replaces it and its covers, so every earlier cover must be named again or its item reopens.

An invariant changed by the leaf remains governed by its `changed` row while its revision differs from the parent line. A later `no_impact`, `moved` or `extended` row cannot erase that change judgment. At an unchanged revision, repeating `changed` may correct effect/because/reason and carry entry work, but cannot represent another statement change. A genuine further meaning change requires another revision. Moving a changed invariant's entry uses the move row first and then restores the governing changed row with all touched covers.

A family has one latest governing row. `examined` covers every reached member at its current revision. A changed guarantee requires `changed` and an authored effect even when routes also change; route-only work uses `assigned` or `rerouted`. A route condition is not answered by `no_impact`. Repeating rows after later family changes or sync must refresh their current revisions and examination. Closed-but-unintegrated leaves use their next attempt history; closeout and recorded landing retain the governing-row checks.

Ordinary onboarding requires a current source-bound `updated` or `no_impact` row (`application/knowledge_gate/predicates.py:451-469`): `updated` additionally needs changed Markdown or meaningful references, not `realizes`/`proves`-only or mechanical reanchoring. Source movement reopens the row; sourceless old rows answer only in their own closed files. Membership/`no_family` records current invariant revision and examined families; decision/facet record judgments use current revision, `changed`/`retired`/`no_impact` and disposition-appropriate effect, retaining foreign evidence. These are distinct kinds, not substitutes for family examination. Planned effects still need their disposition-specific resolved references and reviewer-approved effect scope.

A `no_invariant` row explains an uncovered change within a covered file using the item's own hunk/file subject. Alternatives are attribution to a stored non-retired invariant or a genuinely justified new invariant. Delete-only hunks admit only `no_invariant`. An uncovered file uses its onboarding trace instead.

New invariant/family/decision admission needs a supported criterion and substantive justification; checkable spans_locations/guarded_by_test support is distinct from reviewer plausibility. Existing unsupported admission uses merge_reports, not permanent immunity. Legacy-unassessed export debt uses actual base-carried migration_debt before all onboarding routes are migrated/excluded; new debt refuses. Retired-record exemptions remain separate. Local claims meeting no criterion stay onboarding prose; demotion retires with a judgment rather than deleting knowledge. OM-4 remains requirement-bound and developer-demotable, not promoted by structural validity.

Decision records preserve continuing choices, alternatives in fixed order with exactly one chosen, rejected/deferred grounds, consequences, decider, supersession, admission and governed links. Supersession is derived. R13.3-governs refuses missing governed links; writer-only deferral is across-run repair, not a commit exemption. Unresolved requirement endpoints remain separately reported. Task-only sequencing/fixture/packet-rebind choices stay in task authority; the Curator does not reverse them.

Reconsideration is driven by `reconsider_on` links to rejected/deferred alternative indices, not automatic evaluation of prose. A `still_rejected` row explains the judgment and refreshes triggered links to the judged version/anchor; an unmappable anchor is re-pointed to where its code now lives, with the reason, or raised when the reconsider-when condition may be met, and a link re-authored in the leaf restores its base target or raises. A subsequent target change needs the new item ID, not a stale rerun. `raise` sets `under_reconsideration` and appends a question through the task owner while preserving existing questions; inability to write it refuses the row and leaves the item open. Superseded decisions are not raised. Route triggers follow relevant family route judgments. Linked alternatives cannot be reordered; append new alternatives after them. The Curator records or raises a decision, never reverses it.

Canonical role/operation/template instructions now share the explicit wake-text versus file-payload contract: body/attach carry complete material, settings govern text without a pinned number, shared task storage has a leaf workspace link, and ordinary returns use supplied parent role/task references. Developer questions go to the reporting recipient the role instructs, else to the parent named in host.parent by its agent ID, else to the agent's own chat. The generator, existing write/start powers and separate review/landing authority remain unchanged.

On converted memory, a family records stable invariant IDs in `members`; the Curator reads each existing member and authors its retention/coverage basis, then reads back the stored family, full member/revision account and routes. No unchanged invariant is revised merely to populate a successor.

Converted ingestion validates the whole submitted list before writes, including retries, and malformed converted target values refuse the handoff without writing.

## Invariants And Boundaries

Normal curation is complete at the leaf's contract scope, not whole-layer scope. Read existing intent before replacing it; separate preserved, extended, deliberately superseded and contradictory meaning, with its ruled authority. Tests establish selected behavior, not ownership, negative knowledge or intent coherence. Historical oddities require causal applicability and reconsideration conditions before promotion. New incidents, opportunities and hypotheses are evidence-backed `capture-candidate` material until their owner adopts them.

Place changes in their actual file/route/entity home. Overviews begin with title and governing overview, then a purpose section headed `## What This Repo Is`, `## What This Area Is` or `## Purpose`, construction, invariants and boundaries, and all citation lines together at the end; they are not leaf/date diaries. WIP registers refusing purpose-first, leaf/date-section and trailing-citation rules, skipping them for standalone conversion that preserves legacy prose. Operational Notes is a last resort. On converted cards, the citation workflow resolves reference anchors. Check all affected cards in one call and repair them in one call, with a dry run first and onboarding-relative `documents`; do not run one call per card. Knowledge entries and history use the admitted writer; only a covered correct-input write refusal admits its declared same-tool/input-class manual recovery. Curator writes only admitted memory plus completed matching own-curation task-step bookkeeping; never code, raw Git, task status, contracts, transaction state or landing decisions.

Contract-scoped MCP calls must select the leaf memory root and verify returned `onboardingRoot`; unscoped diagnostics can describe the official tree; unscoped index apply is admitted only through the explicit pre-baseline exception, otherwise use dry-run or the leaf writer scope. Missing scope or refused capability is a blocker, not authority to use another server, writer, transport or workspace. Denied or unanswered harness permission cannot be bypassed through another command, tool, helper or later turn.

Leaf intake starts with `knowledge_read(view="curation_bundle", contractPath=...)` (skipping an intake `memory_quality_check` unless the bundle fails or is incomplete). After `knowledge_write(commit: true)`, the normal quality loop runs full `memory_quality_check` after every repair until `curatorActionableCount=0` and raw `qualityChecklistStatus=ready-for-closeout`. For Manager leaf closeout, the Curator also calls `knowledge_read` on `agents-remember-task` with paired leaf worktree `memoryRoot` and `repositoryRoot`, `codeTreeId="working-tree"`, `view="dependent"` and `staleOnly=true`, matching candidates before and after, finishing every page to confirm or correct each row, and recording the exact pair, input, response `memoryTree.treeKey`, final `counts.total` and receipt in the curation report. A named check or subset cannot substitute. Actionable findings are repaired or reported blocked with their exact code; dirty-source drift and future commit-derived work are not excuses to leave repairable claim, citation, shape, history, entity or index defects. Missing or stale coherence changes combined `checklistStatus` to `coherence-required`. Prepare the structured record, publish one judgment per prepared candidate after successful preparation (an empty list when there are none), then validate before closeout; once `validate` returns `state="valid"` and `closeoutReady: true`, stop without re-running `memory_quality_check` unless code or memory changed (or assessments need rendering). With already-current coherence, the combined field retains `ready-for-closeout` and `closeoutReady` becomes true. The raw and combined statuses answer different questions.

Coherence names the frozen candidate and has a generated human-readable projection. A finished turn is not its certificate. Closeout history/fingerprint writes do not make the frozen authority certify a later live tree; do not validate that later tree as an invented integration prerequisite. The doctrine calls completed curation handoff evidence while also retaining required curation/coherence prerequisites; this distinction does not authorize removal of existing transaction validation or creation of a new semantic acceptance gate.

Code concerns go directly to Worker and Reviewer even after code PASS. Reviewer reopens the evidenced point or explains why it does not hold; unresolved disagreement or authority goes to Manager. Memory review has its own sealed findings and pass count, does not open/reset code rounds, and uses the same ordinary limit. Requested reviews preserve a sealed baseline and bounded fix-verification scope. Within the settings limit, verification of repaired existing findings is an ordinary round. Beyond it, Manager obtains and records architect/developer approval; prior D107 wording grants no automatic extra round. Memory uses its separate lane and the same approval boundary.

A seat may organize its assignment with harness helpers, but helpers hold no AR seat, start no role, share the same permissions and folder, and cannot provide independent review of their author's work. Boundary messages and product state changes remain the seat's acts. On any harness, a turn that waits for helpers ends with `WAITING FOR SUBAGENTS:` and one that waits for a process the seat started ends with `WAITING FOR BACKGROUND:`; `check in <N> minutes` (1 to 30, default 3) sets the host's check, a wake continues the seat's own work, and a declared wait is not a silent end. The host checks a helper or background wait at most three times in a row and then gives the parent one marked line; to wait on another agent's decision the seat sends its request with `role_message` first and ends with `WAITING FOR <agent>:`, which gets no timed check and wakes on that agent's message. A Manager's `WAITING FOR <child>:` or `WAITING FOR developer:` end line likewise declares a named wait for report-sender continuation checks. Curator remains responsible for placement, meaning, admission, verification and exactly one writer. Its full-intake worklist counts distinct outstanding actions once and credits delegated parts and how they were checked.

Developer questions follow the supplied parent or documented reporting recipient; continue independent work, preserve pending questions, and relay the developer's quoted answer with its receiving agent identity. When no independent work remains, the Manager records the wait in its end line and status file while other roles send what they await to that recipient; an Orchestrator forwards a Manager's Architect matters unchanged. A busy refusal or permission-pending parent does not authorize own-chat escalation. Refused busy messages remain pending and are retried; messages accepted as held are delivered by the product and must not be resent. Permission-held delivery still requires the upward named-chat notice. A parentless seat, or a genuinely unreachable parent under the named refusal conditions, uses its own chat. Only the developer answers a child's harness permission prompt in that child's chat. Seats add no background polling or second scheduler. The product owns persisted held-message delivery through its serving-lifetime loop; source presence establishes no successful delivery. Cross-leaf contact needs a requirement/Manager-named dependency; otherwise it goes through Manager.

Quality commands, executor, retry/resources and evidence contracts resolve from active repository memory. Focused diagnostics remain distinct from explicit full verification and certification; Radon reports are not enforcing passes. Retained R39/CCR-R12 doctrine fixes leaf-closeout/master-integration certification cadence, no leaf-integration rerun, no inferred fallback, suppressed automatic quality/test hooks inside the governed Git transaction, and a ledger refresh without a ledger commit. Those cadence and hook claims are inherited contracts here, not a new execution verdict. Closeout remains owner-run, binds real candidates and evidence, and records actual code/memory commits; Curator never invents future hashes, advances fingerprints onto uncommitted code or silences findings with attestation prose.

Repository foundation is regular task work. Setup reads `memory_init`'s knowledge state, reports it, and names the user-started Architect as the next step; the Architect opens the real foundation task — a registered leaf under a master — and the curator starts on that task document and follows the repository-foundation detail in `reference/curator/repository-foundation.md` with the task's actual enclosure contract. The foundation entry therefore carries the repository id, resolved context, scope, sources and current knowledge state, and needs no incidental code delta. There is no taskless authoring entry: an instructed session does not stand in for task admission, and an instruction to author a foundation before any task exists is reported as the missing task it names. No synthetic leaf/worktree/contract supplies missing arguments. Planning remains default, developer authorization supplies the write word, and partial scope remains partial.

Bootstrap owns read/report/setup boundaries, not foundation authorship. On a new memory root, setup reads what the baseline will carry without authoring onboarding or running a citation fixer, adopts the attributed baseline, then reports the foundation state; foundation authoring needs the memory commit and its own Architect task. Earlier foundation needs an existing memory commit. Onboarding, attributed baseline and authored knowledge are separate facts. `not-recorded`, recorded exact identity and `unusable` are distinct from `context-not-admitted`; missing revisions are admission failures, not empty knowledge. Unsupported layouts and unusable artifacts are reported rather than quietly overwritten, migrated or deleted.

## Stage boundaries and review budget

The review budget is settings-owned (`orchestration.loops.defaults.maxRounds`), read at each begin; the task’s effective limit, including approved extras, is exposed by `task_doc.reviewState.limit`. CODE and MEMORY have separate counts under the same setting. Beyond-limit work needs recorded Architect or developer approval, which the Manager requests through its assigned reporting route and records.

The Worker passes the handover checks on a clean copy of the frozen candidate and hands the freeze report to the Reviewer. After code PASS, it runs the requirement’s listed final checks once on the passed tree and reports the results to the Reviewer and Manager. The Reviewer records whole-requirement coverage and its verdict. The Curator writes, checks and publishes knowledge through the installed build and obtains clean full quality/coherence evidence before handing MEMORY directly to the independent Reviewer. Each stage repairs its own input/instrument slips through the same admitted tool and continues; permission prompts, other correct-input refusals or unowned state, requirement-meaning questions and out-of-scope effects remain stops; covered correct writes follow only their scoped recovery.

When all candidate findings are closed and only a finding on the Worker’s record remains, the Worker repairs that record. The same Reviewer checks the repair on the last recorded round without `begin_review` or a new round, while the authority-resolved identity shows that the candidate is byte-for-byte unchanged. A changed or unproven candidate requires a new begin; ordinary successor results only shrink the outstanding IDs. A sanctioned addition seals a new ID and reopens that point without using a review round. A showing case is proof of the required property, not the entire finding; an unsuccessful repair or extra-round request must account for that property and its construction.

### Role-stage selection and step-local authoring

The composition manifest declares section audiences for marked operations and `all` for unchanged authorized closeout. A capsule keeps the whole selected role and the stage's common/matching-role text, not every role's method. Inputs, whole results and all-stage boundaries remain capsule obligations. Named step-detail references provide formats, command options and inspection method at their named step; a surviving heading does not prove a moved substantive rule still stands there. Curator serving-build/no-self-producer constraints stand inline in orientation's Curator-only section "Bind curation to the serving build"; curation and recovery point to that section.

The shared STE-inspired profile is the single writing guide for new or revised invariant statements, family guarantees, history reasons and walkthrough prose after adoption. It preserves actor, applicability, triggers, quantifiers, negation, conditions, exclusions and exact source/evidence identities. Independent non-author comparison and concrete conforming/violating/boundary cases precede a `clarify` judgment; real changes use the existing effect/history/revision route. Word-count/vocabulary heuristics approve no meaning. Clearer wording is not proof that meaning was preserved, and frozen records/closed history are not cosmetically rewritten. Migration procedures link the guide before their waves.

Worker marks only completed matching own build/evidence steps; Curator only its completed curation step; Reviewer only a matching review step after its last round is recorded passed. Missing matching steps are reported and not set. Incomplete, blocked, progress and escalation reports do not mark unfinished work done. Manager sets no step for another agent and retains status/acceptance/publication. Worker/Curator stop after three unsuccessful own repairs of the same check/finding and tell Manager; this local stop is distinct from product review-record try counting.

Reviewer records memory begin/result with `reviewKind=memory`: separate sealed reports, findings and count, the same limit, no code-state reset, and Manager-recorded architect/developer approval beyond it. Leaf verdicts are written in the handover's local `role-reports/` folder (collected to `notes/reports/`, while other seams and plan reviews write under `notes/reports/`), and a memory `verdictRef` names an existing file as an absolute path, `role-reports/<rel>`, or `notes/reports/<rel>`. Under `OM-6` in `criteria/onboarding-memory.md`, memory review also requires a signed whole-document verdict with base and candidate `knowledge_read(view="dependent", staleOnly=true)` receipts for every `memory_quality_check` report-only pre-base-stale dependent confirmation and every `deferral_lifted` row.

## Clean sync and direct repair ownership

When the master line moves, Worker runs its supported leaf sync. If no path changed on both sides, Worker reruns focused tests and reports the code and memory pair to the Manager; mechanical checks derive again, and for a changed pair the Manager obtains the existing Curator's refreshed dependent-document read before routine closeout while keeping the existing review. No new freeze goes to Reviewer and no round begins. An overlapping path or a failing focused test instead needs the exact repair and one look by the same Reviewer. Native memory conflicts still go to Curator for content and Manager for capture, verification and staging before Worker continues the supported transaction.

Worker repairs a sealed finding directly in its own task files. No plan, account, census, approval or Manager go-ahead precedes that repair. The supported whole commit check and the freeze remain required. The freeze gives each repaired finding its own ID, cause, files and line ranges, discriminating failing-before/passing-after test and result; unrelated changes are listed separately. After code PASS, the direct Curator handoff carries those same entries and changed paths.

Reviewer receives no freeze and opens no round for a clean sync with passing focused tests. For a repair freeze, Reviewer checks every finding against its own report entry and returns missing entries to Worker without counting a round. This intake return does not turn an executed fix-verification into a record-only repair or waive the settings limit. Code and memory lanes remain separate; Manager retains the gate and publication.

Manager operates under an explicit three-way authority split: it decides leaf order, starts/replacements, operational problems, ordinary readings within the promise, pre/post-landing checks, delegated integration, construction/evidence/scratch setup and crew/helper script fixes, one infrastructure-failure rerun and untouched-file check carryover, behavior-preserving test/fixture/catalog repairs and post-approval bookkeeping, precedent-covered matters (a case reservation covers only what it names, and role decisions stay with the Manager), skeletons filling planned gaps, and routine paired closeout under standing series authority covering all masters including standalone masters (requiring passing code and memory reviews, passing listed final checks, a clean preview, an unwaived evidence map and zero stale dependent-document rows from the Curator). It sends to the Architect first reports and qualifying skeletons, requirement changes, beyond-settings rounds, unconfigured step-ups, second same-kind infrastructure failures, outside-worktree/scratch/task effects, non-routine closeouts (waived/environmental/substituted evidence, open scope, or Architect hold), and sprint-line pushes, pull requests, main landings and releases. The five developer-decision categories stay with the developer.

`capsule-budgets-current.json` keeps authored per-role capsule ceilings, the step-detail ceiling and the digest ceiling separate from its generated `derived` measurements. `mcp/.venv/bin/python scripts/renew-instructions.py` renews those measurements, passage bindings, pointer wording, manifest audiences and steps, and declared package copies. Renewal checks capsule, detail and digest sizes against their ceilings; source and template sizes are measurements, not individual-item ceilings. Canonical sources remain the owners; the packaged copy adds no permission.

## Retained Evidence Context

Knowledge curation authors the obligation and its scoped judgment. The product supplies the revision's writer stamp and state. A closeout records an eligible memory review in history only for the candidate it closes.


### Blocking Memory Review Directives Guidance

[operations/review.md](operations/review.md.md) points blocking memory reviews to [reference/review/rounds-and-late-findings.md](reference/review/rounds-and-late-findings.md.md) (`#memory-directives`), which defines the `RepairDirective` table and `record_review` enforcement without increasing Turn-0 wire-token ceilings.

## Evidence

### Repo-Internal References

- Repository foundation is regular work in the real Architect task with its actual enclosure; onboarding is optional input and no incidental code delta is required. [21]

- The foundation entry receives the repository identifier, resolved context, scope, sources and current knowledge state; onboarding is optional, no incidental code delta is required, and a missing task is reported. [26]

- Bootstrap reports the foundation state and names starting the Architect as the next step; it can finish with `not-recorded` and claims no foundation. [29]

- The bootstrap operation writes user settings in step 4, initializes the memory root in step 5, reads what the baseline will carry in step 6, adopts the baseline in step 7, and reports the knowledge foundation's state in step 8. [31]


- The procedure these carriers delegate to, and its own statement that there is no taskless entry to it: a curator's authoring seat is opened on a task document, and reading the knowledge state before such a task exists stays with the bootstrap seat. [34]


- Authored migration prose uses the shared writing profile, and proposed rewrites receive independent meaning review before the normal writer publishes. [91]



- Normal knowledge authoring uses the mounted knowledge_write or the admitted serving-build command-line writer; only the tool and input class of a covered correct write admit open manual recovery, and the derived index is never edited. [24]





- The mounted knowledge_write and the admitted serving-build command-line writer with the task contract are the permitted writer routes. [27]




- The step-local ingest detail supplies the writer outputs, serving-build binding and ingest-report pointers, on-demand worklist resolution, and direct `commit: true` invocation (reserving `commit: false` for exploratory checks). [35]


- The Curator role and orientation operation keep the writer boundary and serving-build binding for deciding and writing memory, while the curation operation keeps the writer-output and no-Git boundaries. [36]




- The Curator reads the actual written, planned or refused report state and keeps a partial or refused handover partial. [37]

- A covered correct-input refusal follows the same-tool ladder for that tool and input class, with owner notice, provenance and working checks. [38]

- The Curator report carries writer-report state, written record and entry identifiers and paths, history rows, refusal reasons and explicit family coverage. [39]



- Shared role-capsule routing doctrine is canonical here, with `composition-manifest.json` as the routing metadata authority. [42]



- Current supplied role/operation, Projects scope, bound tools and execution/semantic separation. [52]


- This source owns the route’s Investigator selection or execution boundary. [57]



- The Curator reconciles one leaf's intent and implementation, writes and checks its affected memory, and hands over the structured coherence record. [45]



- The Manager decides its leaf gates and retains closeout, integration, status, acceptance writes and landing order. [46]




- The Worker implements one selected leaf's approved primary requirement under its handover. [47]



- Bound curation intake and capabilities, including the writer-output and writer-ownership boundaries. [54]




- Normal full curation checks include the Manager-leaf-closeout stale dependent-document `knowledge_read` and run until the raw status is ready for closeout, with coherence completed before closeout. [55]



- A missing tool or unadmitted capability is reported with what remains unwritten; a correct-input refusal of a covered write follows its recovery ladder. [56]

- The review budget is settings-owned: `orchestration.loops.defaults.maxRounds` is read when a round begins, and the `task_doc` review state carries the task's limit and approved extra rounds. [58]

- Normal leaf starts use one role_start per stage: Worker at build, Reviewer at the freeze and Curator after code PASS. The Worker's freeze notice and the Reviewer's code-PASS notice go to the Manager first; the seats then exchange handovers directly. [63]


- Curation writes files: without `--commit` ingest plans and writes nothing, and `--commit` authorizes file writes, never a Git commit or acceptance. [65]


- Verification of repaired findings stays on the items raised before; settings govern ordinary rounds and Manager-recorded Architect or developer approval is required beyond them. [73]




- Native start, finalize and abandon publish task stage and its parent mirror; Manager avoids a redundant status write while retaining explicit corrections and organizational-master completion. [78]




- The Curator reads the shared writing profile before drafting statements, guarantees or history reasons and compares meanings independently before publication. [81]




- Operation sections carry role-audience markers, so a capsule keeps the stage's common text and the sections for its own role. [82]




- The Worker marks only its own completed build and evidence step, never review, curation, task status or acceptance. [83]




- The Curator marks only its completed task-document step; incomplete, blocked, progress or escalation reports mark nothing done. [84]




- The Curator decides and writes through the starting server or its serving-build CLI; leaf source never produces leaf memory, and nothing is installed or unguarded. [85]


- The Reviewer marks its review step done only after its last round is recorded as passed. [86]



- The Manager sets no step for another agent; a Worker repairs a sealed finding without the Manager's plan or go-ahead. [87]




- The review operation keeps memory reports, finding identifiers and pass count separate from code state, under the same pass limit and with Manager-recorded approval beyond it. [89]



- Leaf sync and repair rules own clean sync (including pair reporting for Curator refresh), and the implementation operation owns the direct repair/evidence path. [92]



- The review operation owns missing-entry return without a round. [93]



- The Manager role owns its three-way authority split, standing routine paired closeout, precedent settlement (with non-reclaiming case reservations) and Architect/developer escalation boundaries. [94]




- Before any new-leaf start, the Architect asks once "go, or review first?" and records review-first or go with agreedRevision; planned review creates no task workspace, first Explain creates its own workspace, and the state stays intent-review-open until go. [95]


- The reconsideration-row subsection of the writer's input sections. [1]

- The decision section's reorder refusal. [2]

- The no_invariant-row subsection of the writer's input sections. [3]

- The decision-record section of the ingestion reference. [4]

- The admission section of the ingestion reference. [6]

- OM-4, the reviewer's admission-plausibility criterion. [7]

- The planned-row history form in the writer's input sections. [8]



- The Reviewer's declaration check inspects `expectedKnowledgeEffects`. [9]





- The onboarding-row history form in the writer's input sections. [10]

- Both evidence forms, and the facet authored beside the statement draft. [11]

- The views, the informational list and the migration pass. [12]

- The writer's input sections write a target's `incidental` role as `support`. [13]

- The family-routes subsection and the command it names. [14]

- The knowledge-files section describes the files the Curator's writer creates from the entries. [15]

- `incidental` has no spelling in the file format. [16]

- Family coverage is authored only where evidence and intent justify a joint obligation, with the family's own guarantee, members, routes and admission; a member change prompts a fresh examination, and the family is read back through `knowledge_read`. [17]


- The canonical per-target rationale section. [18]

- The template is the producer's contract, and each target element is `{path, locator, governing_route, rationale, role}`. [19]

- The step-local Curator ingest detail requires an authored rationale for every target. [20]

- The foundation facts the Curator reports in its foundation-reports section. [23]



- The Manager owns the Git transaction, and the same task and Manager ownership applies to foundation work. [25]


- The Curator report carries foundation facts, examined/unexamined scope, per-record outcomes, written/no-write state and remaining/partial work. [28]



- The bootstrap role's prohibition: the seat authors no knowledge records, runs no knowledge writer and does not organise their production. [30]


- The Bootstrap failure-state detail keeps not-recorded, recorded identity, unusable and refused admission distinct; these are reported rather than authored around. [32]

- The bootstrap operation's completion facts carry the knowledge foundation's recorded identity, or the named state showing it is not recorded. [33]


- The knowledge read route binds the assigned memory tree with automatic code-tree pairing across 12 views (including `curation_bundle` as Curator's default leaf intake returning `markdownReport`/`report` in `use.md` and `commands.md`), returns text-bearing `impact`, `search`, and `records` rows plus compact `dependent` triage, and reserves native file opens for source code, tests, briefs, and uncarried documents. [40]


- The shared acceptance frame defines the builder's mandatory acceptance block for its one primary requirement revision. [48]

- Core acceptance doctrine has the independent Reviewer judge the exact manifestation as accepted or rejected with its own rationale. [49]

- Lifecycle publication and recovery carry the actual code/memory outputs. [50]

- The history-row sections: items, the rationale cover, the governing row of a changed invariant, and a family's one governing row. [51]

- The decision-lifting duty: turn each developer ruling and requirement-packet choice that still constrains code into a decision record; task-only choices remain in the task. [5]


- Current router explicitly supports nine roles including Consolidator and Bootstrap, selected role plus operation and no injected shared core. [59]


- Role compiler scope distinguishes ambient launcher core from dispatched role composition. [60]




- Launcher wire vocabulary retains system-specialist as an alias of Investigator. Anchor: `LauncherRole`, `RoleSelection.canonical_role_id` [61]


- Canonical skills and the single package-serving target come from generated-copies.json through the shared parser; skill_targets projects that declaration rather than a separate TARGETS tuple. This is source authority, not a sync verdict. [62]

- Report-only admission does not perform or complete the normal authoring pass. [64]



- CLI exposes contract/list/authorization, file-write commit, JSON and crossing arguments, with no settings option. [66]

- File writer parses the handoff for every operation and target parsing invokes rationale refusal. Anchor: `write_knowledge`, `_targets` [67]

- Families use records and external documents use card references; the `family` and `external_sources` entry keys are not read. [68]

- History preserves governing changed rows and replacement covers. [69]

- The retained repository-context admission helper refuses `enclosure_in_scope` for a resolved enclosure; current foundation authoring is separately admitted inside the actual Architect task/enclosure through the task-contract knowledge-ingest/knowledge_write route. [72]

- Normal curation runs full `memory_quality_check` (scoped checks never substitute), with coherence validated before closeout and no later-tree recertification implied. [74]


- Normal source-bound onboarding, membership and record judgments. [75]

- Non-author second-reader review of curated knowledge (OM-2). [76]

- Named report/refuse policies instead of blanket exemptions. [77]


- The composition manifest declares section audiences for marked operations and `all` for authorized closeout. [79]


- The Curator's memory handover follows the separate memory review lane and receives memory findings or a passing verdict directly from the Reviewer. [88]


- The shared writing profile requires an independent non-author meaning comparison with conforming, violating and boundary cases before a rewrite is classified or published. [90]

- Raw quality status is preserved; stale coherence rewrites combined status, current coherence sets readiness without rewriting it. [70]

- Named step-detail references declare the step at which their role reads them, as the Curator's knowledge-ingest detail shows. [80]

- The manifest declares the every-role digest separately, delivered once beside the capsule in the first message and not composed into it. [96]

- The writer section names knowledge-ingest or mounted knowledge_write under the task contract; when trusted CLI authority settings cannot publish a raise, the same hand-off goes through mounted knowledge_write with absolute contractPath, absolute handoffPath, handoffName and authorizationRef (and direct commit: true when ready, reserving commit: false for exploratory checks). [22]

- The manifest composes the selected role followed by its operation and keeps shared core blocks out of that instruction stream; the shared digest accompanies the capsule in the first message. Anchor: `composition_order` [53]







- Launch-time resolution chooses permission mode. Core authority assigns the post-start feature check to the starter. [97]





- The source template gives the conflicting-dependent crossing request. [99]

- Reviewer manuals specify blocking memory `directives` in `operations/review.md` and `#memory-directives` in `rounds-and-late-findings.md`. [100]

- Consolidation leaves (`consolidationList` present) start Consolidator together with a held Reviewer via `role_start_set`, and Consolidator's memory freeze handover releases the held Reviewer. [101]

- Pre-publication validation refusals write no memory file or question (`writer.py:246-254`), whereas external task questions appended during a `raise` batch before a later memory-file refusal remain durable in `questionsPublished` (`report.py:201`) and `writeManifest.external_written`. [102]

- Ordinary onboarding requires a current source-bound `updated` or `no_impact` row, with `updated` requiring a counted card change and sourceless rows valid only in closed history files. [103]
