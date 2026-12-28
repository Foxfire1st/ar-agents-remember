# MCP Tool Payload Adapters

## Governing Overview
[overview](../../../../../overview.md)

## Purpose

`mcp/tools/` is the domain-organized payload-adapter package between MCP registration and the application services that implement Agents Remember operations. Its facade preserves a shared import surface for builders and protocol constants; an exported builder is not necessarily an advertised tool. Most builders forward typed inputs to their responsibility-owning application entry point and return through `base._tool_payload`. The package is not globally pure: application calls can perform authorized mutations, the shared response boundary records calls, and the knowledge and enclosure-adoption modules also compose selection, validation or approval-sensitive results.

`PUBLIC_TOOLS` has one definition in `models/tools/public_roster.py`, re-exported unchanged through `base.py` and the facade. Keeping advertised wire vocabulary in the model layer avoids a downward dependency from models into MCP and avoids a second roster that can diverge. `TRANSPORT` is `stdio`; `RESERVED_TOOLS` is empty. The present ordinary roster contains 44 names, including `knowledge_write`, `user_settings_init`, `citation_note_revision` and `explainer_control`; preceding 41/42-name source epochs stay historical; `retire_child`, `role_start_set` and `direct_execution_grant` remain declared, and older39/41 epochs are historical; the historical 61–66-name inventories remain historical.

## Hot Path Summary

The reader adapters preserve their individual result shapes. `core.context_packet_payload` keeps the full builder as an internal/CLI/dashboard route and finalizes its slim version-3 projection; do not describe the slim answer as all resolver settings or assume this adapter logs omitted full context. `read_ar_files_payload` preserves canonical reader/task scope and refuses removed/object inputs before delegating to card-location naming and the bounded source file brief fitter, which can deliver fuller rule text or compact pointers with saved freshness. `knowledge_read_payload` resolves optional `memoryRoot` and worktree-relative locations via `application/knowledge_read_defaults.py` before refusals or checkout-epoch checks, delegates marks row assembly to [`knowledge_views/marks_rows.py`](knowledge_views/marks_rows.py.md) and mounted `record` list/formal-evidence/compact bounding to [`knowledge_views/record_compact.py`](knowledge_views/record_compact.py.md) (compacting `formalEvidence` on `INV-*`/`FAM-*`/`ASM-*` by default while preserving full `FCL-*`/`PPK-*` details), and reuses its exact selected epoch for ID/kind/state/location projection and projected page sizing; a moved checkout refuses instead of mixing snapshots. `knowledge_diff_payload` keeps the full comparison in a caller-readable report and returns trees/counts/bounded changed-record names/report location. These adapters acquire no semantic verdict authority.

The composed model-owned ordinary roster has 44 names, including `user_settings_init`, `citation_note_revision` and `explainer_control`; the pre-sync R11142-name account is historical. The payload facade still delegates typed requests and whole-result completion rather than becoming policy authority. role_start_payload and role_message_payload keep the addressed target-role context through _tool_payload completion and reset it in finally, with held projections supplied explicitly. This fixes message observer context without changing id resolution, target-role arguments, sender receipt custody or registration ownership.

Registration constructs the request for the domain builder; the builder delegates behavior and passes the result to `_tool_payload`; `application/tool_response.py::complete_tool_response` validates and enriches the whole result through the model-owned finalizer, then shapes and records the answer actually delivered to an agent. Registration order is intentional. Flat declarations and builder-side parameter objects remain distinct; approved structured requests are exceptions to the flat-signature convention.

> **Retained historical source account — superseded by the current route account:**
> Response completion has two stages. `models/tools/tool_response.py::finalize_tool_response` validates against the name-indexed response registry, applies enrichment to declared model fields, and performs its single JSON dump and token-finalization pass. The application uses a supplied compact `answer` projection when present; otherwise it strips envelope fields and truncates lists from the finalized whole result. It then converts the selected answer's `nextStep` to `next`, attaches log information, and measures the delivered mapping against its bound. Whole-result validation, enrichment and logging remain separate from that supplied projection. Oversized answers use a short form. Late log errors trigger another guard, and a failed line append receives one retry; once shortened, the smaller overflow ceiling applies. The completed event records delivered-answer tokens. An active ambient lifecycle receives that event; other calls use the workspace tool-event stream. A log failure is surfaced without deliberately failing the operation.

Response enrichment preserves a producer-supplied recovery `nextStep` before deriving guidance from the response's explicit contract path. If no recovery step exists, the exact call argument supplies only the preview approval-stop hint. Guidance naming an artifact is withheld when the response has no address or any guidance spelling contradicts the response's address. Equality or the contract's immediate containing directory is accepted, not arbitrary ancestors. Guidance with no artifact address can remain. This path neither reads an ambient lifecycle enclosure nor automatically resumes an awaiting lifecycle. The answer carries no notifier banner field.

`context_packet` and `read_ar_files` obtain a reader-scoped configuration from the supplied repository and optional exact task context before calling their application owners. `server_info` reports configuration, serving-build information, the answering process and its way of serving under `serving` (`own server`, `seat server` or `fallback`, with its process id and a fallback's reason or a seat server's socket and open sessions), the loaded build's currentness against its package files under the process's own running-server role, a bounded inline `runningServers` summary (`count`, `staleCount`, `roles`, 5 `recent` entries, while the full running-server list stays in the validated payload and daily log), and an optional actual agent binding; it does not return the public roster. An own server, a seat server and a fallback all answer through `core.server_info_payload`, so the answer has this shape in every way of serving.

A citation-fix legacy refusal retains its central code and conversion message in the caller-visible projection, not solely in a full-result log; converted status counts and bounded entries stay unchanged.

The facade exports `ExplainerControlCall` and `explainer_control_payload`; their master-Architect authority and report custody remain application-owned. An explainer-bound process adds its four tools to the ordinary roster.

## Construction And Ownership

direct_execution_grant_payload shapes the strict result and the pure facade exports it. Payload/import/registry membership is not authority; caller and store checks stay at the application/kernel owners.

The present facade groups retained core/context/install, knowledge reader, memory, worktree/direct, explicit enclosure adoption, task/reopen/finalize/coherence/queue and native role-agent adapters. role_agents.py::retire_child_payload adapts receipt-tracked retire_child to cli/role_retire.py::retire_native_seat; original starter and active-turn interruption authority remain owner checks. structural_agent.py/dispatch adapters and exact-id terminal/readiness/inbox/nudge/split-gate/block/wait adapters are absent, not internal calling alternatives. Removed benchmark/providers/capsule_serving/leaf_ref files are not tools-directory owners. No adapter polling replaces the removed worktree-status wait.

`mcp/registration/` owns declarations and their order; `server.py` is described by that registration package as process wiring. Its present ordinary registrar tuple contains nine tool-family registrars, while `capsule_serving.build_skills_extension` constructs the SEP-2133 `SkillsExtension` passed to `MCPServer(extensions=[...])` at construction time. The skill surface provides `skills/list`, `skills/get` and ordinary skill-file resources. `skill://index.json` is this server's separate convenience discovery resource. Optional directory reading is neither implemented nor declared. Serving skill text does not activate a skill, grant permission or turn server text into trusted local-file instructions. The former capsule and skill-catalog payload builders and their corpus-override seam are historical, not current MCP tool capabilities.

> **Retained historical structural/terminal account — these adapters are absent at both the base and current tree; consult this account only when examining that retired source epoch:**
> Structural dispatch is addressed by canonical task document and role, with a complete brief. The registered contract distinguishes a proven plane-hosted caller from an ambient launcher without a hosted identity. Hosted callers require authorized direct-child scope; ambient launches have no parent seat but still validate role against document altitude. A present stale, invalid, mismatched, unbound or unauthorized plane identity must refuse rather than switch to ambient mode. Harness selection, runtime identities, readiness, initial brief pinning, delivery correlation and retries remain private control-plane concerns. The adapter itself delegates the request and an override-built runtime to the structural application owner.

> **Retained historical source account — superseded by the current route account:**
> `role_start`, `role_start_set` and `role_message` are separate native-role adapters over the Paseo role functions. Single starts and messages carry the target role through a context variable around response completion and reset it in `finally`; an agent-id message can instead obtain the role from the resolved recipient receipt. The set adapter has no single target-role observation and delegates to `start_leaf_set`, whose owner restricts the operation to the owning Manager and checks each seat's existing start scope before preparation. The role caller owner requires the tool server's real agent binding and a configured bridge runtime. This supersedes the old codebase-wide claim that caller identity is always self-declared. The internal terminal retirement API still explicitly accepts an actor session id.

> **Retained historical structural/terminal account — these adapters are absent at both the base and current tree; consult this account only when examining that retired source epoch:**
> `terminal.py` now forwards to `application/terminal_tools.py`; it does not own the old dispatch implementation described by the EFA/HFX layout. That application owner rejects retired caller-controlled spend fields and maintained spend environment overrides, and refuses the old context/submit brief contract before settings, catalog or spawn work. Settings remain ordinary terminal-spawn spend authority: role/level settings precede spawn preference and detected defaults, harnesses resolve through the effective registry, and configured service tier refuses because terminal spawning cannot apply the Paseo feature channel. Native settings selections use structured launch resolution and runner-side dynamic validation; configured non-native harnesses retain their explicit registry mappings. Normalized native choices are not reconstructed as free-form session commands. The historical live-launch-conflict and hosted protocol requirements remain important intent, but their complete serving paths were not adjudicated here.

> **Retained historical structural/terminal account — these adapters are absent at both the base and current tree; consult this account only when examining that retired source epoch:**
> The internal retirement owner resolves both target and actor before returning `already-retired` for a terminated target; this idempotent return precedes policy checking and does not stamp retirement again. A live target is authorized using bound task/role topology, with policy failures returned as `retire-refused`; successful retirement records closure and a seat event and surfaces stranded inbox rows. Rename changes the display label and emits a rename event; it does not change role. The inherited authority account includes owner-never-self-retirement, same-master manager execution/reviewer scope, same-sprint architect plan-reviewer scope and portfolio-wide orchestrator scope; exact authorization remains the retirement-policy owner's responsibility.

Worktree adapters forward start identity/bases/execution, attach/status task references, contract-addressed sync, pause, closeout, integration, landing, operation control, cleanup and abandon to their application owners. Sync carries `MemorySyncChoice` and one paired `SyncResolutionInput`, preserving action and authored reconciliation input together. Closeout apply forwards approval and typed corrective catalog dispositions unchanged. The adapter neither reconstructs a journal from a queue row nor interprets scheduling as authoring permission. Recovery, source-pair admission and publication decisions belong upstream. Pause, integration, checkpoint landing and landing-recording use distinct operation names and delegated entry points; their separation here is not proof about every downstream publication path. Direct landing has its own adapter and request owner.

Explicit enclosure adoption is present and advertised. Its adapter confines the contract and expected worktree-group paths to coordination authority, computes a preview, and defaults to dry run. Apply requires approval and a nonempty publication-request id matching the freshly computed preview; a changed preview or interrupted publication returns structured recovery. It delegates adoption to the lifecycle-enclosure services rather than allowing readers to adopt implicitly. Its stated removal condition is an explicit inventory with no readable enclosure lacking an addressable locator and root manifest.

Task-document and reopen builders forward to task-domain application services; `task_doc_payload` catches `TaskDocError` and converts it into a structured `{ok: False, code: ...}` refusal while letting unexpected exceptions propagate, and `worktree.py` similarly converts narrow typed domain errors on `worktree_status`, `worktree_closeout_preview`, `worktree_closeout_apply`, and `worktree_checkpoint_landing` (`SourceLineageRefusal`, `LandingCommitCheckRefusal`, `CommitPublicationRefusal`, `WorktreeTargetResolutionError`, `ValidationError`, `CloseoutQueueError`, `IntegrationBranchAuthorityError`). The adapter accepts `operation` as a string; it is not the authoritative validator or inventory of task operations. Task authoring is independent of queue activation. Curator coherence delegates a typed request to its contract-owned application authority without adding aliases or publication policy. Closeout queue is a thin adapter over a disposable projection; scheduling and persistence semantics belong to its application owner. The three memory-quality adapters forward synchronous, start and poll DTOs to one controller and use the same response name; they do not reproduce wait, capacity or poll-error policy. Each retains the whole application result beside an answer projected by `application/memory_quality/answer.py`; the common boundary guards the delivered mapping and records the whole material where logging succeeds.

The registration family imports the read, diff, integrity and write operations directly. The writer answer uses `compact_write_answer` (`COMPACT_WRITE_LIST_MAX = 3`-entry caps on problems, violations, notes, written, and removed with exact total counts, truncation flags, grouped `problemsByField`/`violationsByRule`, adaptive refusal bounds, 140-char note shortening, and `recordsSummary`/`evidenceSummary`) beside its full report. `knowledge_read` selects a caller-named converted memory root holding `knowledge/layout.json`, then selects the derived index of its current tree state. The namespace is server-owned. Missing roots return `selected_input_unavailable`; existing unconverted directories and database files return `legacy-format` with conversion guidance. There is no database-path fallback and no mounted projection destination. The family does mount an authoring builder: `knowledge_write` shares the command's plan, write, refusal and report behaviour and the same leaf, crossing and wave target selection, and commits no Git. Records and assessments are attributed data; this route must not invent classifications, effect labels, drafts or decisions to resolve ambiguity.

Read admits twelve views: `source_context`, `invariant`, `family`, `record`, `records`, `impact`, `search`, `weakness`, `dependent`, `writers`, `consolidation_proposal`, and `curation_bundle` (dispatched early before `resolve_memory_root` / `_select` for leaf contracts via `application/knowledge_curation_bundle/view.py`). The `records`, `impact` and `search` query views delegate through `knowledge.py::_one_view` to `application/knowledge_queries.py::run_query_view` so `mcp/tools/` retains only `_tool_payload` choke-point modules. The `writers` view uses writer aggregates (including five consolidation outcome columns: `consolidationKept`, `consolidationCorrected`, `consolidationMerged`, `consolidationRetired`, `consolidationUnresolved`) instead of individual record rows, and `consolidation_proposal` builds candidate consolidation families/rules scoped to an optional `masterId`. The first three use tree-bound paging; `weakness` and `dependent` use bounded lists with `rows:<n>` mark cursors. The unpaged `record` view takes a `recordId` text identity and returns a bounded link-state, timeline, count and location projection without record prose. Ordering is validated before opening the tree; the default applies only when the caller supplies none. Selection and indexing failures map to named refusals, including index-key mismatch and a named repository root that cannot resolve a code tree. Anchor-context construction can complete a caller root with its current Git tree, or use the workspace when neither half was requested and a tree is available. Git resolution has a 20-second timeout and validates a 40- or 64-character hexadecimal tree id. This context-completion step is distinct from paging currentness: a fresh walk binds only the requested `codeTreeId`, and a continuation restores its bound tree. With no requested walk tree, the pager clears source resolution for the walk rather than treating resolved HEAD as currentness evidence.

Converted reads delegate to the shared pager. Continuations bind memory selection, policy/version, subject, ordering and code tree; mismatches refuse. Unheld seeds return `selector_absent` rather than an empty complete view. Path source-context reads and leaf continuations use the family-complete leaf path; family seeds have their own resolution. Nondefault ordering is refused for a fresh leaf read. Leaf selection preserves its shared manifest/selection machinery with published intent, while invariant responses name containing families. Tree/index state remains visible, partial indexes remain explicitly incomplete, and post-selection refusals include the memory tree and threshold. Page rendering measures fixed tree/index fields and prepared extras with the page. Proof entries identify recorded evidence, not successful tests or established invariant truth. Currentness is prepared for candidate records and cut to the answer; the documented currentness failure set becomes a failure document rather than a fresh read refusal. This is narrower than a promise to swallow every possible exception.

`knowledge_diff` compares knowledge files across memory Git trees, or the working tree when no after revision is supplied, with optional record/path narrowing. It groups raw patches by record/source and does not infer semantic effects. It refuses a directory below the repository root with guidance naming the root, absent narrowing selections and unavailable/unconverted inputs. The internal comparison retains its declared per-file patch bounds. The mounted answer instead names compared trees, counts, bounded changed-record names and a caller-readable comparison report; raw patch groups are not carried inline.

Integrity selects a memory/code root pair, optionally completing missing roots and the memory base from a leaf contract. Insufficient input, unreadable contracts, unconverted memory, nonexistent code roots and unreadable validation inputs return named refusals. It runs the knowledge validator over working files and supplied bases; without bases, the recorded contract is anchor path-existence checking. It adds the latest persisted leaf worklist when a contract is supplied rather than recomputing that worklist. Counts and the whole-result violation list include the full validation result, with refusing violations before report-only findings. The delivered status projection (`_integrity_answer` -> `application/knowledge_integrity_answer.py::integrity_answer`) keeps at most 10 violation entries with the full list count and truncation flag when shortened, summarizes family route rows into counts (`familyCount`, `byStatus`, `routeUnassigned`, `routeless`, `differs`), and keeps worklist summary metadata without inline `items`, leaving full route rows and worklist items in the daily log and `agents-remember knowledge-routes`; the common answer guard still applies. The whole result separately sets `violationsTruncated` against the 20-entry general list bound even though it retains every finding. The validator body itself writes nothing and opens no database; the common response boundary can still log the call.

Citation repair delegates through the application authority (`application/memory_tools.py::citation_fix_tool` -> `application/citation_fix_converted.py::converted_citation_fix`) and translates `ConfiguredContractAuthorityError` into a named refusal requiring developer decision. Its current builder retains the whole result and supplies a compact status answer via `application/citation_fix_answer.py::citation_fix_answer`: successes carry repair counts, converted authoring summaries (`authoringSummary`, bounded `rewrittenSidecarsSample`), and `judgmentByFile`, while failures add slim actionable entries capped at 10 per selected list (`TOOL_ANSWER_STATUS_ENTRY_MAX`). Failed converted results project stale, unreadable-sidecar and authoring-refused entries; old-format inputs carry central legacy-format conversion recovery (`carry_legacy_refusal`) rather than a legacy repair list. Migration answer helpers are removed; the legacy 50-entry `_bounded_citation_fix` and `_bounded_lists` helpers (`MAX_INLINE_CITATION_ITEMS = 50`) remain defined in `mcp/tools/memory.py` as retained uncalled legacy helpers superseded on the public delivery path by `application/citation_fix_answer.py::citation_fix_answer`. Finite multi-card selection belongs to the registered `documents` operand and application scope validation.

Runtime installation forwards the run's `RuntimeInstallRequest`, including its experiment input and selection provenance. A dry run files no per-call report. Executed installs write the full result before compacting it; the compact answer keeps the declared `runningServers` and `dashboard` fields. Carryover plans likewise file no per-call report; apply files the full result before returning decision-grouped and carried paths. Carryover accepts approval intent/review selection without a commit-message parameter; it writes the converted recovery worktree but makes no commit. Both plan and apply now pass their whole result to `_tool_payload` and a separate `answer=compact_carryover_payload(...)`; completion/detail custody is not the compact answer. The local compactor omits raw `candidates`, `carried`, `conversion` and `publication` from the answer, carries publication guidance as `next.summary`, and adds `reportPath` only for apply. Plan files no per-call report; apply files the full result before compaction. The local compactor retains those path lists whole; shared response completion supplies list truncation and answer guarding rather than a separate 25-entry adapter cap. The report primitive uses `temp/tool-reports/<tool>/`, prunes on writes to five retained files and seven days, and applies its implemented password-pattern redaction; this is not evidence of universal secret detection. Shared answer logging is a separate mechanism from these bulk reports.

## Invariants And Boundaries

The advertised roster, ordered declarations and public response-model subset must agree; retained internal models are intentionally excluded from the public subset. A roster echoed by a payload could never establish that declarations match. The inherited live-server inventory lesson remains valid, but this proposal does not claim a fresh live comparison or retained test acceptance.

All builders examined use the common response boundary. Whole-result enrichment belongs on declared model fields before serialization. Model validation and whole-result token finalization do not describe the entire final agent answer: application shaping, logging fields, guards and delivered-token observation follow. Status vocabulary belongs to model-owned wire aliases and should be typed at producers; flexible provider-owned detail is not permission for arbitrary package-owned fields. Request admission belongs to declarations and operation owners, with the explicit knowledge and adoption compositions described above. Keep behavior in its responsibility-owning domain rather than rebuilding a mega-facade or duplicating policy in adapters.

Inherited read-boundary doctrine protects local branches, HEAD, working-tree files, index, task documents and requirement packets; Git reads use optional locks disabled. Its named allowances are runtime caches, recorded-comparison reports/captured objects and a review pin, closeout-preview worklists/quality reports/judged-tree objects, and one explicitly requested configured-upstream fetch. That fetch allowance covers objects, remote-tracking refs/reflogs, `FETCH_HEAD`, followed tags and Git housekeeping, not local branch/index/worktree changes. Unrecorded captures belong in scratch, directory creation is restricted to admitted files, and an operation unable to keep its boundary must refuse rather than choose another write destination. These are retained semantic requirements, not a whole-call-path verdict from these adapters. In particular, the current shared response owner also writes call logs, so the old list is not a complete observed account of all present response-side writes; no new allowance is adjudicated here.

Gate-log reclamation is owned by `controlplane/gate_decisions.py`, reached through the application decision owner, rather than by this tools route or the former application-local helper. It asks the non-raising ownership predicate, then suppresses `OSError` and `ValidationError` around compaction only. Decision append, cancellation cleanup and expectation completion precede reclaim and are outside that suppression. Ownership selects the reclaiming process; lock ownership across selection/read and rewrite provides safety. Undeclared processes can satisfy the ownership predicate, so process declarations alone do not prove safety. Preserve the inherited intent that read loops and dashboard timers do not reclaim another owner's log and that reclaim failure does not undo a durable decision; quiet histories can occupy space until owner activity. This source comparison does not certify every store or timer path.

## Historical And Verification Limits

The original card records the module split at `01f503d`, Task-27/28 guidance and turn notification, HFX hosted delivery/spend/retire migrations, EFA argument-object and response-finalization work, L9/L23 package moves, DAG queue/quality work, CLIVE application ownership, LOCR inventory/pause/landing/roster changes, CAPS skill/capsule work and KS/MIK knowledge conversion and paging. These explain intent and prior failure modes; incremental inventories and old module locations do not define the present surface.

Named historical limits remain: EFA-L4's former conformance fixture never produced the stale-heartbeat banner; the later fixture exercised injected fields, and the card says those tests were subsequently removed. EFA-L5's 11.50% gate-snapshot-loss figure is an inherited base-commit measurement, not a present loss rate or fresh regression result. LOCR-L29's self-referential `server_info` comparison, missing landing registry row and later live-order fixture are inherited repair history; the present `server_info` no longer echoes the roster. LOCR-L32's reported 16 layering violations and the old 61–66-name counts are historical figures, not new checks.

TRH/PHA's exact adapter snapshots, correlated delivery receipts, durable inbox/gate interactions, readiness-before-keywords, delivered-plus-log-confirmed completion, explicit unsupported legacy/custom states and diagnostic-only pane/log signals remain inherited hosted-protocol intent. This inspection did not follow every native-host or serving path and supplies no execution receipt for them. Likewise, the card's independent Paseo model/effort/tier validation and requested/observed/refusal provenance were not fully re-established across the launch path; terminal tier refusal and actual role caller binding were confirmed locally. Live-identity conflict mapping, replay guarantees, complete spend-environment coverage and projection synchronization are not freshly accepted here.

KS-L41/L44's caller-owned database/namespace pair, exact detection-run selection and scope isolation describe the retired database-facing route; MIK-L01/L02/L03/L08/L28 preserve family-complete selection, bounded walks, explicit currentness, persisted worklists and evidence-without-test-verdict intent, while their database branch and whole-view project builder are retired. CAPS-L4's corpus override was a test seam of removed payload builders, not a present capability. Original numbered references retain custody with the parent, including stale or inaccessible targets; historical witnesses were not recovered or executed here.

This proposal is source-only at the stated checkout head. The complete supplied card was read in three bounded chunks and its byte hash matched the supplied input hash. No tests, product entrypoint imports, network calls, product tools, syncs, mutations or publication were performed. There is no fresh native-host, build, delivery, landing, memory-quality or acceptance verdict, and no inference of whole-call-path absence from an adapter's missing local guard.

The current source delta on this route is docstring-only: `mcp/src/agents_remember/mcp/registration/core.py` compresses the `server_info`, `context_packet` and `read_ar_files` descriptions without changing the registered builders, their arguments, or the response path. No behavior change is claimed from that wording, and the retained route account above still describes the registered `server_info` call.

## Retained Route And Coverage Metadata

These inherited tables are retained verbatim for navigation and custody. Their status/coverage cells are not a new lifecycle, test, or acceptance verdict.

| Field | Value |
| ---------------------- | ---------------------------------------------- |
| sourceRoute | `mcp/src/agents_remember/mcp/tools` |

## The settings initializer payload

`role_agents.py` builds the `user_settings_init` answer: a preview or one create of the role-harness settings file, with a refusal answered as data — `state: refused` and its code, detail, next action, path and target — rather than raised. `core.py`'s `server_info` reports no harness skill root, and the response-model registry binds the `user_settings_init` tool name.

## Citation preview projection

The memory payload owner routes synchronous citation repair and background preview start/poll. A background start refuses writes, and polling admits no document selectors. The shared controller validates run scope; completed previews retain the existing citation result projection while adding status/run identity. Synchronous configured-authority error handling remains distinct from retained background worker failure.

- **Historical removed-tool evidence, not a current capability:** the declarations that called these builders, which passed no corpus override to the wire surface, are removed at C, so this records a retired shape and no current capability.

The `knowledge_read` adapter routes `writers` through the same selected memory view and delegates aggregation to the application. Its answer includes the writer rows and complete report path. The record view keeps derived revision state and compact writer attribution beside the existing result state.

## Evidence

- **Retained historical source account — superseded by the current route account:** Single-role adapters scope target-role observation; set starts have no single target role; the caller owner requires actual binding and runtime.

- Retired at the fifth freeze d59c3493: mcp/src/agents_remember/cli/paseo_role_caller.py::_caller - the bytes it recorded now occur 4 times in the file, so no single home can be named and it is not given to the likelier one. Retired means the anchor no longer stands, not that the cited subject was deleted.

- Mode routing and background admission stay in the memory payload owner. [64]



- The leaf response the paged tree read routes to, for a path or (since MIK-R05) a family seed, a path's refusal carrying its route chain. [3]
- **Retained historical source account — superseded by the current route account:** Fresh and resumed walks retain explicit tree binding and incomplete-index facts [54]



- A converted tree's projection reads each view whole. [2]



- The read's currentness, at the walk's code tree, prepared once per page with the proofs. [6]

- The request value and the routing, with the worklist fields. [7]

- A converted tree's page carries `proofs`, prepared once per page since MIK-R02. [8]

- A key mismatch is a selection failure. [9]







- The MCP adapter delegates completed-response ownership to the application. [11]

- The application attaches bounded guidance and records the completed result after finalization. [12]

- Wire validation and token finalization consume the enriched model in one serialization pass. [13]

- Public response model registry maps each tool name to a Pydantic model. [14]

- The checkpoint-landing name sits in the advertised tuple immediately after its integrate sibling, with the record-landing name next. [15]

- The stop's name sits in the advertised tuple immediately after its sync sibling, in the working half of the surface. [16]

- Schema tests assert public tool and response model coverage. [17]

- The lifecycle finalizer builder exposes the terminal task finalization tool. [19]

- The linear-half hint delegates to the worktree guidance state machine. [20]



- The `ResponseEnvelope` union of the strict and flexible envelope bases, both of which declare the choke-point fields `nextStep`, `next`, `log`, `logError` and `buildCurrentness`; no banner field is declared. [22]



- The application request owner has only code and memory messages. [24]

- Lifecycle control uses the operation-control payload; explicit enclosure adoption retains its own typed payload builder delegating to the adoption service. [25]

- The removed wait payload builder has no replacement; the surviving worktree builders still delegate the exact typed request and use the standard response wrapper. [26]

- **Historical removed-tool evidence, not a current capability:** The capsule envelope carries its refusal in the same shape as a success. [30]

- The extension's enumeration surface is the `skills/list` method on the registration route, not a builder on this one. [31]


- This server's own index resource, kept deliberately distinct from that method. [32]


- Role-agent MCP payload builders delegate start and message calls to the Paseo role tools while retaining the addressed role in the tool-event context. [37]
> Retained earlier citation wording: - Current imported source owns this scoped route boundary. [37] - - The shared selection and its refusal mapping, which since MIK-R01 also refuses a named root with no code tree by name.

- - A partial index is never presented as complete. [42]


- One registry, TOOL_RESPONSE_MODELS, maps each public tool name to the response model its payload validates against; no separate public subset or internal-compat exclusion remains. [46]


- **Retained historical source account — superseded by the current route account:** Facade exports include adoption and internal adapters; the structural module also adapts native retirement, without adding that builder to the facade. [44]

- **Retained historical source account — superseded by the current route account:** One model-owned 41-name successor roster (42 on the rejected freeze; resolve_context removed), including adoption, native-role, native retirement and knowledge names. [45]

- Whole-result validation precedes supplied or default answer selection, logging and final guards. [47]

- Guidance uses the exact response address, and enrichment precedes serialization. [48]




- **Retained historical source account — superseded by the current route account:** Adoption is explicit, confined and preview-identity approved [50]






- **Retained historical source account — superseded by the current route account:** Skill registrar serves resources/extension methods without tools [59]



- The L111 predecessor model-owned public roster had41 after resolve_context removal; the current ordinary source has 44 (including mounted user_settings_init, citation_note_revision and explainer_control; the earlier 42-name epoch is historical). The payload facade still delegates typed requests and whole-result completion rather than becoming policy authority. role_start_payload and role_message_payload keep the addressed target-role context through _tool_payload completion and reset it in finally, with held projections supplied explicitly. This fixes message observer context without changing id resolution, target-role arguments, sender receipt custody or registration ownership. [60]


- Current facade exports the retained pure payload builders, including role-agent start/message, memory, task and worktree operations; removed structural, terminal, gate and inbox adapters are not facade members. [44]

- Current single literal PUBLIC_TOOLS contains 44 ordinary public names, including mounted `user_settings_init`, `citation_note_revision` and `explainer_control`, and excludes dispatch_agent; native role, retirement and knowledge vocabulary remains. Source census only, no live advertisement, new CODE grade or MEMORY acceptance. The retained base export is the same roster object. [45]


- The settings payload that answers a refusal instead of raising it. [61]





- - A converted tree's citation-fix result is bounded for transport. [43]



- **Retained historical source account — superseded by the current route account:** Citation repair projects selected actionable lists; the retained 50-entry helper is not called by the builder. Anchor: `citation_fix_payload`, `_citation_fix_answer`, `_bounded_lists`, `_bounded_citation_fix` [56]


Anchor: `role_start_set_payload`, `role_start_payload`, `role_message_payload`, `_caller` [52]

- Read carries tree/index state and partial-index completeness. [34]
- Legacy paths and unheld current seeds refuse truthfully. [35]




- The seam that pages a converted tree's read, and the per-page extras. [4]





- Server info reports the agent binding, serving build, and compact runningServers summary inline rather than a roster, and the context-packet reader is task-scoped. [49]
- Integrity validates paired roots, retains all whole-result findings, and projects bounded violations, route summary counts, and worklist metadata inline via application/knowledge_integrity_answer.py. [55]
- The server-info answer without a harness skill root. [62]

- Server info adds the answering process's way of serving and reads currentness under the process's running-server role. [70]
- The inline server-info answer keeps every non-null field other than the envelope fields and replaces only `runningServers` with the compact summary of count, stale count, roles and the newest five. [71]
- In each of the three ways of serving, the answer names its way and process and counts its own server under that way's role, and the call's log lists it. [72]
- Own servers and fallbacks serve through `run_server`, the seat server through `run_seat_server`; both build the server with `create_server`, whose registered `server_info` calls `server_info_payload`. The registration docstrings in `registration/core.py` were reworded (shorter `server_info`, `context_packet` and `read_ar_files` descriptions) without changing the registered call or its arguments. [73]

- Current ordinary model roster has 44 names, including citation_note_revision, nine ordered registrars include explainer control, and the facade exports its DTO/builder; a valid explainer binding adds four tools to the ordinary registration. [63]



- The named refusal of a root with no code tree. [1]




- Converted-tree refusals state the threshold. [5]




- Three delegates serve read, Git diff and tree validation. [10]


- **Retained historical source account — superseded by the current route account:** Knowledge selection and paging replace database-facing requests. [53]

- The writer answer uses `compact_write_answer` with 3-entry caps (`COMPACT_WRITE_LIST_MAX = 3`), total counts, truncation flags, and a full report location. The `writers` branch returns a writer aggregate. [69]
