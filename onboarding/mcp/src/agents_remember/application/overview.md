# MCP Application Layer Overview

## Governing Overview
[overview](../../../overview.md)

## Purpose

Reference maintenance is composed here by `memory_tools` and `citation_fix_converted.py` (`converted_citation_fix`, entering shared per-call grammar, definition, authoring, and working-files scopes): `census_inputs` captures the paired bytes, and `census_artifacts` owns complete artifact addressing and reclamation. The note-revision entry changes one reference note under the leaf contract. Knowledge writing passes candidate code blobs and repository authority into validation, so the shared reference-anchor rule can judge the candidate bytes rather than only a path set. `tool_inline_summaries.py`, `citation_fix_answer.py`, `knowledge_integrity_answer.py` (`integrity_answer`, `summarize_routes`, `summarize_worklist`, and base-unchanged `inheritedOpenHistory` detection), `knowledge_write_answer.py::compact_write_answer`, `memory_quality/answer.py` (`_WORKLIST_QUALITY_FAILURE_CODES` narrowing a non-string `code` before the worklist/gate failure check), and `landing_answer_shapes.py` (`_bound_sync_resolution`, `LANDING_KEPT_KEYS` keeping `detail` on `knowledge-gate-refused`, `_KEEP_GATE_DETAIL_CODES` narrowing a non-string `code` before the gate-detail lookup and keeping `detail` when `state` is `knowledge-gate-refused`, `ruleTotals`, `inheritedOpenHistory`, and `postLandingDebt` on `retire_master` dry-run/apply answers) project large citation, integrity, write, quality, landing, and sync conflict lists into bounded inline answers while keeping full validated payloads in the daily tool log. `knowledge_gate/adapter.py::KnowledgeGate` additionally implements `landing_verdict` returning typed `LandingGateVerdict` (carrying structured findings, stale entries, stale documents, and base-unchanged `inheritedOpenHistory` from `knowledge_gate/landing.py`), and `worktree_tools.py::worktree_record_landing_tool` accepts and forwards `checkpoint: bool = False`.

`mcp/src/agents_remember/application/` composes operations from admitted runtime configuration, canonical task authority and typed requests. It connects source/onboarding reads, converted knowledge, memory quality, task authoring, role launch, structural coordination, formal verification (`application/verification.py` forwarding typed manifest/readiness/bootstrap/check requests into `memory_quality/verification/`, `application/verification_impact/` owning dual zero-SQLite `TreeFormalGraphView` and targeted-SQL `SqliteFormalGraphView` adapters, the shared 6-trigger iterative-BFS impact engine, `FormalException` binding verification, and `reader_status.py` delegating to the single shared `application/knowledge_reader/formal_evidence.py::FormalEvidenceReader` + `_formal_evidence_builders.py` over `SqliteFormalGraphView` and cached `ReaderSelection.opened_code_tree()` that serves identical six-state `GuaranteeFormalEvidence` across `knowledge_read` (`record`, `records`, `impact`, `search`) and Intent Reviewer `review_tree_state.py::side_formal_evidence`, and `application/knowledge_gate/{formal,formal_policy}.py` owning gate-only phase-aware formal enforcement with non-debt `formal-*` codes, `proofRequiredTargets`, non-self-authorizable `FormalException`, and `importlib.resources` manifest-digest `GateMemoKey`), and worktree services without making transport adapters a second implementation of domain policy. A typed handle records an admission already established by an owner; constructing the handle does not confer authority.

The current account is the converted-text and native role route after MIK-R74 and MIK-R112. The earlier KS/ICR database, publication, generation-freeze and supporting-record accounts explain inherited intent and historical defects; they do not establish that retired capabilities remain public or that their earlier deliveries were freshly accepted.

Revision publication uses the shared task lock, physical usage meter and an optional inventory staging decision. The application ports include the comparison-bound inventory reader alongside the frame and evidence readers.

Review opens state the master they serve: `application/review_master_claim.py::master_claim` derives the repository-qualified claim with the master's own document, and the live, drafted, recorded-reopen, delivered-comparison, legacy recorded-range and contract-bound source-realization routes pass it to every cache they construct. That is what makes a cold side build and a warm reuse carry the same `<repo>/<master>` attribution into the cache's working-set budget.

## Hot Path Summary

Worktree closeout apply and integration execute synchronously through their worktree owners. Worktree status preserves saved closeout and integration rows and reports compact running state only for direct landing. After a successful non-dry-run integration the tool also asks the process's review-prewarm worker for the master's next base index and discards its answer, so the landing never waits for that speculative build.

A live leaf memory worktree may precede its onboarding cards. Scope still requires the memory directory and Git marker and resolves its own onboarding child without an existence-based substitution. Quality delegates an absent collection to the route-index owner; missing caches, stale caches and actual build failures remain distinct.

Requested certification is explicitly selected repository-profile work through Dagger and commits nothing. The profile and loader are still authority for that requested Gates 1–4 work; a selection named `closeout` is not an automatic closeout invocation. Ordinary closeout runs no gate but the invariant gate, retains exact candidate/approval/lineage checks and code-then-memory Git publication, and does not run certification, code-quality checks, test suites or independent review. A missing profile or certification result does not block that transaction. This does not remove canonical Curator/Reviewer duties or confer independent semantic acceptance on diagnostics.

MIK-R109: `read_files.py` names governing cards and overviews without carrying their bodies; `read_file_cards.py` computes record counts and the actionable card headings. `knowledge_names.py` projects rows/proofs/family endpoints to text ID, kind, state and declaring file/line or card heading, with selection-bound commit/dirtiness and explicit title fallback. Paging sizes the emitted names and keeps continuation/whole-row semantics. `knowledge_reports.py` admits and publishes the whole comparison report; an unwritable report refuses. The mounted orientation answer is slim version 3; the full context builder and kernel resolver still hold the full internal facts. `coordination_tools.py` retains topology narrowing, not a public resolver tool.

Native runtime observation has no process-owned session lifecycle. `tool_response.py` retains explicit recovery guidance, derives missing landing guidance from the response contract, and preserves closeout/integration approval stops from the exact call argument. `tool_build_currentness.py` carries the transport's per-call installed-build reading through response shaping: this shaping attaches `buildCurrentness` only to the answer of a call served by a stale installed build (`server_info` reports currentness itself), and a `server-build-stale` refusal keeps its stripped whole result. Completed calls go to the workspace River; task stage/activity belongs to the server TaskEntry producer, not tool events or start/attach attribution.

`application/tool_progress.py` owns the per-call phase collector: ordered `{phase, elapsedMs}` rows, the current phase, and a best-effort sender that is a no-op outside a call. `mcp/tool_progress.py` binds that sender to the public MCP progress route for the call's lifetime, with one ordered consumer and a ten-second keep-alive; `tool_answer_log.py` writes the collected rows as `phaseTimingsMs` on the daily line, and no answer projection gains them.

Task application authoring is distinct from observation: removed get/read_steps return operation-removed and canonical-file guidance, while surviving linkage_report writes its facts report and delivers counts/location. Ordinary writes and review mutations have phrase/reviewState delivery separate from their whole identity, preview and synchronization records. The by-file input branch reads one absolute regular UTF-8 input once before checking its measured byte budget. Role launch preparation supplies the own leaf and declared requirements with explicit missingCopies; later publication refreshes that set transactionally. None of these adapters moves canonical task, approval, projection, observer or coherence authority.

Landing cut/add observations are report-only; use the measurement owner and canonical Curator/Reviewer duties for independent memory judgment.

A role launch resolves canonical sprint/master/leaf selections through task topology. An Orchestrator is sprint-bound. A Manager names a master, and its sprint when a sprint commands that master. A Worker, Reviewer, Curator or Consolidator names a master and a task, with the sprint when one commands the master; Consolidator requires `consolidationList` on the task document, while Worker and Curator refuse it. A master that no sprint commands is named alone, and a sprint named for it is refused. Actor, role, request and task references travel in the launched server binding. Native folder names and display titles do not create task authority. `task_scoped_mcp` derives a call-local configuration from the exact canonical leaf and its admitted enclosure, retaining the original repository authority while replacing its scoped workspace/code/memory roots. A reader without task context retains configured Projects roots; a task-scoped reader cannot supply alternative roots. Investigator admits Projects, a sprint, a master that no sprint commands, or a sprint and master, and refuses leaf selection.

`read_files.py` composes the registered `read_ar_files` naming route: source existence, governing card location or no card, record-state counts and actionable IDs/kinds/states/card headings. A fuller answer can list governing overviews once and add bounded rule text and a brief pointer for eligible paths. If the minimum full rows exceed the answer budget, compact rows keep every path and its available brief pointer and freshness. The reader reports a missing, older or unrecognized saved brief without writing memory files. The next write covering the file or its folder renews a missing or older saved brief when the writer can refresh it. The source, card and overview bodies remain in their files. The reader uses no `published_intent`, session-delivery state or continuation. An unconverted tree is named as `memoryState="unconverted"` and supplies no card; source existence is independent of whether a governing card can be named.
Source existence is checked before card lookup, so a source-absent row has no card, card-state counts or brief. The separate weakness and dependent-document counts can be returned before the existence check. `read_files_format` remains an internal format owner, not the retired body-serving response contract.

The separate `knowledge_read` route selects text trees through derived indexes. Request-level defaults live in [`knowledge_read_defaults.py`](knowledge_read_defaults.py.md): `resolve_memory_root` resolves omitted `memoryRoot` (`memoryRoot` > `contractPath` > `repo_id`, refusing bare `repo_id` inside a leaf enclosure), `names_worktree_relative_locations` determines relative vs absolute row locations from the resolved root, and `effective_compact` defaults `impact` and `dependent` to `compact=True` while honoring explicit overrides. Its source-context path selections use family-complete selection and continuation machinery: entries at the path, their invariants, one expanded family hop, other families advertised without recursive expansion, and the governing route chain. A family seed expands that family directly. Currentness observes the code tree the read names; it does not replace that tree with working-tree bytes. A read with an explicit code tree observes that tree. A checkout read without one uses its commit when clean and holds a working-tree capture when dirty. The working-tree selector requests a capture directly. The `curation_bundle` view (`knowledge_curation_bundle/{__init__,builder,diff_markdown,diff_reader,obligations,obligations_references,render_md,render_obligations_md,view}.py`) bypasses derived-index selection and `resolve_memory_root`, captures dirty code worktrees read-only through `capture_worktree` + Git alternates (`object_inputs` threaded through `review_source_inventory.py` and `review_rename_inference.py`), reuses one `compute_worklist_run` + `_leaf_completed` (`worklist_onboarding` with `cache_directory=None` and `leaf_completion.py::settled_unexplained`) without writing `.git/objects`, `knowledge-worklist.json`, or `<coord>/runtime/`, and publishes a content-addressed `ar-curation-bundle/v1` lossless JSON (with candidate-first catalog lifecycle `status` and a separate read-only `obligations` projection covering all 10 non-core worklist kinds, R198.1 stale anchors, deferrals, and touched stale dependents with zero SQLite, plus JSON-only compact `standsOnTargets` and `unresolvableLinks` across all four unresolvable moved-link outcomes sharing `marks.FILE_GONE_REASON` and `marks.MISSING_RECORD_PREFIX`) plus an adaptive Markdown reading companion (targeting `45,000` formatted bytes across `[1200, 4096]` B diff caps with `600 B` whole-file caps, `600`/`800 B` prose caps, `>400 B -> 240 B` family guarantee previews with `FAM-` pointers, stripped raw SHA-256 hash walls, bounded unresolvable-link prompts up to `_MAX_INLINE_UNRESOLVABLE_LINKS = 8` without emitting `standsOnTargets`, and `obligationsSummary`/`formattedBytes`/`estimatedReads` in the inline answer) via `knowledge_reports.py::write_report_pair` (shared with CLI `knowledge-worklist --bundle-dir`).

The file writer reads a handoff, authors records/entries/history, mechanically carries surviving anchors, runs the scoped fail-fast base-record history pre-check (`knowledge_writer/history_check.py::touched_record_history_problems` reusing `knowledge_gate/predicates.py::expected_record_disposition`), and validates the whole output before writing. On the leaf route, `knowledge_write_route.py::_handoff_refusal` validates handoff structure before `resolve_leaf_worklist` and `index_before_write` (keeping `index_before_write` in the route), and `knowledge_writer/leaf_worklist_resolver.py` resolves the leaf worklist on demand (reusing a persisted `knowledge-worklist.json` only when current against live sides and task inputs, with fail-closed `K_B`-only fallback, and recomputing in memory with `persist=False` inside `capture_candidate_side()` without writing `knowledge-worklist.json`, while forwarding pre-parsed models into `write_knowledge`). Authoring shorthand is owned by `knowledge_writer/record_keep.py` (explicit additive `keep: [...]` allowlists with fail-closed optional-field and retired-record guards) and `knowledge_writer/stands_on_patch.py` (incremental dependent updates with base-validated sink-first rerun idempotency before live tip re-capture, while `Authoring._confirm_dependent -> bool` suppresses cascading `file.blob` schema errors on link failure). Test-evidence classification delegates to `knowledge_writer/case_proof.py::cited_test` (suppressing bare `TestFileMention` noise when entry proofs cover that file and reporting `CLASS_TEST_DETAIL`), and `tool_inline_summaries.py::summarize_write_evidence` emits `entryId`, 200-char test spellings, and `nextAction`. During a merge it validates against both merge parents, `HEAD` and `MERGE_HEAD`, each converted when the candidate needs it, and the memory-quality check reads the same bases through `knowledge_writer/base_side.py`. A proof may name a JavaScript or TypeScript case by its exact lines when no name reaches it, and a still_rejected reconsideration row may re-point a fired link to where its code now lives; the range is resolved in `knowledge_writer/case_proof.py`, the re-point in `knowledge_writer/repoint.py`, and the command's own raise refusal and its four fixed causes in `knowledge_write_command.py`. A `raise` the command cannot publish is refused whole and names the mounted `knowledge_write` with the absolute contract and hand-off paths. Onboarding rows receive candidate source sets and counted flags, and the writer compares cards against the readable recorded leaf memory base in the candidate's format. An unavailable recorded comparison uses a persisted count for the subject when present, then the operation base. Leaf worklist, trace and live review use the memory base recorded by the leaf contract, with ancestry established against the memory worktree's HEAD or the judged memory commit. Membership/no-family and decision/facet record rows use canonical subject aliases, stable rerun identities and candidate revisions; foreign-owner evidence survives reason-only rewrites without duplication. Family history rows delegate to `knowledge_writer/family_rows.py` using `reached_family` member facts from the persisted worklist: an empty or omitted `examined` list is admitted only when both the worklist item and the produced family record have no members (regardless of status), and a member absent from K_C resolves to its persisted base revision (`>= 1`) so writer admission matches `knowledge_gate`. New row kinds do not authorize unsupported producers. Registry-declared writer reports allow across-run repair and name the later refusing route. The existing overview-order/numbered-citation validation and task-owned reconsideration questions remain. File writing is explicit and is not Git acceptance.

A crossing writer reads the committed code snapshot of the series' code branch. That snapshot records the resolved commit ID that supplies the tree, so a dependent confirmation records the same commit it checked.

Onboarding source selection preserves existing trace authority. Without a trace item, uncovered unexplained groups supply their complete member-path union; the existing snapshot authoring owner binds candidate blobs. The selector does not trust blob values from group metadata or alter the gate's equality check.

Contract-scoped memory quality measures the admitted pair, publishes its full checklist and evaluates converted worklist/gate policy. Trace dispatch captures actual candidate code blobs and forwards them to the pure gate; capture failure is a named repair finding, not an empty pass. The controller owns complete finding/readiness populations; bounded answer projection and delivery logging confer no semantic or Git acceptance. Repository diagnostics remain official-memory diagnostics, not leaf acceptance. Build identity names the serving ruler separately from the candidate measured.

A current review binds code B/C and memory K_B/K_C as four trees. Source inventory, selected knowledge, judgment/proof projection, attribution, family context, staleness and focused expressions have separate owners. Retained comparison records and pins provide exact historical operands; unavailable trees are reported rather than replaced by today's tip. Final-output and managed-sync records measure completed operations against retained comparisons and cannot gate the transactions they describe.

`review_delivered_comparison` establishes the pair a landed leaf delivered from the enclosure's own delivery records — the recorded bases, the successful landing's commit and the closeout's memory content commit — and refuses by name any side it cannot establish as that exact commit and tree. A closed leaf's default read asks it first; the recorded read asks the leaf's published comparison instead, so an explicit historical selection is a different fact from the delivered default. The comparison owner publishes a new record through `review_comparison_publication`, whose create-only link makes a lost race answer the winner or refuse rather than replace bytes a reader already holds. The notice the page states comes from the same resolver: `delivered` for the delivered pair, `differs` with the delivered trees otherwise, and `unavailable` when the enclosure's delivery cannot be established.

Ordinary operations guarded for converted knowledge refuse legacy memory using central conversion guidance. The current `read_ar_files` naming route instead reports `memoryState=unconverted` and names no card or knowledge body. Startup/context exposes format and first-conversion facts without fabricating them from unreadable probes.

Dependent-record deferrals span `knowledge_writer/deferrals.py` (`defer`, `redefer`, `lift`, `resolveDeferrals`, unedited-confirmation refusal, and `deferral_lifted` row enforcement), `knowledge_worklist/touched_records.py` (`deferralOnly`), `knowledge_gate/deferrals.py` (blocking due/post-sync checks and non-blocking orphan/pre-base warnings), and `knowledge_reader/deferrals.py` (`derive_deferrals` and `infer_reading_leaf`).

Knowledge-worklist record-file change detection delegates equal-path JSON comparisons in `knowledge_changes`, `_Evaluation._record_file_trigger`, and `touched_record_items` to `state_conversion_only` (through `KnowledgeSide.record_file_changed` at the first two sites and directly beside Markdown-sidecar byte equality at the third) so canonical state-conversion-only diffs count as untouched without hiding moved records, changed sidecars, non-legacy status edits, writer changes, or formatting edits.

## Construction And Ownership

The leaf knowledge gate charges retained Python graphs in its shared verdict and candidate parse memos. An oversized value stays available to the current evaluation and stays outside shared retention. Exact candidate files, code-tree reads and gate witnesses still determine whether reuse is valid. Detached quality calculations open their own request memo before computing a result.

Review read composition shares successful immutable Git/tree/blob observations and capture proof only within the request. Worktree reuse still checks HEAD and exact physical/index inputs; unavailable sides keep their prior error/absence policy. Answers remain self-contained and current-entry serialization remains baseline-compatible. Worklist evaluation runs even when identical serialized bytes need no publication. The native serving change-set and intent-summary caches are separate app-scoped owners: intent-summary resolution reports the selected inputs before counting so those owners can revalidate consumed dependencies across requests. This does not extend the request-local review memo or turn a cached summary into semantic acceptance.

direct_execution_grants owns architect admission and pre-start grant mutation/reclamation. task_scoped_mcp retains exact enclosure readers and adds canonical granted-leaf/master-series readers; callers supply identities, not roots, and current grant authority is not a launch receipt or runtime setting.

The reviewer projection reads the reviewed owner’s history from the resolved after index, ordered by attempt-file numbers, and supplies identical record-specific labels to outline and subject responses. Baseline indexes name retired/after-absent UUIDs only; unavailable history is not no-step history. Existing composition resolves no second candidate and creates no new route, authored verdict or net-effect judgment.

Catalogue and changed-intent summary reads can name one recorded tree comparison by number. `resolve_review_comparison` reopens that record even for a live leaf; an unrecorded number is refused rather than substituted with current worktree inputs. Both catalogue and summary report the tree-comparison number they answered. Selected revision display versions and writers travel with the subject selection: `review_revision_writers` reads each side's own index, names owners of changed rows at that exact revision, uses the origin for an otherwise unclaimed revision 1, and keeps unavailable history distinct from no recorded writer. It infers no writer from Git or dates.

Focused tree-card reads enumerate entries and measure their memory values in the same open after-side index: distinct realizing invariants at the located after path, incoming links to the entry's invariant, lack of proof and open weaknesses at that path. `knowledge_reader/marks` supplies the shared open-weakness counter. Exact symbol-locator names travel separately from ranges. A failure inside `_memory_values` (`review_tree_entries.py:283-315`) leaves the enumerated entries available without values and names why in `entry_memory`; that fallback covers the value read only — the index construction and the enumeration before it (`review_tree_entries.py:271-274`, constructing `KnowledgeIndex` and enumerating entries at `:271-273` before passing `index` to `_memory_values` at `:274`) are outside it — and a partial index remains identified as partial. Task-context explanations direct whole-change inspection to All changes, the linked change-set page, independently of subject availability.

### Application, transport and service seams

MCP registrations and payload builders own protocol signatures and response validation; application entry points own typed operation composition; lower service owners perform domain operations. Serving reaches application compositions through collaborator ports because layer direction forbids importing higher-ranked application owners directly. A vocabulary is declared once by its owning model/module and imported by producers and consumers. Where a collaborator already returns a checked model or typed value, the adapter carries that value instead of validating its own dump again.

Parameter objects remain domain concepts beside their entry points. `CloseoutApproval` stays separate from commit messages so preview cannot masquerade as approved apply. Carryover approval intent stays separate from the selected content. Memory quality's strict sync/start/poll request is deliberately a public discriminated contract; mixed-mode fields are not silently accepted. Route-index composition forwards resolver-owned repository/storage/path-rule authority to the deterministic builder rather than inferring permission from a directory.

`worktree_services` binds memory quality, citation guarding, certification rail definitions, knowledge validation with `GitBaseConverter`, crossing, worklist recomputation, the knowledge gate, review artifact cleanup, the optional leaf-agent archive port and the file-brief refresh port. Whole-memory writers call the brief port with the settled folder and paired code and carry any problem as an advisory. Binding composes these owners; it does not give this module their authority. Provider lifecycle composition, leftover watcher stopping, and unused provider key reporting have been removed; runtime installation instead reports leftover removed stores (`removedPartStores`) without deleting them. Runtime installation also refreshes a running dashboard to the installed build (a dry run only plans that refresh) and reports the running servers with their build currentness.

`tool_answer_log.py` obtains actor/role/task from the native agent binding and resolves a canonical single leaf-enclosure binding for report/log placement only while the contract and group survive. Terminating tools retain coordination-root logging; caller records carry no lifecycleId. `knowledge_reports.py` uses this resolved destination rather than an ambient lifecycle. Logs and the workspace River remain diagnostic records, not task stage or host activity authority.

### Role capsules, task projection and launch

`skill_resources` separates discovery metadata from selected resource delivery. The packaged generated skills corpus, its manifest and origin travel together; containment precedes body reads and selected bytes are checked against the catalog revision. `skill_resources/provider.py::durable_composition_corpus_root` additionally resolves a durable starting-build filesystem path (directly for filesystem installs, or via a digest-keyed atomic cache for archive packages) so emitted Turn-1 `Link roots:` and frozen detail internal links remain readable after provider exit. `role_capsules/shared_block.py::filter_shared_block` deterministically filters `core/every-role.md` per canonical role for `CapsuleRoleSeat` while `compile_admitted_capsule` preserves the full-source compiler seal; `role_capsules/wire_budget.py` defines the final non-ratcheting `o200k_base` Turn-1 wire-token ceilings (`WIRE_TOKEN_CEILINGS`, with `curator/curation` at 3,200 and `manager/coordination` at 3,900; the Phase 1 appendix allowance constants were removed) and the 37-key `COMPILED_CAPSULE_TOKEN_CEILINGS`, and the packaged capsule corpus measures the trimmed curator, manager and curation-operation capsule text under them. Capsule admission names the files to read, rejects absolute and traversal spellings and fixes their composition order; that containment proof is lexical, so a symlinked root-relative name is read from outside the admitted root rather than refused. The composition manifest is metadata rather than an instruction block. UTF-8 decoding and source-set validation belong to the pure model/compiler owners; lenient decoding is not part of admission. Declared skill references require admitted root-file bytes.

`role_capsules/launch` composes the existing task or taskless admission with the same routing/compiler surface rather than defining another routing rule. Its taskless convention still spells absent task authority as `free-agent:<role>` with a digest of real admission facts; that convention is not a canonical task reference. The historical typed-absence successor remains distinct from this convention. Launch settings/model/effort/tier validation and native execution identity must remain separate facts rather than inferred from a title or harness label. Native `role_start_set` admits only the owning Manager and prepares the leaf's Worker, Reviewer and Curator with deterministic per-seat request IDs. Worker opens immediately; Reviewer opens with supplied first work or stays held; Curator stays held. Completed turns do not free leaf holders: step-up replacement explicitly names the holder and retains starter/launcher authority plus unconditional idle/prompt/subagent checks. Public `retire_child` calls `cli/role_retire.py` (with `application/seat_retirement_scope.py` for scope-based retirement authority and `cli/role_retirement_receipt.py` for receipt state) so Architect, Manager, and Orchestrator can retire any other seat within their scope—including active-turn interruption and recursive descendant retirement—while non-coordinators and self-retirement are refused. Workspace-local held messages and ordered delivery belong to `cli/role_held_messages.py`, with the retry sweep in the serving lifespan; permission decisions remain developer-owned and execution receipts remain separate from task acceptance.

The removed Eve materializer/carrier, launch points and terminal resolver are not current application owners. Retained capsule launch compiles generic LaunchCapsule-or-refused values through canonical admission and the current native launcher. It does not restore a filesystem carrier or admitted workspace read-back surface.

`cli/role_launch_preparation` derives first-message AR guidance from the same launch exclusion record as the response. For a known AR server, the Claude provider hook applies providerOptions MCP exclusion; unknown-server or other harness cases retain their own conditional choice wording and `host_denied` is the tuple of configured host denial rules, not an outcome or status. `exclusion_agent_options` retains those rules and adds the product exclusion with ordered deduplication because a request list replaces the configured list; with no exclusion record it returns no override and leaves the configured list effective. This source fact is not a universal real-host exclusion or other-provider acceptance claim.

### Converted authoring, worklists and gate

`knowledge_write_admission` now records taskless repository-bootstrap provenance only. Its enclosure adapter and converted-database refusal retired with the database writer. Leaf writes obtain their facts through their current contract-addressed file route; bootstrap admission derives repository/settings authority and exact checkout revisions without fabricating an enclosure. The frozen admission value records what its resolver proved and decides neither destination nor identity itself.

The enduring authoring intent separates authored meaning from mechanical identity/provenance. A local handoff label is not a canonical truth identity. Historical database allocation used fresh invariant/revision identities under separate retry keys, exact endpoint-derived citation/membership identities, explicit stored reuse and content-conflict refusal. Those mechanisms are archival; they must not be silently described as the current file writer. Current file authoring retains origin/handoff identity, record revision policy, exact code anchors, per-owner history and canonical validation. The writer derives the caller's stamp from its launch binding and receipt, and an unresolved value carries its reason. A new or advanced revision stores the stamp in the record and the exact meaning digest with that stamp in the writable attempt. Handoff status keys accept the record kind's permitted lifecycle words. The product derives revision state. No-family with its basis, unexamined family scope and an examined empty external-source plane remain distinct semantic outcomes. Families express an independent joint guarantee, never one inferred from shared paths, labels or anchors. External sources retain authored origin references as an `external` reference target carrying document identity and, when known, version, rather than fabricated Git anchors; the current writer keeps no manifest of external sources.

The historical L45 rationale policy remains an authored-intent boundary: explanations are not generated from filenames, per-target authored rationale/role can override explicitly declared entry defaults, a missing role is unclassified, and committed historical retries must not be rewritten merely to invent rationale. Its old five admission codes and allocation-journal exceptions describe the retired ingest owner, not a fresh claim about every current file-writer admission. Stored generated explanations require authored successors rather than silent repair.

`knowledge_worklist/compute` owns one deterministic B/C and K_B/K_C maintenance pass: base-entry classification, knowledge changes and one-pass family reach, expected-effect reconciliation, family routes, unexplained changes and one-hop reconsideration. It also adds membership work for new/newly unlisted live invariants and touched-record work for changed surviving base decisions/facets, including their unparsed Markdown companions. Only an own-open raise with otherwise unchanged record content receives its status-only exception. The kinds passed to planned.mark receive subject-based planning marks, then the list sorts and its digest is recomputed. Later-appended items are not promised planning marks. Source symbol resolution selects base versus candidate symlink modes explicitly. Unreadable inputs are named incomplete scope.

Planned effects distinguish delivered `changed` effects, retiring `deleted` rows and unmatched declarations. New-label matching applies to writer-authored origin handoffs, not arbitrary migrated records. Family matching is family-specific. An unmatched declaration needs a resolving `realized_elsewhere`, `deferred` or `dropped` row; a dropped decision resolves through strict task authority and ambiguous decisions refuse. Missing declarations leave items unplanned; unreadable task documents do not mean nothing was declared.

Family-route conditions preserve route absence, emptied territory, uncovered realization and unassigned routes as separate predicates. Reached families receive all conditions; otherwise the leaf is charged only for a route its own B-to-C range killed. A route already dead at B remains separately reported debt. Retired families raise no route items; the unrealized-family exception applies to empty territory. One non-`no_impact` family row may answer the family's conditions only when the resulting routes satisfy their rules both as recorded and at effective C locations. Rename suggestions require an unambiguous outermost destination; ambiguous destinations retain candidates/unmapped locations instead of guessing. A moved cover can relocate an entry while preserving identity; malformed paths, remove-plus-path and paths on incompatible dispositions refuse.

Unexplained change policy distinguishes covered and uncovered paths at K_B. Coverage is a recorded base realization or a migrated governing route census. Covered unlinked changes need explicit `no_invariant` reasoning or an actual linked entry; uncovered changes are answered through their onboarding trace. A `no_invariant` row cannot answer uncovered work and is reported unnecessary there. Delete-only linkage uses B ranges; insertion-only linkage uses C ranges. Non-text identity remains the tree-entry object. Needed onboarding rows are not mislabeled unnecessary. Census failure is incomplete, never assumed coverage.

Ordinary onboarding trace requires the latest eligible typed source-bound row. Updated also needs a real Markdown/nonmechanical-reference change; realizes/proves-only edits do not count. No-impact answers current unchanged-contract meaning. Winning-row own-file closed provenance matters across attempts: sourceless rows answer only from their own closed file, while source-bound rows reopen when code blobs move. Uncovered unexplained work applies this same currency rule. Mixed/unreadable sides stay incomplete. Shared base conversion/cache remains distinct from authoring. Amended R53 rule 1 is a bounded pre-landing exception for L53's own measured changed cards, with no invented updated/no-impact row or future backfill.

Reconsideration evaluates only declared triggers for rejected/deferred alternatives, one hop: record changes, qualifying reroute/retire/delete history, anchor changes/staleness and approved requirement movement. Decision targets do not cascade; superseded decisions are skipped; unresolved endpoints or absent manifests do not fire. `still_rejected` refreshes only fired links to judged state; an unmappable link is refused with `repoint` to where the code now lives, with the reason, or `raise` when the reconsider-when condition may be met, and a link re-authored in the leaf is refused with restore-its-base-target-or-`raise`. A repeated held answer is idempotent; a new target change needs a new explicit answer and stale worklists must be recomputed. `raise` appends through task authority, preserving existing questions, before knowledge-file publication. Linked alternative indexes cannot silently change meaning when alternatives reorder.

Reconsideration derives supersession from the decisions of both K_B and K_C while evaluating only
base decisions' rejected/deferred links. A candidate successor suppresses its base decision; each skipped
link still names its successor IDs with a null trigger. A candidate-only decision raises nothing by
being new, and an unrelated candidate decision suppresses nothing. This is the MIK-R148@v1 reading of
MIK-R14/Q5, preserving the existing triggers and still_rejected/raise meanings. The pure stored-item
rule accepts the same superseded set; gate and direct judging compute fresh worklists, so the unchanged
two-argument registered predicate never receives a superseded item from that evaluation. No new
predicate wiring or persisted-item support is implied.

A complete converted-leaf closeout also checks recorded entries at paths changed directly from the contract's code base to its candidate tree. It delegates to the same entry-currentness predicate as master landing, without a merge base for this leaf comparison: noncurrent entries add findings even after worklist rows are answered. Missing or unreadable inputs retain their named refusal behavior; satisfying rows or an empty worklist do not waive stale-entry findings.

`knowledge_gate` recomputes exact candidates or reuses a memo only while exact identity and recorded dependencies still hold. Each registered item kind has its own satisfying predicate; an unknown kind stays open. Invariant rows cover required touched/moved/stale and added/retired/re-anchored entries, match the candidate revision and require surviving covered entries current at C. A changed revision needs its governing changed/deleted row; another disposition cannot hide it. Family rows examine the exact base/candidate member union — empty when both sides have no members, at each surviving member's current candidate revision, and at the base revision for a member that left K_C — and cannot pass with an open invariant member. Route, onboarding, unexplained, planned and reconsideration items retain their own predicates. Validator admission compares against the parent memory tip. Unreadable inputs, Git failures, open items and refusing violations produce repair findings rather than waivers. The memo is bounded and refuses reuse after moved locator/existence selections even when new bytes happen to hash identically. Local gate applicability still distinguishes both-sides-unconverted scope; cutover/refusal policy at other owners must be checked separately rather than inferred absent from this function.

Dependent-document staleness for incremental landings and master endings lives in `knowledge_gate/document_staleness.py` (re-exported by `knowledge_gate/landing.py`). An incremental landing (`full=False`) reads only dependents linked to a changed code path or changed record via the layout marker's `dependent_links` index and refuses nothing. A master's end (`full=True`) inspects every dependent at tip and `document_base` (the standing base), attributes documents already stale at that base to this master's own integrated leaf enclosures and verified on-tip archived predecessor generations (`expand_landed_leaf_generations`, deduplicating canonical leaf IDs) when a generation made them stale without a later `confirmed.commit` descending from that generation's landed code commit, exempts documents already current on the parent line after both commits landed (`repaired_on_parent`), leaves other base-stale documents named without refusal (`already_stale`), refuses unverifiable links only when unreadable at the tip while readable at the base, and fails closed as `uncomputable` on archive verification errors, unreadable leaf commit pairs, one-sided leaf ancestry, or an unreadable `confirmed.commit`. Likewise, `knowledge_gate/landing.py::resolve_history_owners` expands verified on-tip leaf generations into multi-commit `leaf_commits: dict[str, list[str]]` and crossing sync heads (`_collect_leaf_history_sources`, `_recorded_crossing_heads`), folding archive walker errors into `GateFinding(RUN_INCOMPLETE)`. `DocumentStaleness.answer()` and `DocumentStaleness.refusal_message()` report each kind apart (`refusedSinceBase`, `refusedByOwnLeaf` with leaf IDs, `repairedOnParent`, and `namedOnly`) with its read and remedy.

Requirement endpoint resolution is reporting: unresolved links remain authored and are named, not rewritten, and the resolver itself never refuses them. The writer does refuse a new or changed requirement link whose endpoint is unresolved when it holds a coordination root. The historical decision policy keeps at least two alternatives, exactly one chosen, reconsideration grounds for rejected/deferred alternatives and derived supersession. Decisions do not become portable exports or admission authority.

### Knowledge reads and currentness

Public `knowledge_read` provides twelve views — `source_context`, `invariant`, `family`, `record`, `records`, `impact`, `search`, `weakness`, `dependent`, `writers` (including consolidation pass outcome columns), `consolidation_proposal` (`masterId`), and `curation_bundle` (`contractPath`). The first three use tree-bound paging. `weakness` and `dependent` list their record kinds with `rows:<n>` mark cursors; `record` is an unpaged projection selected by a `recordId` text identity (for example `INV-…` or `FAM-…`). The record view serves a bounded field, link-state and timeline projection with the record's location and no record prose; the paged views and the record view share one truth delegation, so the mounted answer and the dashboard record view cannot disagree about a link's state. Factored shared writer, report and code-observation owners keep their own guards: moving writer construction into the application module transfers no admission, refusal or report boundary to the mounted route. Removed review-matrix/curation-queue mechanisms and canonical supporting-record tables are not reintroduced by surviving read helpers. Derived-index storage has its own declared schema rather than a registry of openable canonical generations. Historical generation migration, mixed-generation comparison and portable export/import claims remain history.

Record standing and source currentness answer different questions. The selected memory index supplies the derived `recordState` and writer of the shown revision. The selected code tree determines whether its attributed source evidence is current, stale or unverifiable. Compact tool rows use a role/model string. Dashboard record summaries carry the writer's role, harness and model. The `writers` view counts revisions by role, harness and model and retains the complete per-writer rows and contributing revision IDs in a caller-readable report. The tool answer keeps a bounded subset, totals and the report's path.

Selection distinguishes no seed from a named seed selecting nothing. Missing identity/revision is `selector_absent`; an entry-less path can still have a governing route chain. A recorded empty subject is not an absent subject. Family route chains include equal/ancestor directories, nearest route first, then family identity, never child/sibling territory. Already expanded families still have chain rows; the retained `shorten_served` helper uses only its caller-supplied predicate and owns no session/lifecycle state. A fuller `read_ar_files` brief can carry directly related families by title and counts. The current saved brief, when present, supplies their context. A family seed uses exact revision checking on fresh reads and continuation alike.

Mounted `knowledge_read` legacy tree-view pages (`source_context`, `invariant`, `family`) are cut at `TOOL_ANSWER_EXCEPTION_MAX_TOKENS` (4,000 tokens via `tree_read.py::_delivered_bound()`) and list caps of `TOOL_ANSWER_LIST_MAX` (20) for `invariant`/`family` views or `TOOL_ANSWER_LIST_MAX - 1` (19) for leaf views, while `TOOL_ANSWER_EXCEPTIONS[("knowledge_read", None)]` stays at 5,000 tokens for verbatim batch `records` dispatched through `application/knowledge_queries.py` (alongside `impact` and `search`), beside whole rows and a shared binding to memory tree, seed, policy, effective ordering and page-one code tree. Separately, the internal multi-seed block pager (`block_pages.py`) retains the 8,000-token threshold, deferred seed-tail collapsing, and the `seed_queue_exceeded` refusal. Tokens contain no local root path and require the resolved repository to hold their tree. A mismatch refuses without a partial page or server cursor state. A continuing family starts with its literal header reference. Oversized-row and insufficient-page cases stay distinct. The earlier projection artifact bound and first-64-row issue are historical, not current projection functionality. Token accounting now records counts in the answer log rather than restoring the old response envelope.

Whole-file dependent links share their derived movement rule between knowledge reads and landing. When exact confirmation and selected-tree metadata supply the old and new `project.version`, a changed blob stays current only if each complete version token is unchanged or is that exact old-to-new substitution, its existing empty/v/V prefix stays unchanged, and every other byte stays identical. Changed epochs, further release components, prerelease/postrelease/development/local suffixes, other bytes and missing exact provenance receive no exemption. Text alone cannot distinguish a dependency that has the same complete old/new version pair as the product; that remains an open weakness, not semantic package-ownership detection. Anchor-content and record-revision links retain their own movement rules.

Currentness keeps current, stale and unverifiable separate. No tree is unverifiable; absent regular path is stale; unchanged blob is current before locator support is considered, except that a symbol anchor in a file that is not valid UTF-8 is unverifiable. Changed blobs require supported, uniquely resolving locators and matching content. Failed Git reads are marked as failed observations; unavailable historical objects/grammars remain named unverifiable causes. Proofs are observed alongside realizations and stale proofs can make an invariant stale. The bounded 8,192-entry observation cache stores answers, not failed observations, with blob/complete locator/path and `active_extractor_version()` (derived from the active `LanguageSet`, pinned versions, and `.scm` query digests), while `review_memo_store._grammar_identity` likewise binds the default `LanguageSet` `extractor_version` and `code_anchors._symbol_range` resolves paths through `grammars.active_language_set()`. Reads report currentness; they do not re-anchor or manufacture an authored judgment. Without-proof inventory is informational rather than curator actionability.

The path-based knowledge_reader supplies taskless selection, directory/path/subtree, record/truth, code and timeline questions. Invariant views include membership-history documents with owner, ownerKind, closed, history path, row identity, subject and disposition; their timelines merge those rows with record-id history. Published/commit/leaf reads retain selected code-tree provenance; pairing and checkout HEAD are distinct. Directory/subtree views stay bounded at their selected tree. Absent, binary, too-large and unavailable facts remain distinct; decisions retain full alternatives and derived status. Unreadable links stay visible, and unsigned continuation tokens remain a design limit. The directory view includes eligible cards below dot directories when computing presence and coverage. The memory inventory filters generated route-index cache files.

### Review, delivery and reclamation

Review composition uses exact canonical task/enclosure resolution and measured inventory before knowledge-dependent composition. A task-context review can show source changes without a selected subject and reports unavailable judgment rather than candidate-labelled supporting records. Subject enumeration is the before/after identity union, including retired subjects, with after labels on overlap; listing does not compose each subject review merely to earn a row. It additionally calls `review_outline.py` to enumerate recorded meaning and family membership from both derived indexes, using shared `review_record_changes.py` facts without opening source or family rosters. Shared pair preflight retains its fixed refusal ordering. Revision heads are every retained revision, deterministically sorted; multiple retained revisions are explicit ambiguity, never a timestamp, similarity, presence or first-row winner.

A live review's cold memory sides are built by `review_side_open.py` and `review_side_build.py`. `SIDES` fixes the order `before`, `after`; `open_side` applies one side's unavailable/error policy to its tree index, and `open_side_pair` opens both live sides, starting at most one bounded child per cold destination and assembling the pair in `SIDES` order. A child's typed failure becomes that side's `unavailable-history`, and the first failure in side order is the one raised. Warm, single-live, unavailable and failed-cache paths stay in-process: `review_tree_comparison._open_sides` delegates only the cold live pair. Each child builds exactly one destination under that destination's own lock; the parent never builds a cold side.

Source-content reads use the requested tree identities byte-for-byte. Review change navigation now opens `ChangeSetViewer` through `ReviewSurface` at a recorded comparison; removed `SourceExplorer` and `LaneFileFocus` are not live owners. `serving/changeset_comparison.py` resolves retained comparison trees and supplies code/memory inventories and file diffs, separately from source-context admission. Admission permits changed paths from the requested measured inventory, or a measured unchanged path linked by a realization/proof in that comparison's own knowledge. If the requested inventory cannot be measured, only a measured leaf inventory can admit a changed path; it cannot license unchanged context. Unreadable linkage is undetermined, not absent. A stale recorded anchor can establish context linkage without establishing current realization. Attributed unchanged paths do not enter changed-file counts. Invalid object/path inputs refuse before bytes; missing objects retain per-side availability. Text is bounded at 2 MiB with exact object size/truncation, and binary, symlink and gitlink facts are explicit.

Relationship movement reads recorded sides and pairs on recorded relationship identity; without predecessor edges it does not follow authored successor lines. Unpaired associations remain one-sided additions/retractions. Git rename inference is labeled inference, never proof that an invariant moved. Governing route recorded/ungoverned/not-recorded facts stay distinct. Statement rendering retains absent/unresolved/present state independently of empty strings; structured fields render canonical, visibly bounded JSON rather than becoming false absences.

Family context discovers direct families then composes each independently on both snapshots; a missing primary membership cannot erase a known counterpart. The roster reads exact family revisions, stored guarantees, membership and bounded content/claims without filling unselected content from another read. Sparse pages resolve membership for revisions represented by content, claims or membership items. A complete final page completes the walk, not a claim that it carries the whole roster. Source projection carries stored role/rationale, locator and resolver-established ranges; it neither parses diagnostic prose nor searches/re-anchors a location, and missing role/rationale refuses locally.

Current tree review requires the judgment pane rather than projecting supporting-record channel bags, curator-assessment displays or applicability summaries. The pane carries this leaf’s selected-subject history rows in attempt order and proof entries with authored facets and after-code currentness; these are not executed proof results or inferred semantic conclusions. Measured no judgment and unreadable history remain distinct. Task context has no selected knowledge subject and reports unavailable judgment rather than an empty successful collection. Records paging does not restore these removed collections; knowledge comparison and family-roster continuations retain their separate owners.

Historical pre-L57 availability/applicability contract, not a current wire or acquisition owner: Record availability is per collection: measured empty, unavailable and not measured are not interchangeable. Curator assessments/evidence come from their durable owner and currentness is measured against the same resolution. Canonical detection signals, verification observations and evidence claims are retired/unavailable; authored effects are unavailable because the matrix was removed. Proof entries/history do not substitute for those record classes. Records paging is removed; the knowledge comparison and family roster retain separate continuations. Applicability classifies direct/historical/context/candidate/unresolved/unrelated from recorded bindings and relationships, independently of page position. A sibling record cannot donate its finding to the selected subject; malformed bindings remain unresolved, and context keeps true subject/kind/author/role without borrowing the finding.

Tree-lane classification shares worklist hunk, exact-recorded-blob range and non-text linkage definitions. Changed files and hunks distinguish attributed/linked, unexplained and unknown attribution. Unread sides or unplaceable ranges cannot establish a negative. Proofs link like realizations. Focused cards use pinned-side exact blobs, authored role/rationale or proof facet and bounded excerpts; gaps carry reasons. Planning marks come from the same numbered comparison. Change-kind facts are computed server-side for returned member occurrences; changed text is intent even at the same revision, only mechanical carry is exempt from implementation movement, and membership/test/unknown facts remain separate. Loaded n-of-m statements qualify bounded family context.

For a live leaf the leaf-wide view computes its worklist through one isolated child operation over captured trees; a recorded comparison instead reads the worklist persisted for it or reports its absence. Identical in-flight requests share a child; distinct computations wait FIFO under two active-child and eight running/waiting-computation bounds. The request deadline is 60 seconds and the child alarm 65 seconds. Cancellation, parent death, deadline and shutdown have process-lifetime owners. No serving-process fallback computation or retained failed answer substitutes for child failure. Recorded external inputs are replayed and checked before reuse. The view memo keeps at most four entries and reuses a computed worklist while its observed inputs remain unchanged, at any age; it does not keep composed answers; the leaf-tree response retains comparison sides, currentness and worklist, with no knowledge-diff field. Two attempts with moving inputs refuse `inputs_changing`. Gate memo is a separate sixteen-verdict cache with observation-based reuse and no age expiry. Unreadable/incomplete/conflicting observations are not kept. Parsed Git diffs pin their own prefixes/color/external-driver behavior. The shared memory-diff helper remains for public `knowledge_diff`, separately from the leaf-tree response and memo; recorded review change-set file diffs belong to `serving/changeset_comparison.py`.

Current final-output receipts select the highest retained four-tree comparison, distinguish absent/unreadable/ambiguous/legacy-only selection and compare delivered code and memory trees. A delivery with no memory commit writes no receipt. Historical dataset generations/v1 receipts retain source evidence but prove no exact memory candidate tree. Managed-sync rebinding similarly measures completed code/memory candidates; v1 historical measurements do not prove memory-tree coverage. Neither operation repairs operands, publishes a successor or gates the completed Git transaction. Recorded movement qualifies comparison staleness and submission eligibility rather than borrowing a carried current identity.

Archive cleanup is explicit task retirement work. Targets derive from the task directory identity, with legacy short-id use restricted to confirmed system control documents; manifests are checked data rather than sources of arbitrary deletion targets. Physical confinement rejects symlinked/outside targets; tracked files are skipped in leftover-dataset scanning, while manifest-owned snapshot discard verifies the snapshot digest and removes its bytes without consulting Git tracking; `ar-cache-*` directories have their own cleanup scope. The outer receipt ledger records planned deletion before it begins, preserves previous attempts, recognizes previously absent artifacts and writes no new receipt for an unchanged repeat that schedules no deletion; a surviving legacy generation manifest is re-admitted as a released generation on every sweep, so that otherwise completed repeat is receipted again. Receipt-write refusal prevents the hook's deletion. Legacy code-pin release writes its deletion record first; legacy snapshot discard verifies and removes bytes before writing its per-snapshot deletion record. These are different orderings. Snapshot deletion can therefore leave missing content without that inner record, even though the archive attempt receipt was written first. Manifests survive to explain that the generation existed. The accepted same-rights check/use window remains explicit.

The knowledge-gate adapters carry explicit leaf identity and persistence policy. Landing refusals judge without persisting a worklist; master admission resolves newly closed history to actual leaf/direct/sync publication owners and compares exact bytes. Recorded master landing has net staleness from its recorded series code base, not a validator-only exception.

### Independent landing base and bounded answer

`memory_quality/converted_base.py` supplies a separate admitted leaf-base request/port for landing observations. The quality controller and `MemoryQualityAdapter.drift_context` pass that port beside the existing validator bases; they do not replace HEAD/conversion-based validator classification, candidate revalidation or certification guards. The converted drift-slot result retains cut-card and added-file observations against the contract base, including committed leaf progress. `memory_quality/answer.py` carries complete counts and bounded slim first rows without expanding normal delivery or treating report-only observations as blocking work, and `_is_worklist_quality_failure` narrows a non-string `code` before its `_WORKLIST_QUALITY_FAILURE_CODES` lookup so a dict, list or `None` code cannot raise while the worklist and gate states still decide. This extends composition and presentation only, not prepared-closeout eligibility, Git publication or semantic acceptance.

## Invariants And Boundaries

Authority remains canonical configuration/task/contract authority, not caller-selected filesystem roots, native folder labels, display titles, queue projections or convenient fallback branches. Expected failures belong to their named refusal/exception translators; a local absence of a guard does not prove its absence from the whole call path. Role/task provenance, approval, semantic meaning, diagnostic status, delivery identity and execution identity are distinct channels.

The inherited L74 read boundary covers read tools, dashboard GETs, status, previews and dry runs. It prohibits changes to local branches, HEAD, working-tree files, the real index, task documents and requirement packets. Named permissions are runtime cache files; recorded comparison reports/captured objects/review pins; closeout-preview enclosure worklists/quality reports/judged objects; the call-diagnostic records each completed call writes, namely the daily tool-answer line and detail files and the workspace River event; and explicitly requested configured-upstream freshness fetch effects inside Git state, including fetched objects, remote-tracking refs/reflogs, FETCH_HEAD, followed tags and Git housekeeping. No freshness argument means no fetch. Reading the running-server inventory (`server_info` and a `runtime_install` dry run) also removes the record files of dead server processes under the coordination root's `runtime/servers/`, because the server-record contract makes the next reader remove a dead process's record. Other refs/tags and unrelated directories are outside these permissions. Unrecorded captures use disposable storage; inability to preserve a reader owner's boundary refuses rather than choosing another write location. This is an inherited cross-owner contract, not a newly executed audit of all reads.

Memory-quality checklist readiness is not code certification or a universal acceptance verdict. Diagnostic drift and without-proof rows do not become curator actionability. Governing-overview `.findings` always join `repair_findings` (`memory_quality/controller.py:679`), while `.observations` remain non-gating and the summary stays outside the closed certification-check catalog. Separately, knowledge-gate worklist items join `repair_findings` via `evaluate_leaf_onboarding_gate` and `_with_gate` (`controller.py:721-729, 787-790, 793-814`) only when their kind refuses (`knowledge_gate/gate.py:504, 686-722`), whereas advisory worklist kinds (including weakness items) remain report-only. Official and leaf comparison provenance cannot be interchanged. Converted commit validation/worklist gating is narrower and more specific than the withdrawn historical universal that ordinary transaction paths automatically run every suite, coherence check or independent review.

Task authoring publishes canonical truth and invalidates semantic/readiness projections through its owners, without taking permission from activation or queue state. Per-contract activation, exact source synchronization and retained conflict recovery remain distinct from task prose. Structural dispatch keeps its seat transaction and correlation evidence inside admitted owners. Ordinary messaging is replacement-aware; the initial brief is the exact-pinned exception. Failed briefing permits retirement only when the matching generation is positively proved unbriefed; missing, unreadable or contradictory evidence refuses reconciliation. Pause is a stop-only operation; checkpoint is an explicitly chosen unfinished-line publication and does not retire completed seats. PR landing records remote-delivered commits through the shared landing writer and requires reachability; optional memory landing does not waive later carryover/cleanup checks. These inherited boundaries are preserved without claiming new execution evidence for every route.

No read or comparison ranks, scores, approves, certifies semantic neutrality or decides no consequence merely from structural validity or empty results. Authored acceptance remains authored. Historical portable exports were not filtered reads or Markdown projections and imported no Git ancestry; structural merge was not semantic compatibility. Those distinctions survive as intent even where the old implementation retired.

## Historical And Verification Limits

Earlier suite sizes, module line counts, catalog pins, byte-identical comparisons, real-path walks, mutation results, three-leaf contrast, live gates and pass-with-notes statements are dated historical claims, not a fresh execution or acceptance verdict.

KS/ICR canonical database write/snapshot/merge/export/facet/supporting-record/family-integrity and publication/baseline mechanisms are historical. Their old no-non-test-importer statements and later L31/L34 wiring repairs must not be applied to the present converted route. The `review-record-comparison` CLI and freeze producer are retired; surviving generation decoders/reopen/reclamation support historical artifacts rather than new canonical dataset publication. Old missing-location discovery, migration/census CLI and no-caller statements remain named historical limits whose original witnesses were not re-established here.

Named inherited limits retained without fresh resolution: CAPS typed taskless absence end state A versus shipped convention B; Eve dispatched live-seat D22/settings-chain ownership L17 versus L15 produce-side evidence; CAPS L20 D32 readiness/closeout-consumer reach; CCR R05 frozen admission/finalization, ordinary R16 telemetry and complete R07/R08 production orchestration gaps; relocated absolute coordination-root source resolution under ICR-R12/R13; ICR-R25 browser journeys and cleanup/restart acceptance; deeper second-order ICR-R31 family reach; ICR-R15 knowledge-generation versus code-only assessment comparability; ICR-L47 per-identity revision-query performance debt; historical reclamation automatic-caller debt; MIK-L03 code-tree selection gap 1; MIK-L14 Q4/Q7 limits and same-leaf revert R6-1; unsigned subtree/page tokens; L31 R3-N1 narrow-side cardScope wording; MIK-L32 exact-blob unknown attribution before re-recording; and the archive confinement same-rights TOCTOU window. Where the card named a ruling without supplying its old task/report witness in this checkout read, the name is retained as uncertainty rather than silently declared resolved.

The former continuation-only family-source loss is not stated as an established present defect: `_members` now includes claim-only revision IDs in its exact membership lookup. This static predicate does not by itself certify every assembled continuation/browser path. Similarly the MIK-R112 exclusion record describes the launch payload; the bridge consumer's host-actual ambient suppression and new CODE acceptance remain unestablished.

Preserved reference identities and excluded status/coverage/route metadata establish custody, not a new lifecycle status or adoption receipt.

## Retained Route And Coverage Metadata

These inherited tables are retained verbatim for navigation and custody. Their status/coverage cells are not a new lifecycle, test, or acceptance verdict.

| Field                  | Value                                      |
| ---------------------- | ------------------------------------------ |
| sourceRoute            | `mcp/src/agents_remember/application/`     |

## The one-call setup surface

The route gained the two modules the one call a new user makes needs. `caller_harness.py` answers which provider is the calling chat's own harness from the MCP client name the transport reports, and answers none rather than substituting the first provider the host lists. `user_settings_init.py` owns the one write into the developer's user settings file — the harness of each role, created exclusively at mode 0600 only when that destination is absent, with an existing file read and reported and never written, merged, completed or re-moded. The host block is not written here: `paseoRuntime` belongs to the MCP authority settings file and the launcher's first-run stage establishes it. `application/runtime/skills.py` was removed with the skill-install entry it fronted.

`memory_init_tool` in `memory_initialization.py` measures the knowledge foundation without authoring records. A changed non-preview scaffold with admitted converted storage refreshes eligible briefs from the paired code branch and returns any refresh advisory. For a complete tree, its `nextAction` reports `recorded` or `not-recorded` before asking the developer to start the Architect, which organizes a regular foundation task with a Curator. The nonlegacy unavailable-publication branch uses the same state-first handover while retaining its state, path, code and detail. A partial index keeps its named-file repair and index-rebuild action; legacy format keeps its conversion route, and context admission keeps its own refusal and next action.

The explainer composition binds serving to the existing comparison, evidence and frame owners. Build and every explicit Update prepare the exact recorded or planned comparison with measured side states, supplemental packet/document/reference receipts and the verified agreed manifest. Measured loss stays a limitation; absent required preparation input is a named refusal. Planned owner/reference and intended claim authority remain distinct from numbered recorded comparisons. The frame store persists admitted part maps, enforces revision/task byte bounds without silent revision eviction, and receipts only explicit developer removal or task archive reclamation. Archive cleanup first retires each explainer, then removes only its admitted task or named explainer-root artifacts while preserving pending recovery material and lock files.

`application/settings/` owns the Dashboard settings service beside that one write. `service.py` composes strictly write-free state (`get_settings_state`), dry-run validation (`validate_settings_patch`) and the locked save (`save_settings_patch`), which holds the external write lock, re-checks live host reachability, re-validates the candidate inside the writer's `prepare_candidate` callback and refuses with `settings-validation-failed` when nothing may be written. `readonly_reader.py` reads the file through an `O_NOFOLLOW` dirfd without chmod or byte mutation, returning an etag and an explicit parse error; `dirfd_writer.py::atomic_write_user_settings` publishes under a pinned owner-verified directory descriptor, staging a private pre-moded `fsync`'d temp file and using `os.replace`/`os.link` so an existing file is never chmod'ed, and surfaces a directory-fsync `durabilityWarning` or a `protectionRestoreError` instead of masking a completed save. `locks.py` keeps that write lock outside the configuration folder under `<AR_STATE_HOME>/locks/` (honoring an absolute `XDG_STATE_HOME`) with an in-process mutex taken before the POSIX `flock`. `app_projection.py` projects only allowlisted installation keys and redacts provider `env` values to their key names, `provenance.py` names per-field repository overrides and host profiles, `catalog_validation.py` with `catalog_row_checks.py` check candidate harness, model, effort, mode, feature and service-tier rows against the live catalog using a per-request selected-model memo and non-blocking dependent clears, and `curator_validation.py` validates candidate `curatorPipeline` profiles in memory through the same prompt-budget and host-seat exclusion checks the pipeline pre-flight uses. None of these owners is a Git or semantic acceptance route.

## Background checks and citation previews

The `memory_quality` application package shares its bounded run registry between full checks and citation previews. `citation_runs.py` admits and executes preview-only work against configured or contract-bound scope. `run_answers.py` supplies shared poll response shapes; the controller retains scope validation, quality execution and publication. Run identity includes operation and immutable selectors, and retained/polled results are detached copies. `tool_answer_log.py` serializes in-process budget accounting with a reentrant lock while retaining cross-process file exclusion.

- No prior text removed. The current implementation adds exact explainer evidence preparation, planned authority, explicit frame removal and named outside-task environment cleanup to the application route.

The frame store accepts WebM and MP4 through the usual asset admission and publication path. It records their media types in the verified manifest.

## Curated-pipeline model backends

`application/curation_pipeline/backends/` provides the rank-21 stateless model-backend seam (`CurationModelBackend` in `protocol.py`) and its two implementations built by `factory.build_backend`:

- `host_seat.py` (`HostSeatBackend`), `host_seat_wait.py` (`await_turn`, `WAIT_SLICE_SECONDS = 40`, `_ended` classifying `read.later_turn` as `turn_later_turn:*`), and `host_seat_scratch.py` (`ensure_scratch_root`, `write_prompt_file`, `remove_prompt_files`, `_verify_owned_private_dir`, `_sweep_stale_prompt_files`): reach cloud subscriptions exclusively through `HostPort` (catching host-neutral `HOST_FAILURES`), require `max_context` and validate `prompt_budget()` fail-closed at construction and per call (`slice_overflow`), launch seats idle (`prompt=None`, `tool_server=None`) in one fixed owner-checked `0o700` reusable per-user folder (`<state>/agents-remember/ar-curation-pipeline`, with pre/post-`mkdir` `lstat` refusing symlinks/non-dirs/wrong-uid/loose modes without `chmod`, forbidden-root confinement before `mkdir`, and `>24h` regular `prompt-*.txt` startup sweep), refuse launches lacking a verified `serverExclusion` record (`_require_exclusion_cleared`), run every turn including Turn 1 via `send_message` + bounded `read_turn` slices (failing closed on `permission`, truncation, `failed`/`cancelled`, or unavailable-seat reads), hand off prompts exceeding `max_message_chars` via exclusive `O_CREAT|O_EXCL|O_NOFOLLOW` `0o600` per-seat prompt files tracked on the seat, default `reuse_session=True` with Turn-1/hash-change `shared_prefix` deduplication, dual `_retained_tokens`/`_billed_tokens` accounting (`session_telemetry`), proactive pre-turn rotation (`COMPACTION_SAFETY_MARGIN_TOKENS = 24_576`), and single fresh-seat rotation retry on recoverable mid-leaf seat loss, and attempt seat archival plus tracked per-seat prompt-file unlink on close, failures, uncertain launches, `BaseException`, and exhausted JSON retries (`remove_scratch` and `SCRATCH_PREFIX` removed; unlink `OSError`s log warnings, failed or uncertain-absent archival leaves owed seat debt, seat-change notification is optional, and the `>24h` sweep leaves recently orphaned prompt files intact).
- `openai_compat.py` (`OpenAICompatBackend`): single local-AI HTTP plugin using `httpx.Client`, fail-closed `prompt_budget()` (`overhead_tokens=0`), pre-call `check_request_budget` (`slice_overflow*`), and repair-retry message-token checks (`complete_json` counting repair messages via `_messages_token_count` and returning `prompt_budget_exceeded`), `profile_fingerprint()` (redacting `extraBody` via `token_gate.sanitize_extra_body_for_fingerprint` into sorted keys + SHA-256 digest), `profile.effective_max_tokens` pass-through (honouring explicit `request.max_tokens` overrides), Pydantic-generated `response_format` schemas (when `expect_json` and `structuredOutput != "none"`, leaving caller `extraBody.response_format` intact when omitted) with schema-only HTTP-400 fallback marked by `_exchange` and cached by `complete_json` only after a verified HTTP-200 usable JSON object (`dict`) completion (or non-JSON reply when `expect_json=False`), zero-regex HTTP-400 error-body context-overflow vs schema-rejection classification (`is_context_length_error_body`, `is_schema_rejection_error_body`) plus gateway error-text classification for `finish_reason=length` (e.g., HTTP 502 `structured_output_failed` in `_structured_length_exhaustion`), reasoning-content telemetry separation and `reasoning_exhausted_tokens` length classification (requiring non-empty reasoning on empty-content HTTP-200 replies in module-level `_parse_body`), 2-tier prompt prefix layout (`shared_prefix` + `user_prompt`) and cache-token reading (`prompt_tokens_details.cached_tokens` / `timings.cache_n`), single `extra_body` pass-through where generated core keys win, extracting successful completions as received while redacting API keys across full status-error bodies before 400-char clipping, bounded transient retries (`429`/`5xx`/timeout), and structured `LLMCallResult` errors for `httpx.InvalidURL` and non-2xx responses.
- `json_extract.py` (`extract_json`, 54 lines, zero regexes) runs strict `json.loads` unmodified before accepting at most one outer Markdown fence (`_unfenced` -> `strip_markdown_fence`) and fails closed on surrounding prose, think tags, or malformed JSON with exact line/column/±80-char `JSONDecodeError` diagnostics (`format_diagnostic`).
- `token_gate.py` (`count_tokens`, `compute_prompt_budget`, `check_request_budget`, `sanitize_extra_body_for_fingerprint`, `sanitize_profile_fingerprint`, `profile_fingerprint_with_digest`) uses vendored `tiktoken` (`o200k_base`) with a deterministic 4-char/token fallback, computes fail-closed prompt token budgets (`PROTOCOL_AND_TOKENIZER_MARGIN_TOKENS = 4_096`, `MIN_PROMPT_BUDGET_TOKENS = 8_192`, no arbitrary 160K ceiling), applies harness overhead only when passed by `HostSeatBackend`, and redacts `extraBody`/`extra_body` values via an unspoofable `_RedactedExtraBody` marker before persisting provenance or emitting `slice_overflow` diagnostics.

`token_gate.py` now delegates its fail-closed budget arithmetic to the kernel: `compute_prompt_budget` calls `kernel/settings/prompt_budget.py::compute_curator_prompt_budget` and re-exports `MIN_PROMPT_BUDGET_TOKENS` and `PROTOCOL_AND_TOKENIZER_MARGIN_TOKENS` from that owner, so the 4,096-token protocol margin and the 8,192-token floor are declared once and the same rule validates candidate curator profiles in the settings service. The vendored `o200k_base` counting, the deterministic 4-char/token fallback and `profile_fingerprint_with_digest` remain here.

## Guided curation pipeline core

`application/curation_pipeline/` implements the stateless rank-21 4-stage (Stages 0–3) context-aware coarse-batched guided curation core directly over AR's canonical in-process primitives:

- `ar_bridge.py` (`InProcessARBridge`, `BridgeStats`, `registered_item_kinds`, `leaf_document_ref`, `author_structured_references`, `revise_reference_note`, `publish_coherence_live`), [coherence_binding.py](curation_pipeline/coherence_binding.py.md) (`observe_semantic_prepare_bindings`, `validate_scratch_coherence_binding`, `verify_live_coherence_prepare`, `build_live_coherence_publish_payload`), [publication_fs.py](curation_pipeline/publication_fs.py.md) (`_read_regular_file_bytes`, `_exchange_existing_checked`, `write_atomic_bytes`), and [publication_gates.py](curation_pipeline/publication_gates.py.md) (`owned_quality_writes_from_receipts`, `restore_owned_quality_pair_cas`, `verify_pre_promote_coherence_binding`, `flush_staged_questions_for_coherence`, `compensate_flushed_open_questions`, `PartialExternalEffects`, `run_live_gates`) enforce configured leaf writer admission before scratch writes, track authorized writer effects, buffer scratch `raise` rows in `StagingOpenQuestions` with locked CAS compensation via `TaskDocOpenQuestions.revert_owned`, delegate `curation_bundle`, `citation_fix`, `untruncated_judgment_anchors`, `author_structured_references`, `revise_reference_note`, `route_index_refresh`, `leaf_write_report`, `run_memory_quality_request` (structured finding and open-worklist extraction live in `stage3/mqc.py`), `knowledge_integrity_check` (in-process `validate_tree` against base + working code), and `curator_coherence_tool` / `publish_coherence_live` (with exact lowercase `caller.role = "curator"`, judged `expected_evidence_digests`, and strict semantic prepare binding checks) directly in-process while writing run outputs under `cfg.out_dir`.
- `orchestrator.py` (`run_curation_pipeline`, `_run_managed_curation`, `_execute_stages`, `promote_repair_transaction`, `_build_provenance_doc`, `_finalize_run`), `config.py` (`PipelineConfig` with optional `event_sink` and `writer_lease_held`, `PipelineEventSink` Protocol, `emit_pipeline_event`, `SUPPORTED_ITEM_KINDS`, `StopReason` including `GATE_FAILED`/`FORMAL_VERIFICATION_REQUIRED`/`REPAIR_TARGET_VIOLATION`/`CHECKPOINT_DRIFT`/`UNSTRUCTURED_REVIEW_DIRECTIVES`, `MODEL_STOP_WORDS`), `prompts.py` (`CANONICAL_VOCABULARIES`, `build_system_contract`, `contract_sha256`, zero-regex field-aware `sanitize_prompt_value` preserving `_PRESERVED_CONTENT_KEYS` including `diffs`/`source_diffs` while normalizing `_VOLATILE_META_KEYS`, `build_stage1_cards_prompt` placing stable `--- CARDS ---` before variable tails, `build_stage3_repair_prompt` ordering static shared context ahead of variable per-batch payloads), and `batching.py` (`pack_batches`, `pack_heading_ranges`, `validate_quote_grounding`, `BatchModelClient` with `call_id_prefix` and `event_sink` emitting live `call_started`/`call_completed`, `execute_batched_items` with duplicate reply-ID rejection, `run_halving_batches`) order Stages 0–3, stream nonterminal run/stage/call/gate/rotation progress events via optional `PipelineEventSink` (wired through `orchestrator.py`, `batching.py`, `stage3/mqc.py`, `stage3/coherence.py`, `repair/scoped_repair.py`, and `backends/host_seat.py`), write `post_mqc_checkpoint.json` on completion, generate AR-literal contracts, pack dual-bound coarse batches (input budget, 45% output-budget cap floored at 1 item so a single oversized-output item still fits if within input room, and `maxItemsPerBatch`) with shared typed recursive halving (`run_halving_batches`, unique monotonic call IDs, slice-contained single-item retry budgets, separate permission/tool-use vs reasoning-overflow stops, recorded returned `CallRecord` entries omitting `raw_text`/`reasoning_text` on serialization, authored-only rationale keeping provider reasoning telemetry-only, and zero-regex diff header parsing), and in `_finalize_run` (shared by Round-1 and scoped repair after setup enters the protected stage run) isolate backend close and `handoff.json` write failures from flushing `llm_calls.jsonl` and `run_provenance.json` (recording `profileFingerprint`, `contractSha256`, `bridgeStats`, and conditional `hostSeat` telemetry when the backend supplies `session_telemetry`, while recording close/flush errors if archival or I/O fails).
- `stage1/renderer.py` (`CardDecision`, `SectionEdit`, `NoteRevisionEdit`, `CardPlanScope` with separate `required_note_refs`, `_check_ref_bounds`, `plan_card_decision`, `index_heading_sections`, `relocate_overview_r80_7_citations`) and `apply.py` (`apply_card_plan`, `_run_card_writes`, `abort_on_card_failures`, `is_counted_card_change`, `shared_card_authoring_scope`, `write_card_markdown`, `delete_card_pair`, `_apply_note_revisions`) replace GFM table surgery with zero-regex typed Pydantic card decisions (rejecting new `overview.md` citations without `reference_number` per `R80.7`, forbidding raw `[N]` markers, GFM citation tables on `summary`/`governing_overview`/`finding`, conflicting `add_citations`/`withdraw_refs` on `required_note_refs`, and enumerated URI prefixes, preserving canonical `.md.md`/`.md.json` identity and untargeted child headings while leaving source-path resolution to `card_authoring`) and scratch-worktree card-plan application (`apply_card_plan` unlinks `delete` pairs sequentially via `delete_card_pair` before snapshotting, enforces up-front `note_only` refusal, wraps `card_authoring.author_structured_references` in `card_authoring.protected_note_refs`, delegates disk note immutability to `card_authoring.revise_reference_note`, and restores individual files on specified errors or new unresolved targets; Stage 0 `R80.7` overview relocation writes via `apply.write_card_markdown`, `citation_fix` has its own write path, and `MemoryTransaction` protects live memory).
- `draft.py` (`HandoffDraft` with semantic `merge_history_rows` cover deduplication, `ProvenanceLedger` with `remove` and unconditional zero-call `verify_handoff_coverage`, `PatchScope` with `allowed_remove_history_subjects`, `write_strict_handoff`) + [draft_patches.py](curation_pipeline/draft_patches.py.md) (`_new_entry_id_authorized`, `_check_patch_scope`, `_draft_owner_conflicts`, `_apply_patch_core`, `apply_scoped_repair_patch`, `apply_repair_patch`, re-exported by `draft.py`), `stage2/dtos.py` + `stage2/handles.py` (`StoredId`, `ProposalRef`, `EvidenceRef`, `(owner, kind)`-bound resumable `LocalHandleAllocator` with `allow_new_entry_title_update=False` default and `entry_owners_compatible`, `owned_handoff_handles_for_subject`, `ProblemBag`, canonical AR decoder validators `validate_entry_problems`/`validate_patch_pre`/`format_validation_problems`), `stage2/candidate_briefs.py` (`<= 24k` Tier-1/Tier-2 bounded briefs with `touched_routes` prefix expansion and `stale_invariant`-precedence duplicate merging), `stage2/family_history.py` (`sync_family_member_routes` / `_flip_family_history` preserving `examined` strictly on eligible `rerouted` rows with exact trigger-entry provenance, `check_changed_family_record` requiring empty `records[]`), and `stage2/closure.py` (`sync_attached_invariant_covers`, `align_unreanchored_moved_rows`, `sanitize_dependent_record`, `cleanup_superseded_same_file_hunks`, re-exporting family route closure) enforce O(1)-indexed strict three-section handoffs, narrow allowlisted deterministic provenance (`stage1_deleted_uncarded_no_impact.v1`), deterministic AR closure alignments across draft and stored families, per-subject cover ownership, and scope-authorized removal guards (`remove_record_keys`, `remove_entry_ids`, `remove_history_subjects`) with `DispositionFlipRecord` telemetry instead of semantic disposition flip bans.
- [bundle_gate.py](curation_pipeline/bundle_gate.py.md) centralizes zero-regex fail-closed curation-bundle completeness gating (`require_complete_bundle`, invoked on every `ar_bridge.build_bundle`, Stage 0, and Stage 1 bundle build before persistence), clamped `diffText` detection and hunk-scoped full `stage0.file_diffs` fallback (`resolve_invariant_hunk_diffs`, `resolve_stage2_hunk_diff`, `extract_hunk_block_from_diff`), prior-pass `knowledgeChanges` anchor/cover projection (`knowledge_change_anchor_ids`, `required_cover_ids_from_anchors`), nested `onboarding/onboarding/...` card/sidecar keying (`sidecar_entry_card_rel`, `pass2_bad_card_rel`), component-wise `os.lstat` path confinement (`inspect_confined_lstat`, `read_confined_recreated_diff`), and symlink-safe strict onboarding sidecar JSON loading (`load_confined_onboarding_sidecar_json`).
- `stage0/prep.py` (zero-LLM Pass-1 `citation_fix`, fail-closed bundle completeness and worklist-kind validation, NUL-delimited `-z`/`--literal-pathspecs` and confined `lstat` diff capture including staged-deleted/recreated files without following symlinks, non-truncating `shared_prefix` sizing, symlink-safe Python AST and TS/JS test scanning; `verify_registry_kinds` retained for CI tests), [stage1/targets.py](curation_pipeline/stage1/targets.py.md) (zero-regex, zero-direct-write Stage 1 target classification, confined component-wise `os.lstat` checks, captured-tree rename/copy detection, zero-LLM deleted-uncarded leaf short-circuiting, scoped target observation, and post-rebuild `onboarding:<rep>` `no_impact` deterministic trace emission), `stage1/cards.py` (dual-bound small-card batches, per-card/chunk/scoped `allowed_actions` guards, heading-anchor or stale-ref chunking without card slicing, largest-first diff summary fallback, max-1 non-duplicate per-card mechanical re-ask preserving healthy sibling cards, single-pass Pass-2 `citation_fix` verification aborting `GATE_FAILED`, onboarding traces, and `run_scoped_card_directives` keeping `required_note_refs` separate from `required_stale_refs` and loading sidecar refs unconditionally for requested note revisions), `stage2/knowledge.py` + [stage2/unexplained.py](curation_pipeline/stage2/unexplained.py.md) + `stage2/relations.py` + [stage2/dependent_removal.py](curation_pipeline/stage2/dependent_removal.py.md) + [stage2/dependent_evidence.py](curation_pipeline/stage2/dependent_evidence.py.md) (quote-grounded Stage 2A invariants/same-file/per-target-grounded unexplained hunks with required-cover ungrounded downgrades, same-file rank guards, and covered delete-only `no_invariant`-only admissions, Stage 2B family shape/membership validation with route-matched Tier-1 briefs, unassigned-invariant memberships, pure finite 80-state `decide_dependent_action` dependent removal policy paired with fail-closed sanitized `run_git` diff-tree/sparse/confined-`lstat` deletion evidence, stored same-owner `handoff:` aliases, key-only `dependent_handoff_handles`, strict `split_record_filename` parsing, early `redefer` disposition parity, and canonical `action='retire'` removal synthesis bypassing `sanitize_dependent_record`, cross-channel `remove` rejection, and generic worklist triage; MIK-R06 rule 3 `guarantee-changed` enforcement lives in `knowledge_writer/worklist_checks.py` and `knowledge_gate/predicates.py`), `stage3/publish.py` + `stage3/mqc.py` + [stage3/mqc_findings.py](curation_pipeline/stage3/mqc_findings.py.md) + [stage3/sidecar_index.py](curation_pipeline/stage3/sidecar_index.py.md) + `stage3/rejudge.py` + `stage3/rejudge_context.py` + `stage3/coherence.py` + `stage3/coherence_truth.py` (outgoing-draft dependent-removal guards before dry-run/commit and post-patch last-write-wins dependent bounds, O(1)-per-round symlink-confined `CommittedSidecarIndex` with incremental post-write refresh, canonical slugged knowledge-path and `entry <id>[.<field>]` parsing, `PackedBatchSpec` per-iteration dynamic batch repacking and attempt-2 feedback fitting, `round_num=rn` MQC artifact threading, 1-based coherence judgment indexing via `resolve_one_based_index`, single-round deduped writer/MQC repair with `GATE_FAILED`/`LLM_SCHEMA_INVALID` stops and zero-regex recursive-halving MQC batches inside the isolated candidate transaction, chunked fresh single-invariant rejudgment with scoped diffs or full-diff fallback, non-destructive withdrawal, and cross-process `prior_logged_call_ids`, and multi-candidate `curator_coherence` halving grounded in deterministic Git-diff truth facts and deleted-card fallback refs with judgment-time evidence digest binding across `code:`/`memory:`/`task:` carried into canonical `prepare` -> `publish` -> `validate` closure), `worktree_tx.py` + `scratch_routes.py` + `publisher.py` (Git-backed isolated `MemoryTransaction` with configured leaf admission, private-index `pre_tree`/frozen `candidate_tree` deltas, Round-1 authorized path and shared-JSON effect checks via `validate_authorized_effects` and Round-2+ file/shared-JSON/invariant-only-sidecar confinement via `validate_confinement`, dead-PID scratch pruning, isolated scratch MQC sharing `evaluate_leaf_onboarding_gate`, and per-path `Publisher` under full-commit `SIGTERM` deferral with `renameat2(RENAME_EXCHANGE/RENAME_NOREPLACE)` / `os.link` per-file destination protection, live derived route-index refresh including pre-existing dirty caches, durable brief-refresh manifests, and best-effort rollback of owned applied paths preserving external edits, derived caches, and the RAM-captured enclosure quality pair on late-gate refusal, retaining a completed publication when deferred `SIGTERM` fires after promote), and `post_mqc_checkpoint.py` + `repair/scoped_repair.py` (SHA-256 verified `checkpoint_refs.json` — including persisted `deletedDependentDocs`, `sharedPrefix`/`sharedDiffFiles`/`sharedHasVerifiedTests` — and `post_mqc_checkpoint.json` written as two separate files with live-tree drift guards, canonical `memoryReviewState` directive verification via `verify_canonical_review_directives`, and one zero-regex `<= 450L` prose-invariant `RepairDirective` executor `run_scoped_review_repair` that restores `shared_prefix`, fails closed with `UNSTRUCTURED_REVIEW_DIRECTIVES` on legacy prose verdicts, enforces file/shared-JSON confinement via `_verify_tx_confinement`, renews MQC, coherence, and in-process KIC delta, and delegates sequential RAM-snapshotted `handoff.json`/`post_mqc_checkpoint.json`/`checkpoint_refs.json` restoration when `not tx.promoted` to `orchestrator.promote_repair_transaction`).


### Guided-Pipeline Pre-Flight and Writer Lease

[backends/preflight.py](curation_pipeline/backends/preflight.py.md) owns exact profile resolution, Claude-only `host_seat` `serverExclusion` verification on pinned Paseo, `probe_openai_structured_output` (HTTP-200 chat-shape JSON-object verification requiring `ok` to be Boolean `true` after pre-extraction API-key redaction and single-fence extraction, permitting extra keys, with fail-closed HTTP-400 classification), and the read-only `ar-curate-check/v1` pre-flight check. [lease.py](curation_pipeline/lease.py.md) owns the unified resolved-`memory_root` writer lease pathname (`<coordination_root>/locks/curation-<sha256[:16]>.lease`) shared across CLI `curate` and detached `_curate-execution` plus the 30 s `SIGTERM` commit deferral guard (`sigterm_guard`, `defer_sigterm_during_commit`) invoked by `cli/curate.py`, `cli/pipeline/curate_execution.py`, `cli/pipeline/curate_outcome.py`, `publisher.py`, `worktree_tx.py`, and `ar_bridge.py` (while `orchestrator.py` catches and records `TerminationRequested` cleanly without installing a deferral guard itself).

### Sync-Time Stale Entry Evaluation and Leaf Propagation

[knowledge_gate/sync_stale.py](knowledge_gate/sync_stale.py.md) (`evaluate_sync_stale_entries`, bound through [knowledge_gate/adapter.py](knowledge_gate/adapter.py.md)) evaluates sync-time `RLZ-*`/`PRF-*` currentness across code diffs and onboarding sidecar changes. [knowledge_worklist/leaf.py](knowledge_worklist/leaf.py.md) gathers ancestry-bound unresolved `extra_stale_paths` from leaf and parent-master `sync-stale-entries.json` sidecars via `stale_entry_paths_for_leaf`, and [knowledge_worklist/classify.py](knowledge_worklist/classify.py.md) (`is_stale_at_base`) plus [knowledge_worklist/compute.py](knowledge_worklist/compute.py.md) (`_first_entries`) prune entries already repaired at `(B, K_B)`. [landing_answer_shapes.py](landing_answer_shapes.py.md) bounds inline `memoryRepairDebt.staleEntries` at 10 (`_bound_sync_repair_debt`), attaches pre-PR preview/masterFullCheck keys (`_attach_pre_pr_integrate_keys`), and preserves `master-full-check-{not-attested,unconfigured,failed}` refusal detail through `_KEEP_GATE_DETAIL_CODES`, narrowing a non-string `code` (such as `worktree_sync`'s dict leg) before the set lookup and keeping `detail` when `state` is `knowledge-gate-refused`; [worktree_tools.py](worktree_tools.py.md) wires `code_repository_name`, `certification_profile`, and `landing_workflow` into `WorktreeArgs`.


### Uniform WriteManifest, ValidationProblem, and `refresh_briefs` Opt-Out

[memory_quality/manifest.py](memory_quality/manifest.py.md) (`attach_quality_contracts`), [memory_tools.py](memory_tools.py.md) (`citation_fix_tool`, `route_index_refresh_tool`), [knowledge_write_route.py](knowledge_write_route.py.md) (`leaf_write_report`), [file_briefs/folder.py](file_briefs/folder.py.md) (`PartialBriefWriteError`), and [knowledge_writer/report.py](knowledge_writer/report.py.md) emit uniform `WriteManifest` and structured `ValidationProblem` contracts with declared input kinds while `citation_fix_tool` and `leaf_write_report` expose `refresh_briefs: bool = True` preserving the default `INV-T50898` refresh.

## Evidence

- The capsule compilation outcome shape: `CapsuleCompilationOutcome` carries exactly one of a compiled capsule or the typed refusal explaining it, with the manifest present in both shapes (`role_capsules/compilation.py:47-92`). The operation itself is `_compile_task_capsule` → `_compile_routed` (`skill_resources/capsule.py:223,257`). [99]
- The capsule compilation outcome shape: `CapsuleCompilationOutcome` carries exactly one of a compiled capsule or the typed refusal explaining it, with the manifest present in both shapes (`role_capsules/compilation.py:47-92`). The operation itself is `_compile_task_capsule` → `_compile_routed` (`skill_resources/capsule.py:223,257`). [423]

- Preview admission reuses the registry and scope controller. [519]
- Run identity includes operation and selection. [520]
- Shared budget accounting is serialized. [521]

- Requested certification is explicitly selected repository-profile work through Dagger and commits nothing. The profile and loader are still authority for that requested Gates 1–4 work; a selection named `closeout` is not an automatic closeout invocation. Ordinary closeout runs no gate but the invariant gate, retains exact candidate/approval/lineage checks and code-then-memory Git publication, and does not run certification, code-quality checks, test suites or independent review. A missing profile or certification result does not block that transaction. This does not remove canonical Curator/Reviewer duties or confer independent semantic acceptance on diagnostics. [496]

- The curator run uses the converted history-file trace gate. A missing answering row leaves an open item with MISSING_CODE; unreadable converted comparison sides or required inputs produce INCOMPLETE_CODE. [497]
- The one projection of a realization claim into its source reference. [1]
- The roster's member composition calling it once per claim. [2]
- Per-target resolution and the ordered admission checks. [6]
- The admission order and the three refusals; since MIK-L31 a proof link admits and the undetermined remedy names the cause. [10]

- The comparison binding and the exact per-half link query. [11]

- With no explicit `generation_id`, a closed leaf's read resolves the delivered default first (`review_committed_leaf.py:164-168`), and a leaf that records no delivery keeps the recorded default; a delivery the enclosure claims and the read cannot establish is answered by the delivered resolution's own refusal, never by that default. [17]
- **The traversal's own statement of the union, the author-only pairing, the ruling and the unresolved-and-never-denied rule.** [18]
- Historical successor-line traversal account; references and targets retained for custody. Current boundary: Movement pairs the same recorded relationship identity, without authored successor-line traversal. Unpaired baseline sides remain displayed with the candidate exact-citation search rather than losing the withdrawal half. Historical account: **The whole authored line is read, and the pairing rules: member-wise family pairing, the strict successor form, the withdrawal half.** [19]
- **The display's tested search value, the two-sided and one-sided movements, and the basis sentences that reserve "head" for a row that is one.** [20]
- Recorded snapshot relationships (`review_recorded_relationships.py`) read each snapshot's union relationships and owner identities without selecting or pairing; subject revision comparison (`review_revision_comparison.py`) selects at most one recorded revision per tree (`compared`, `added`, `removed`, or `unresolved`), sorts supplied revisions in `revision_heads`, and expressly excludes multi-head lineage selection (ambiguous multi-head family populations are handled separately in `review_family_context.py`). [21]
- The plural text-route owner reads each declared route and its exact snapshot state. [22]
- **The labelled Git inference measured on recorded repository identities: `external_git_movement` measures the ancestry of recorded addresses rather than similarity rename pairs; `review_rename_inference.py:43-45` declares the `--find-renames` command tuple and `:238-288` produces the three inference states and the sentence that Git rename inference is not proof the invariant moved.** [23]
- **The labelled Git inference measured on recorded repository identities: `external_git_movement` measures the ancestry of recorded addresses rather than similarity rename pairs; `review_rename_inference.py:43-45` declares the `--find-renames` command tuple and `:238-288` produces the three inference states and the sentence that Git rename inference is not proof the invariant moved.** [417]
- **The adapter's one call, and the pane that composes the traversal's own address view.** [24]
- **The new catalogue owner: both snapshots' identity tables, per-row presence, no comparison, no silent drops.** [25]
- **The adapter's delegation: the entry half resolves, calls the catalogue, fills the totals and assembles — the per-subject helpers deleted.** [26]
- **The presence vocabulary and the totals with their agreement validator.** [27]
- **The new policy owner: the one head rule, what it reads, what it returns, and why it is its own module.** [29]
- **The recorded value the policy returns into, carried on the pane.** [31]
- The retained-selection cases assert the single retained revision pair, the known-empty removal with the before head recorded, and the pane's own recorded statements; the former chain/fork policy cases are retired. These are source assertions, not a new execution claim. [32]
- **The confinement itself, now in the admission owner: a changed path of a measured change set (the requested generation's own, or, when that measurement is unavailable, the one this leaf's review publishes), or since L43 an unchanged path a recorded realization of the same comparison links — with the admission carried on the value.** [37]
- The refusals that keep the read confined, and the status an admitted path keeps when the pair's change set was not measured. [38]
- **The third collaborator port that carries this owner into the serving tier.** [45]
- **The production-composition cases: both endpoints' own bytes against an independent `git show`, every non-text kind, a stated bounded expansion, generation binding across a branch advance, the unmeasured-generation confinement, a commit id refused, and the unwired process refused by name.** [46]
- The adapter that lost the private resolver and re-exports the owner's, and the port the production app reads it through. [51] [419]
- **The acquisition owner: exact-path lookup, only `exact_recorded_blob` resolving, unread sides licensing nothing, R05's damage and empty-generation readers consumed.** [53]
- **The task-context pair measurement and the receipt asked twice, so a record that breaks mid-read is stated, never raised.** [54]
- **The comparison's reader over its own two open snapshots, and the adapter's verbatim carry.** [55]
- **The keystone record: the manifest, the layout under the one durable root, the deletion record, the re-derived id and the directory-name agreement.** [58]
- **The two deletion owners differ in order: the code-pin release writes the history record before it deletes the retained object (`review_comparison_reclamation.py:103-119`), while the snapshot discard measures and removes the artifact during the deletion's construction and writes its record afterwards (`:196-208`); both carry the measured digest, and a refused verification removes nothing.** [64]
- **The read-back: one state per channel (four of them since ICR-R21@v1), `unavailable_channels()`, and the live pin measurement leading the release history.** [65]
- **The one durable-root owner the layout asks instead of restating `<task_root>/notes/reports`.** [66]
- **The two typed failures this route's deletion and retention boundaries raise.** [67]
- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: These old freeze/publication tests are no longer the current test functions; retained legacy manifests remain readers, not a current freeze producer. Historical account: **The cases that measure the whole journey, the convergence, the typed absences and the per-channel damage.** [68]
- **The structured-value projection: canonical, bracketed as the pane's own rendering, and bounded with a visible truncation.** [70]
- **The contract that makes `None` mean absence — and therefore the reason a structured value is projected rather than nulled.** [71]
- The structured-value helper assertion checks equal canonical text for equal mappings with different key order. Its fixture-driven both-sides composition/round-trip is retired. [73]
- The one-sided statement cases: the complete present-side statement beside the named absent side, with the comparison's own side-absence code. [74]
- The renderer that owns how the two sides are drawn, and the four branches it decides from declared state. [75]


- Historical canonical-publication declaration account; references and targets remain for custody. Current resolve_published_intent selects the converted memory tree through its derived index; published_dataset_path and PUBLISHED_DATASET_NAME are retired. [78]


- The context owner that decides *which* memory root the declared location is. [79]
- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: The current CLI is the converted file handoff route, not this retired destination/allocation/publication adapter. Historical account: **The CLI side of the seam: the destination selection it now owns, its three refusals, and the route line it completes from the report.** [80]


- The consequence repair this landing forced, stated on the card where the claims live. [82]


- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: The before-half placement adapter retired; current file authoring uses the admitted memory route. Historical account: **The CLI side of the seam: the one gate that decides whether the run may fill the half, and the handoff that delegates what the half then is.** [88]
- Historical baseline-placement argument/refusal account; references and targets remain for custody. The current run loads its contract before dispatching the converted leaf or crossing writer. The baseline-placement argument/check is retired. [89]
- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: Current knowledge_before_half retains dataset-identity readability checks and NOT_RECORDED, not the old BeforeHalf writer product. Historical account: The before half's layout, its origin record, and the four states a writer must consult before it writes anything. [93]
- Historical before-half adapter call-site account; references and targets remain for custody. The retained unreadable_half_refusal is a separate helper; current knowledge_review has no import or call of that retired preflight and reads its resolved derived-index pair. [95]
- Historical baseline-admission read account; references and targets remain for custody. The retained selected_input_unavailable_refusal constructs a named refusal and restoration action and performs no baseline read. [96]
- The seat is derived from the task document and the declared role is validated against it. [100]
- Discovery is separated from delivery: the listing carries no body and one read is re-checked. [101]
- The served tree is the packaged runtime skills copy, and a corpus travels with its origin. [102]
- Historical MCP tool-wrapper account; references and targets retained for custody. Current boundary: skill_resources.operation declares typed capsule/catalog request values and builds skill_catalog_registry through the shared catalog builder; the former MCP compile/list/read entry functions are absent. Role start compiles capsules through role_capsules.launch, and skill resources are served separately. Historical account: The application entry points the registration layer calls. [103]
- The launch compiler: the entry point the serving port is bound to, its named refusals, and the two admittances. [104] [424]
- The free agent's named absence and its own content address; the only producer of a taskless admitted-facts value. [106]
- D13's dual repair: the root read out of the named contract, and the same root carried onto the projection request. [107]
- The seat-addressed routing rule for a caller with no task document: `compile_launch_capsule` dispatches to `_compile_free_agent` (`role_capsules/launch.py:511`), which builds `CapsuleSeatAddress` and calls `routed_admission_for` (`:533-537`); `_compile_without_task_enclosure` (`:412`) is the different path that receives an admitted task document or refuses its missing enclosure. [108] [426]
- The declared exports that make the new names this route's public surface. [109]

- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: The cited compile-tool boundary is retired; current capsule preparation uses the native launch/compiler route. Historical account: The registered MCP boundary the repair had to make usable, and the case that fails if the declared schema loses the field the resolution depends on. [110]

- The retained serving launch module owns the launch request identity value; the compiler and selection live above it, and the removed terminal launch points and resolver are not current callers. [111]

- The `task_reopen_payload` MCP payload builder is declared at this entry point; no `skills_install_payload` builder exists. Anchor: "def task_reopen_payload(" [112]

- `ResponseModel` is the public response-model base. [113]


- `TOOL_RESPONSE_MODELS` is the registry of public response models. [114]


- Canonical memory scope freezes official/leaf authority, both trees, and optional unstamped comparison provenance. [115]

- `route_index_refresh_tool` resolves context and supplies repository/storage authority. [117]

- `build_route_indexes` is the deterministic route-index builder. [118]
- `worktree_status_packet` returns the `WorktreeSummary` the context packet embeds directly, so the state machine's output is checked at the producer. [119]
- `DriftSummaryPacket`, the typed drift seam `_drift_packet` returns. [120]

- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: Current models/read_files declares NamedFile and ReadArFilesResponse, not FileReadStatus. Historical account: `FileReadStatus` is defined in the models type. [121]

- The naming route checks source existence and names readable converted cards, including a JSON-only card. [122]

- Application message transport contains only code and memory. [123]
- Landing input carries the actual two outputs. [124]
- Closed application admission. [125]
- The layer charter paragraph that fixes the one-way direction this seam implements. [132]
- The capsule surface this package consumes and does not re-implement. [137] [428]
- The resolution shape whose missing dataset-identity field makes the read the only source of that value. [151]
- The seam's three original entry points (MIK-R02 later added `select_knowledge_scope` beside them). [175]
- **The read-only handle, the request-level cursor check before the file is opened, and the ordered sequence.** [176]
- **The three snapshot comparisons, each naming the comparison that fired.** [177]
- **The scope-dependent half of the binding, including a position past the end of the selection.** [178]
- The two absence codes and the recorded-but-empty selection served rather than refused. [179]
- The storage layer this seam delegates to. [180]
- The vocabulary this seam takes and returns. [181]
- **The nodes that drive the task-free baseline read and the binding refusals through the public seam.** [182]
- The seam's four entry points. [183]
- **The ordered body: verify both sides before either selection, select each side with the one policy, compare, collect absences, refuse an empty union, display, page.** [184]
- **Both sides verified before either is selected, and the three comparisons inside each.** [185]
- **The binding computed before either file is opened, and the per-side effective selector it digests.** [186]
- **The cursor check order: policy, selector, filter, then the snapshot pair.** [187]
- **The page arithmetic: the comparison total on every page, the cumulative returned, and the display's own two numbers beside it.** [188]
- The per-side absence vocabulary and the recorded-but-empty selection served rather than refused. [189]
- The four input classes a failed read is mapped onto. [190]
- **The nodes that drive the real candidate write, the missing side, and the substituted-snapshot refusal through the public seam.** [191]
- The read-side row counts now resolve the dataset's own generation instead of the build's table list. [192]
- The diff-side row counts do the same, so coverage describes the dataset it measured. [193]
- The retained opened-file selector accepts only this build's one schema, and a created store declares the composed CURRENT_GENERATION; neither is registry dispatch. [194]
- Another declared user_version is refused rather than migrated or guessed at; the separately retained structural guard checks the composed schema against its recorded fingerprint. [195]
- A created store declares the one composed CURRENT_GENERATION, not a registry's last entry or generation 5. [196]
- The retained opened-file selector reads PRAGMA user_version and accepts only the one declared derived-index schema; other versions are refused with conversion guidance. [197]
- The created-file declaration is the one composed CURRENT_GENERATION; no openable-generation registry is consulted. [198]
- The composed CURRENT_GENERATION and its fingerprint guard declare one structurally pinned derived-index schema, replacing the retired registry of openable canonical generations. [199]
- **The two members this leaf registered on the shared operation vocabulary.** [201]
- The retained opened-file selector and composed CURRENT_GENERATION carry the one-schema opened/created-file contract, not registry or mixed-generation dispatch. [202]
- The shipped comparison it composes and adds nothing to, and the adapter call that invokes it — now one step of a composition that measures the inventory first and branches on the selector. [209]
- Historical L20 matrix/view-kind selection is retired with the envelope tables. The current review adapter reads no matrix; a requested records collection publishes no records page and receives its named refusal. [210]

- Each sync side's journal record: its pinned authority and progress, the parked candidate, a continue's omission report, and a legacy database conflict kept unparsed so that a continued sync refuses. [216]

- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: The old ingest placement/baseline adapter is retired; current file ingest does not place that database half. Historical account: **The adapter that declares the baseline argument and passes it into that selection — and, since 260915-KS-L45, derives its candidate directory from the contract and places the baseline into the review's own half.** [222]
- Historical baseline-argument account; references and targets remain for custody. Current knowledge-ingest declares contract, hand-off list, authorization, commit/json and crossing arguments, with no settings option, and dispatches the admitted converted file writer. The baseline-placement argument and route are retired. [509]

- Converted-memory sync attempts to settle the generated briefs ignore stanza before reporting remaining conflicts. An authored conflict or an edit to the working conflict stays open for resolution. [228]
- The layer rule that forces the split, enforced by a test rather than documented. [229]


- Historical canonical-publication dataset-path account; references and targets retained for custody. Current boundary: published_dataset_path is absent. select_knowledge_dataset accepts only converted memory roots and selects their derived index. published_intent_block still resolves the converted tree, seeds the requested paths and calls the retained bounded read_published_intent route; it is not attached to the registered `read_ar_files` response. Historical account: **The new module's public surface: resolve the repository's publication, seed it with the requested paths, and read one bounded page per path.** [239]



- Historical canonical-publication authority/absence account; references and targets retained for custody. Current boundary: published_intent_block still resolves converted-memory tree/index selection and returns named unavailable states. The old _absence_state and _authority_mismatch helpers are absent; an unconverted root is refused as legacy-format rather than selecting a canonical publication database. Historical account: **The named states the route answers with, and the guard that makes "never silently select another repository" a verified fact.** [431]


- **The shipped read the new route delegates to, reused unchanged by this leaf.** [241]




- The `read_ar_files` application entry point can name cards and overviews and add rule text in a fuller reply. A compact reply can keep only the bounded row fields and brief pointer. The response model has no `published_intent` field. [242]


- A memory tree other than converted names no governing card. [243]

- **The route's new owner of the source half: the inventory's own statement of why it is measured from the pair, why the Git interface is delimiter-safe, and why a failed measurement is a state rather than an empty list.** [244]
- **The inventory value and the two honesty rules: the count is the list's own length, and a name that is not valid text is carried by its byte form in a measured, partial inventory.** [246]
- **The source pane: the inventory first and unconditionally, then the comparison's own attribution facts carried verbatim or stated as not measured.** [247]
- **The task-context entry: no comparison faked, the inventory rendered in all three states, the candidate re-checked before publication, and the reason it states — including an absent dataset half.** [249]
- Current boundary: compose_review still measures the bound source pair and inventory before selector or knowledge-availability branching, independently of record selection. The old _review_matrix acquisition step alone is retired; no records page is composed from it. References and targets retained for custody. Historical account: **The composition that measures first and branches second, so no knowledge availability can remove a source change from the list.** [250]
- Direct policy discovery is separated from independent family composition. [254]
- Both family sides use the existing family/head/roster owners. [255]
- Ambiguity remains explicit rather than selecting a membership-bearing head. [256]
- The shared preflight in its fixed order. [258]



- The default bundle binds the knowledge validator. [434]





- The default bundle binds the knowledge validator. [260]



- The converted-tree selection for the ordinary read, tried first. [262]

- The one dataset resolution every knowledge read applies. [263]

- A page from a partial index is never presented as complete. [264]
- Route rules are reports inside the writer only. [266]
- Another owner's origin is kept exactly; its evidence is queued for this owner's history row. [267]
- Every row of the owner's history file is checked against the candidate. [268]
- The format switch in the read tool. [269]

- Citation checks report converted references. Citation fixes update converted references and can select a leaf card or card list. Both refuse unconverted memory. [270]



- The composition binds the base converter and the crossing. [435]



- The composition binds the base converter and the crossing. [272]


- The two readings of proofs. [273]


- The evidence parser's two forms (`TestReference` and `TestFileMention`) and `tests_named_in` live in `handoff_test_names.py` and are re-exported/called by `handoff.py`. [274]


- A bare test module without a proof written in that file is reported unresolvable. [275]

- The package map. [277]

- The writer's carry. [279]

- The package map. [281]
- The check order and the cache contract. [282]


- The retained internal published-intent tree/block construction; it is not a published_intent field on the current registered read_ar_files naming response. [285]



- The sides, refusing mixed formats. [287]

- The cache path shared by the worklist and the gate. [290]
- The paging package map and the seam for MIK-R01 and MIK-R05. [291]
- The one declared threshold. [292]
- A cut of whole rows: blocked versus oversized. [293]
- Retained internal whole-block published-intent computation and per-seed tail. [294]

- The converted-tree branch of `knowledge_read`. [295]

- The whole verified selection a page is cut from. [296]
- The kind, registered on import. [298]
- The reconciliation and its matching. [299]


- The kind, registered on import. [303]
- The stored predicate for the gate. [304]
- Reached families on all four conditions, others only on a killed route. [305]
- Step 6 of the run. [306]

- The cover path, checked at parse time. [307]

- The inherited row owner preserves entry identity while relocating its source path. [308]
- The leaf package statement. [309]
- The selection and its declared order, which since MIK-R05 ends with the route-chain rows. [310]

- One prepared leaf for both surfaces, with the literal reference row and, since MIK-R05, a path page's `routeChain`. [311]

- A path seed of the block is read as a leaf. [312]
- The block's policy follows the seeds asked. [313]
- Each kind's tail, or the named queue refusal. [314]

- The leaf response of the mounted read (since MIK-R05 of a path or a family seed), and refusals that name the tree. [315]

- Each requirement link target of the run's records, with the owner's resolution. [317]
- The writer's coordination root and the report's endpoints. [318]
- One endpoint outcome; unresolved is reported on the value, while a changed unresolved link refuses at the writer when a coordination root is held. [319]
- The archive hook, confined to the task. [324]
- The two kinds, registered on import. [326]
- Coverage by a realization entry in K_B or a migrated route. [327]
- The answering set from covered items only. [328]


- The chain module statement. [333]
- The chain lookup and its order. [334]
- The chain rows last in the declared order. [335]
- The family seed's selection. [336]
- The family seed on the mounted read, and one rule for a named revision. [337]




- The mounted read_ar_files route can return governing locations, states and rule text when space permits. Compact rows can retain paths, status and brief pointers with freshness. Source, card and overview bodies stay in their files. [338]


- A proof entry links its path in a tree index. [343]
- The entry point, its views and the envelope. [345]
- The three tree spellings and the code tree each measures at. [346]
- The bounded path view and the paged subtree at the walk's tree. [347]
- A decision in full; the three-source timeline. [348]
- The registrant's docstring: what is read, the triggers and the items. [349]
- Step 8 in the run, with the run's own classifier. [350]
- The link states a fired link is judged by. [351]
- The inherited row owner refreshes entries and raises reconsideration through existing ports. [352]

- The question through `task_doc` (`TaskDocOpenQuestions`, including locked ownership tracking and `revert_owned` CAS compensation). [353]

- The questions reach the task document before any file. [354]
- The carry's mapping, reused by the refresh. [355]
- The one classification: where it differs from the gate, stated once. [356]

- The exact-blob rule and the hunk classes. [357]

- The gate's non-text linkage, unknown over a side not read whole (F3). [358]







- The gate over a leaf's exact candidate: probe, tip, memo, recorded evaluation. [363]



- Rule 2's invariant and family rows. [365]



- The gate memo’s key binds the recorded memory base and the judged memory commit or observed leaf HEAD. Reuse rechecks the reads consumed by the verdict. [366]





- The facts computed once per read over the lane; a dataset review unchanged. [370]

- Implementation (a) with only the carry exempt, and (b) through the lane's links. [371]
- The one carry rule, shared with the worklist. [372]

- The writer's bases: HEAD, or its conversion, and during a merge MERGE_HEAD beside it. [374]

- The census's comparison base on a converting leaf. [375]
- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: Current knowledge_write_admission declares repository-bootstrap provenance only; the frozen database writer guard is retired. Historical account: The database writer's front door refuses a frozen or locked database. [376]
- A seed the tree does not hold is refused. [377]
- The history file an owner writes, with a reopened leaf's attempt. [378]


- The gate reads the leaf's memory HEAD and keys its memo on it. [380]



- An invariant the leaf changed is answered only by its changed row. [381]

- The inherited row owner fills item IDs from the worklist. [382]
- The inherited row owner updates an entry rationale from its authored cover. [383]
- A replacement preserves the previous receipt under its own attempt number; an unchanged recorded repeat with no scheduled deletion writes none. [385]
- Current imported source owns this scoped route boundary. [386] [387] [388] [415]
- Current imported source owns this scoped route boundary. [389]

- Joining a computation in flight; the bound applies only to a new one. [390]
- Joining a computation in flight; the bound applies only to a new one. [437]

- The child's handlers, alarm, parent-death signal and parent check. [391]

- The memo's key of exact identities. [392]

- Which inputs moved: a read task document that differs or is unnamed, and every recorded row that changed. [394]
- Recorded rows are rechecked with path selections first. [395]

- Identical requests share one child and others wait for one of two slots. [402]
- Identical requests share one child and others wait for one of two slots. [441]

- The waiting bound counts computations, not the requests sharing them. [403]
- The waiting bound counts computations, not the requests sharing them. [442]

- A killed dashboard takes the child and its Git process with it. Anchor: `test_a_killed_dashboard_takes_the_child_blocked_in_git_and_its_git_process_with_it` [404]
- A killed dashboard takes the child and its Git process with it. Anchor: `test_a_killed_dashboard_takes_the_child_blocked_in_git_and_its_git_process_with_it` [443]

- The parent side: one request to the process owner, the reply's rows replayed, an error raised. [411]

- The limits: two children, eight computations, sixty seconds, and the child's own deadline. [413]


- This source owns the route’s Investigator selection or execution boundary. [414]


- Investigator refuses a leaf and validates the canonical hierarchy. [456]


- The route association, with the existence question asked before the route question. [416]
- Historical account — the Eve carrier this line described was removed before this leaf's base; the current application tree holds no Eve owner, and native role launch composes generic capsules. [429]
- **The comparison's expansion seam is a delegation, so this route has one implementation of "what did these two trees change".** [433]
- The task reopening tool beside the task_doc entry point. [445]

- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: Current models/read_files uses NamedFile and named/refused response state, not the retired file-read status vocabulary. Historical account: The file-read status vocabulary. [446]

- The naming route checks source existence and names readable converted cards, including a JSON-only card. [447]

- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: Current models/read_files has no FileReadStatus literal. Historical account: The file-read status literal and its value set. [448]

- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: Current _name_one checks source existence and names readable converted cards; _resolve_onboarding/file-read status delivery is retired. Historical account: The onboarding resolver deciding the file-read status. [449]

- Both-side supersession suppresses base items and reports the successor IDs. Anchor: `_Evaluation.run` [452]
- Skipped links carry successors with a null trigger. [453]
- The port it satisfies. [261]



- Exclusion records do not establish bridge-host suppression. [457]

- Write admission records repository-bootstrap only. [458]
- Projection scope includes explicit role and launcher rows. [461]


- Each gate kind has its own predicate and changed records require governing rows. [463]

- Subject revision comparison (`review_revision_comparison.py`) selects at most one recorded revision per tree (`compared`, `added`, `removed`, or `unresolved`) and sorts supplied revisions in `revision_heads` without multi-head lineage selection; ambiguous multi-head family populations are handled separately in `review_family_context.py`. [464]
- Claim-only page revisions participate in exact roster membership projection. [466]
- Family sources carry resolver ranges and refuse missing stored rationale/role. [467]
- Relationship pairing stays within recorded relationships without successor traversal. [468]
- Unchanged context requires a measured inventory and comparison-bound realization/proof linkage. [469]
- Current receipt publication binds delivered code and memory trees; no memory tree writes no receipt. [470]
- Receipt selection uses retained tree records and explicitly labels historical-only limits. [471]
- Code release records first, but snapshot discard removes before its deletion record. [472]


- Default worktree services bind validator, crossing, worklist, gate and cleanup. [474]


- Child computation limits are two active, eight outstanding, 60-second request and 65-second child. [476]
- Knowledge threshold remains 8,000 tokens; count belongs to the log under MIK-R108. [477]

- Complete response validation and logging remain separate from caller-sized status projection. [478]






- Native sibling preparation, held delivery and scope-based retirement stay distinct from task acceptance. Anchor: `_launch_prepared_role_session`, `dispatch_leaf_set` [480]

- The reviewer projection reads the reviewed owner’s history from the resolved after index, ordered by attempt-file numbers, and supplies identical record-specific labels to outline and subject responses. [454]
- The onboarding kind's five facts including sourceBlobs. [286]
- Current typed onboarding and distinct membership/record predicates. [482]

- Sorted planning-marked membership and record items. [483]

- Membership view and history provenance. [484]

- Foreign-owner evidence preservation. [486]
- The current review namespace comes only from the derived knowledge index, with the requested repository as fallback. Receipt and baseline-generation precedence are retired historical mechanisms. [14]
- The historical ICR-L34 receipt/generation namespace account is superseded. Current review_namespace reads the derived KnowledgeIndex repository identity or keeps the requested repository; it does not consult receipt or baseline-generation files. Pair preflight remains its separate shared owner. [237]

- Current boundary: `published_intent_block` resolves converted-memory tree/index selection and returns named unavailable states; `_absence_state` and `_authority_mismatch` are absent, and an unconverted root is refused as `legacy-format` rather than selecting a canonical publication database. [240]


- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: Current mounted read_ar_files reports memoryState=unconverted and card=None; the legacy block belongs to the retired body-serving route. Historical account: Legacy onboarding returns a named legacy knowledge block; converted references use sidecars. [459]

- Explicit recovery and exact-call approval stops remain ahead of derived contract guidance. [489]

- Intent-summary composition reports the resolved comparison before counting, enabling consumed-input observation outside the request-local memo. [491]
- Retained chain shortening uses only a supplied predicate and changes rendering, not selection or session authority. [492]
- The response requires judgment and retains knowledge/source identity without the removed supporting-record fields. [493]
- Selected-subject history and membership rows are rendered in attempt order, with proof entries supplied separately and explicit none/unavailable states. [494]
- The regression asserts required judgment and absence of removed wire channels; this is source/assertion evidence, not a fresh test run. [495]
- A numbered review read reopens the exact recorded comparison, with current resolution used only when no number is supplied. [499]
- Catalogue enumeration and outline publish the number of their resolved tree comparison. [500]
- Summary composition uses its supplied resolver and carries the resolved comparison number. [501]
- Selected revision writers come from each side history at the exact recorded revision or its first origin. [502]
- Selected display versions are copied from each actual selected side. [503]

- The shared open-weakness counter accepts the already-open index. [505]

- Entry side symbol names come only from symbol locators. [506]
- Focused card responses carry entries and their memory-state answer without changing lane or leaf-wide values. [507]
- Task-context availability explanations direct complete source inspection to the linked All changes page. [508]
- The delivered resolver establishes the four sides a leaf delivered from its enclosure's delivery records and refuses any side it cannot establish. [512]
- A closed leaf's default read asks the delivered pair first, while the recorded read addresses the published comparison. [510]
- The comparison owner publishes a record through a create-only link, so a lost race answers the winner or refuses. [511]
- The caller-harness answer the launch binds a free-agent choice to. [513]

- The one role-harness write, made only when the destination is absent. [514]

- Existing trace authority precedes uncovered grouped source selection; the collector supplies member paths. [515]

- The initializer reports knowledge state and the two admitted response branches name state-first Architect/regular-task/Curator continuation; partial-index, legacy-format and context-admission actions remain distinct. [516]


- The current module constructs only the review read’s refusal and read-only submission states. `refused(repository_id, refusal_value)` returns a refused result carrying the supplied named refusal and no supplied payload. `submission(stale)` uses the caller’s boolean: `disabled_stale` asks for a new comparison; otherwise `unavailable` says the review is read-only and directs authoring through the existing writer with author/task/authority provenance. Both branches carry the existing proposed-disposition vocabulary. No record collections are composed here. Historical predecessor claim (superseded): **The record renderer, and the one reason it is a module: two compositions render the same records, so one copy is what keeps an unassessed collection reading identically in both.** [517]
- A delete-only hunk is linked only by a K_B range (and, since MIK-R09, an insertion-only hunk only by a K_C range). Anchor: "def _linked("; "hunk.new_count > 0 and any(hits_new(hunk, span) for span in candidate_spans)" The Anchor caption above records the historical `_linked`/`candidate_spans` spelling. Current enforcement is `linkage._classify_hunk`: the before and after comprehensions require changed lines on their own side (`old_count > 0` with `hits_old`, and `new_count > 0` with `hits_new`). [518]





- The controller's recompute. [280]

- The curator run's converted history-file trace gate (`onboarding_trace_gate_for_context` at `controller.py:961-972`), returning an `INCOMPLETE_CODE` repair finding (`:973-980`) when converted memory sides are absent. [288]

- The checklist keeps needed onboarding rows out of the unnecessary report. [331]


- The curator publication counts each gate finding once. [367]


- The memory-quality run refuses unconverted memory at both scopes. [379]
- Canonical task/contract admission derives scoped reader roots; the admitted leaf base is resolved independently for landing observations and is passed by controller and drift adapter; the answer projection carries bounded cut/add rows without changing validator classification. [455]

- Quality owns a bounded status projection beside its full checklist and readiness controller. [479]

- Candidate blob capture with named failure. [485]
- Report placement resolves the bound canonical task only when it has exactly one matching leaf enclosure. [490]
- The quality controller and worktree adapter bind an independent admitted landing base with bounded landing observations; scoped-reader roots separately derive from canonical leaf/enclosure admission. [498]
- **Historical source-bound reference account, not an operative override:** **The pre-publication recheck (for a tree comparison, the memory candidate is recaptured first, MIK-R25) and the refusal that carries both identities, with the one recapture action.** [234]


- **Historical source-bound reference account, not an operative override:** Capture, pin and record a live leaf's four trees; none for an unconverted leaf. [320]



- Where an entry lands, and its bounded excerpt. [340]
- File-targeted review tree reads dispatch to `_file_view` (`review_tree_knowledge.py:232-233`). [341]
- The three reads. [359]
- **The owners this module calls instead of re-implementing: the inventory measurement and its side value, the resolution, and the shipped recheck.** [44]
- Card measurements use the already-open after-side index and preserve named unavailable state. [504]

- evaluate_answer computes the named records' currentness and may raise CURRENTNESS_FAILURES; failure_document separately constructs the failure block with unverifiableReason. [284]



- For a complete paired leaf worklist, the closeout gate checks changed paths with the master landing entry-currentness predicate. It compares the recorded code base directly with the candidate tree. [523]



- The answer carries record standing independently of code currentness. [540]
- The bounded writers view retains the report path and selection's counts. [541]



- The writer validates before finishing and appends raised questions before it writes the knowledge files. [462]



- Retained historical reference account — the mechanism described below is retired/superseded; references and targets are preserved for custody. Current boundary: Current knowledge store retains reads/index operations; canonical create_revision is retired. Historical account: The storage operation this seam delegates to. [133]
- **Historical source-bound reference account, not an operative override:** The summary: preflight, both sides read, classification. [257]
- Index-only outline enumeration and leaf worklist/currentness drive review composition. [481]

- The statement-side projection's whole surface: the three-outcome side contract, the conditions reader, the comparison's own field roster, and the value reader that reserves `None` for absence. [69]
- Crossing confirmation identifies the resolved commit that supplied the code tree. [527]


- The reply fits bounded rule rows against final delivery metadata and can refit after a late log error. [542]



- The writer reads and authors the handoff, checks history, renders changes, and validates the resulting candidate before it writes or refuses. [265]






- Planned history rows and their reference resolution moved to the inherited history-row owner. [302]
- The inherited row owner authors explicit no-invariant dispositions. [332]


- The findings over one recomputed worklist. [364]



- Complete whole-file dependent version tokens are compared using exact confirmation and selected-tree project versions; unchanged other bytes and prefix identity are preserved, without claiming semantic package ownership for identical dependency tokens. [522]


- The write route resolves the caller outside the handoff and supplies the owner-specific stamp. [539]



- `knowledge_gate/document_staleness.py` classifies incremental and master-end dependent-document staleness, attributing own-leaf debt, checking post-landing parent repairs, filtering tip-only unverifiable links, and rendering per-kind answers and refusal messages. [543]


- `KnowledgeSide.record_file_changed` and the three worklist comparison sites (`knowledge_changes`, `_Evaluation._record_file_trigger`, `touched_record_items`) treat canonical state-conversion-only record JSON diffs as untouched while preserving move, sidecar, non-legacy status, writer, and formatting detection. [544]


- Task application authoring is distinct from observation: removed get/read_steps return operation-removed and canonical-file guidance, while surviving linkage_report writes its facts report and delivers counts/location. Ordinary writes and review mutations have phrase/reviewState delivery separate from their whole identity, preview and synchronization records. The by-file input branch reads one absolute regular UTF-8 input once before checking its measured byte budget. Role launch preparation supplies the own leaf and declared requirements with explicit missingCopies; later publication refreshes that set transactionally. None of these adapters moves canonical task, approval, projection, observer or coherence authority. [487]

- **The pane that reads the partition instead of recomputing it, with every count scoped or reasoned.** [57]
- **Historical source-bound reference account, not an operative override:** The one observation both the review's inventory and the comparison's expansion read, with the two Git questions it asks. [245]
- **The comparison's expansion seam is now a delegation, so this route has one implementation of "what did these two trees change".** [252]
- Step 5 of the run. [300]
- **Historical source-bound reference account, not an operative override:** The leaf route settles uncovered items and keeps needed rows. [330]

- The worklist and reviewer share `change_hunks` for text hunks and file-level changes. The worklist uses `non_text_linked` for file-level linkage. [360]


- The leaf worklist accepts exact candidate trees. Direct landing supplies its own explicit sides to the same worklist composition. [368]


- The symmetric linkage. [369]

- **The pane that reads the partition instead of recomputing it, with every count scoped or reasoned.** [420]
- **Historical source-bound reference account, not an operative override:** The one observation both the review's inventory and the comparison's expansion read, with the two Git questions it asks. [432]












- Quality (`attach_quality_contracts`) and write entry points attach uniform `WriteManifest` and `ValidationProblem` contracts; `citation_fix_tool` and `leaf_write_report` (not quality checks) expose `refresh_briefs: bool = True`. [554]


- The typed quality controller owns sync/start/poll execution and checklist publication without changing verification metadata. [116]
- The rule 9 refusal in the quality controller. [271]
- The controller's informational input to the checklist. [276]


- `token_gate.py` keeps the vendored `o200k_base` counting, the deterministic 4-char/token fallback and `profile_fingerprint_with_digest`, while `compute_prompt_budget` delegates its fail-closed budget arithmetic to `kernel/settings/prompt_budget.py::compute_curator_prompt_budget` and re-exports `MIN_PROMPT_BUDGET_TOKENS` and `PROTOCOL_AND_TOKENIZER_MARGIN_TOKENS` from that owner, so the 4,096-token protocol margin and the 8,192-token floor are declared once; `OpenAICompatBackend`, `extract_json` and `build_backend` remain the local-AI structured-I/O HTTP plugin, zero-regex strict/single-fence JSON extraction and profile-to-backend factory. [550]




- `InProcessARBridge` and `run_curation_pipeline` execute Stages 0–3 in-process over canonical AR routes with fail-closed bundle completeness gating (`require_complete_bundle`), isolated transactions, pre-exit Round-1 checkpoint persistence under nested SIGTERM deferral, semantic coherence prepare verification, and `_finalize_run` preserving publication, checkpoint, and completed dimensions across errors and late SIGTERM. [551]


- `stage1/renderer.py`, `apply.py`, `draft.py`, `stage2/{dtos,closure}.py`, `repair/scoped_repair.py`, `batching.py`, and `stage3/mqc.py` delegate parsing/validation to AR's canonical rules and enforce typed `CardDecision` rendering, atomic `delete_card_pair` rollback, nested `onboarding/` keying, unconditional zero-call provenance coverage, opaque handle allocation, dual-bound coarse batching with shared recursive halving, quote grounding, canonical `stands_on_patch`, deferral-only hygiene, and dependent-removal sanitization, last-write-wins dependent bounds, isolated-transaction MQC repair, and single-read SHA-verified `RepairDirective` scoped repair. [552]





- `HostSeatBackend` enforces `HostPort`-only access, verified `serverExclusion`, idle `prompt=None` launch in one fixed owner-checked `0o700` reusable folder (`ensure_scratch_root`), bounded `read_turn` slices via `await_turn` (`later_turn` classification), `reuse_session=True` prefix dedup and proactive pre-turn rotation, exclusive `0o600` per-seat prompt files with `>24h` stale sweep (leaving recent orphans), and best-effort per-seat prompt unlink (warning on `OSError`) plus seat archival (recording owed debt on failure) on exit. [553]

- `application/verification.py` exposes rank-21 typed manifest, readiness, bootstrap, and check entry points delegating to `memory_quality/verification/`. [555]

- `application/verification_impact/` and `application/knowledge_gate/{formal,formal_policy}.py` implement dual Tree/SQLite formal dependency impact across 6 triggers and gate-only phase-aware formal enforcement outside `POST_LANDING_DEBT_CODES`. [556]
