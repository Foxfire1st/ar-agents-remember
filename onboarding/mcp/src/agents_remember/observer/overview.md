# Observer — Native Task Facts, Host Activity And Workspace Evidence

## Governing Overview

[mcp overview](../../../overview.md)

## Purpose

`observer/` joins authored task facts, exact worktree identity and the host publication into one native task model, and interprets supplied structural/analytical evidence for the dashboard. It owns native TaskState/TaskEntry schemas and their producer, the host publication model, workspace Event River envelope/storage/retention, content-free completed-call events, process/attention/graph builders and supporting DTOs. It does not restore an ambient agent lifecycle, a session State/Phase model, served-onboarding deduplication, lifecycle heartbeat/TTL inference or per-lifecycle log reduction.

File-surface acquisition, shared task/contract inputs, host-to-task binding, landing observation, drift pruning and atomic projection publication remain serving responsibilities. Contract/task writers own canonical task stages; the host owns observed agent activity. Read/projection code neither writes task stages nor manufactures a second browser/session state authority.

## Hot Path Summary

The route also holds `acp_providers.py`, which decides whether a seat's provider is on ACP: it reads the host's `acp-providers.json` at the installation the plugin runs against and answers for one provider id — the answer a launch uses to append the wait sentence.

1. task_entries.py is the one task/state/membership join; projection.py owns native TaskState, TaskEntry, optional structured list disagreements and workspace counts. Documented-subTask master precedence and genuinely absent-master list fallback are resolved here, not in the browser. Their present contrary/unresolvable masters stay explicit and unbound, and each distinct disagreement is reported once per declaring master. Other listed kinds use list placement under identity/cycle guards; this path does not reject their kind or validate their own master.
2. host_activity.py validates published host states, event timestamps and each seat's optional declared wait; serving/projections/host_activity.py owns publication acquisition and caller/parent task binding.
3. reducer.project_workspace composes supplied facts, passes native tasks/counts through and returns only unbound worktrees in the separate enclosure collection.
4. tool_events.py writes selected finalized-call facts to the bounded workspace river; store.py and event_retention.py own its lock, byte admission and cursor-safe retained tail.
5. reducer_impl builds drift, start and five-kind native attention plus engine/process evidence. projection_graph.py retains supplied graph display semantics, not execution admission.
6. Reader summaries and selected full bodies remain separate; task stage/activity and actual eventAt are not recomputed from browser time or old lifecycle logs.

<details>
<summary>Local pre-native hot-path account; superseded owners are historical</summary>

Task-document DTOs are owned in projection_task_documents and re-exported by projection.py. Optional structured prose, completion time, declared waitsFor and both derived dependency directions accompany major-only progress. projection_graph carries optional cycle markers and reused sprint/master graph shapes. Strict shape declarations do not themselves validate same-master membership, compute waves, establish schema-admission parity or prove an execution.

Ambient signals serialize their state changes under a process-local lock and write lifecycle events through `EventStore`. Ordinary lifecycle events append to `lifecycles/<id>/events.jsonl`; lifecycle heartbeats atomically replace one `heartbeat.json` sidecar. Lifecycle-less events use the shared workspace river. Workspace append admission and physical compaction share a cross-process exclusive lock and virtual byte-offset base. Admission enforces a 16 MiB ceiling, cuts oldest rows toward 8 MiB when necessary, and refuses a row that still cannot fit. The facts-only tool-event writer bounds lock waiting to two seconds, contains failures, and reports accumulated dropped events on its next successful write.

Serving retains parsed lifecycle logs by file stat identity and merges the latest heartbeat without reparsing unchanged JSONL. Its projection input state has fixed domain slots and explicit full/change/heartbeat refresh semantics. A task refresh builds one shared contract snapshot for enclosure reads and dependent engine/drift work; retained input state can reuse that snapshot on other refreshes. Thus the enduring property is a shared contract pass when contracts refresh, not an unconditional enumeration on every heartbeat. Contract parses use `(mtime_ns, size, ctime_ns)` identity, failed or foreign contracts are skipped and not retained as successful cache entries, and entries disappear with the live enumeration. Shared cached contract objects must not be mutated by consumers.

Provider refresh has a ten-second default TTL; repository route-coverage/ledger surfaces use a 120-second TTL. Local engine status is cached separately. Remote landing observations arrive through serving's background refresher rather than remote probes in the projection fold. Lifecycle, provider, engine, workspace, drift, progress, and task domains refresh according to their declared inputs and admission changes; unrelated surfaces need not be reread for every lifecycle event.

Always-on task and series nodes omit the full reader body, not every body-derived field. Task summaries retain current identity, progress, steps, navigation, graph, seats and `bodyRevision`. L127 adds model-derived form, display type/branch/status note, whole header-note and review-finding counts, bounded head/text previews and truncation flags; whole counts precede their preview windows. Step/sub-step note and outcome previews are projected without making every projected field a drawn page block. Selected full bodies remain on demand, and summary identity/progress/step/review facts remain authoritative. The old 250-document cap was removed: all canonical task documents are eligible, so this is no document-count or universal payload ceiling. The payload budget remains diagnostic. Historical N4 summary/step bounds, N6 raw timestamp comparison and N2 crash-window ordering stay named limits, not fresh conclusions.

</details>

## Construction And Ownership

### L184 — the limit read and the running-subagent fields

A new read-side module, `observer/provider_limits.py`, reads the product's one limit file at observer, so the status function needs no upward import to learn a seat's limit. The host-activity model in this route also admits the running-subagent fields: a supplied subagent count and its since-time travel with the agent facts, which is what lets a seat whose only work is a running subagent read as working rather than idle. The limit record also carries each report's last claimed recheck time and each seat's early-clear marker.

### One native task model

TaskState separates planned/started/aborted/completed stage from optional works/waiting/paused/unknown activity and eventAt. A non-started canonical stage wins over host activity. An unavailable/incomplete host observation cannot prove paused; a complete known host may establish works from in-turn/permission agents, and also from an agent with an open session and a running subagent, whose contributing time is that subagent activity's; otherwise waiting while a bound open seat has a declared wait with an armed check within its grace period or waits on another agent, and paused when none does. A waiting task serves `waitingSeats`, one entry per waiting seat naming the agent, its role, what it waits for, since when, the check due while one is pending, the seat's own words and, for a wait on other agents, each awaited agent with its words. A started task with none of its agents working or waiting and at least one of them limited carries the served limited word while every count and the grouping keep saying paused. The timestamp comes from working contributors when present, otherwise from the earliest waiting seat's start for a waiting task, otherwise from the observed agents, not a generated heartbeat or elapsed-age counter.

The task-entry producer keeps repository-qualified document identity, optional document references, ordered parent/children links, authoritative step counts, summaries and exact contract bindings together. A declared file-less child can be a native entry without a document reference; consumers must not invent a document jump. Declared-parent checks and the single-parent acyclic membership guard prevent another client-side series/lifecycle hierarchy. The retained explicit orchestrates relation resolves only a unique same-repository commanded master; this is a named task-domain compatibility relation, not a broad title/filename guess.

HostActivityPublication carries bootId, complete, the agent map and ignoredEvents. PublishedAgentActivity admits in-turn, permission, idle, closed and ended. Supplied eventAt and archivedAt carry timezones. A seat's optional `declaredWait` — what it waits for (subagent, background and/or another agent), since when, the awaited agents while one is named, the plugin's next check while one is armed and the background declaration's own words — is admitted with timezone-aware times and every other key refused, and it never moves the host's state or eventAt. The pure projection receives a HostActivitySnapshot with known, agents, ignored_agents, the one `limits` file and the native `boot_id`. Publication completeness, caller/task binding and ignored-agent accounting are distinct facts; the ignoredEvents and ignored_agents cells are not interchangeable counters.

### Workspace Event River

The event envelope remains ar-observer-event/v1 with explicit trust and actor provenance. It is persisted event data, not an MCP response or task-state authority. EventStore now writes workspace/events.jsonl only. There is no per-lifecycle append path, current ambient owner, heartbeat.json update, lifecycle replay state machine or served-file ledger in this account.

Workspace append and compaction share the cross-process exclusive events.lock. The declared default ceiling is 16 MiB with an 8 MiB trim target; a row that still cannot fit is refused. Age compaction and the one-hour fresh-connect retained window are separate from the append-size check. Physical compaction increments the virtual base offset; river replacement and cursor-sidecar publication remain separate writes, preserving the historical N2 crash-window limit rather than asserting a transaction that does not exist.

The noncreating workspace_river_read opens an existing lock read-only and reports whether a shared lock was obtained. A failed/missing lock is not evidence of a coherent river/cursor pair. EventStore.read tolerates malformed event rows; that local read behavior is not a blanket promise that every reader contains every I/O failure.

The current ToolEventWriter retains its caller snapshot, lock and process-local dropped-event count. Its selected facts exclude argument/answer/message bodies and caller-supplied paths; overlong strings are omitted. Publication failure or an unadmitted row increments dropped; success resets it, and a restart can lose the count. Its bounded lock wait/containment belongs to this writer, not to every EventStore caller. Compatibility rendering or synthetic fixtures for read.packet do not establish a current emitter or restore ambient tool attribution.

### Retained provider, process, graph and serving boundaries

Engine nodes join enclosure facts and status/guidance with the worktree's own code and memory lanes, by worktree-group basename; provider and setup-progress inputs no longer feed them. Disposed completed/abandoned cleanup facts are filtered; cleanup-pending remains visible. Pre-contract starts receive synthetic nodes unless a contract for that group already anchors them; stale-base and source-lineage blocks map to preflight. Code/memory references, edges, missing facts, and observed/derived/planned/missing distinctions preserve evidence honesty; there is no boot-role fact in the current fold, so none is presented as preserved evidence. External-memory lanes exist only for external-memory contracts. Landing refs, integration strategy, PR milestone time, carryover completion time, source lineage, and next-action guidance are display evidence supplied by their owners.

No provider-node builder remains in this package: an explicit CGC-watcher or target-repository observation no longer expands into repository-scoped nodes, and there is no aggregate-versus-configured-only distinction, runtime-to-memory-target coverage or expected-boot-role comparison to read. Provider state is not part of the fold's output, so a reader must not expect provider or setup nodes from it.

The graph builder accepts protocols/plain facts without importing the tasks package. Leaf title lookup uses `(owning TaskDocumentRef, leaf id)`, so equal local ids under different masters remain distinct. Serving supplies walked edges and waves; observer orders views by supplied waves and declaration order and preserves predecessor reasons/judgment ids. Landed requires completed work; resolved also permits abandonment. Frontier selection checks landed, then abandonment, then unresolved predecessors, then in-flight, then ready. A segment can display abandonment if any named leaf is abandoned while remaining unresolved until all named leaf statuses are resolved. Missing master facts never establish landed or in-flight, although a node with no unresolved predecessor can display ready. These are display predicates, not execution admission.

Drift is read from persisted snapshots, not reclassified by the fold. Valid snapshots remain for configured repository names or contract-backed existing code worktrees; valid orphans are physically removed and malformed snapshots are skipped. Verification-age sidecar inventories, histogram and stalest leaderboard are retired. Persisted converted drift snapshots and explicit code-anchor currentness are distinct retained observations.

<details>
<summary>Local pre-native retention and inference account; not current session capabilities</summary>

## Invariants And Boundaries

The fold consumes already-read inputs and performs no filesystem or Git work. File acquisition and publication belong to serving. Persisted event provenance must not turn declared claims into observations; inference is marked, while contract-derived abandonment is structural evidence rather than a foreign event. Terminal vocabulary identifies end outcomes, but projected terminality also arises through valid corrections, dormant-fleeting inference, and abandoned anchors. It is therefore too strong to say every projected terminal state is reachable only through `lifecycle.ended`.

Raw retention distinguishes activity from liveness. Unprotected lifecycle logs become dormant after more than one hour without real non-heartbeat activity, and pruning removes the entire directory, including heartbeat and served-record sidecars. The pruning function considers directories with an event file; this proposal makes no claim of universal orphan-directory reclamation. Fresh connects replay a recent one-hour window and start dormant lifecycle logs at EOF. Workspace age retention and byte admission are separate boundaries; virtual offsets carry reclaimed byte counts. Compaction writes the event file and cursor sidecar separately, so the inherited crash-ordering limit remains material.

Durable series protection supersedes inactivity pruning for enclosure ids grouped by repository and task name. Every represented leaf of a nonretired group is protected. Retirement requires all represented leaves to have completed/abandoned cleanup and more than one week since the latest readable contract mtime; if no finalized timestamp can be read, an all-archived group retires without an extended grace. Enclosures without task names and standalone/fleeting logs are outside this protection. Retention protection does not mean full history is replayed on a fresh event connection.

Durable enclosure state also supplies runtime admission when a lifecycle log is missing. A present terminal log demotes both admission sets. Provider admission additionally requires a provider-relevant phase, nonarchived cleanup, and incomplete closeout/integration; engine admission is broader and retains nonterminal close/integration work. This keeps missing prunable evidence from automatically removing a live durable enclosure. Topology receives the same sorted engine admission set. Historical enclosure collections and current lifecycle reconciliation should not be conflated into a promise that every historical lifecycle is always served.

Attention is derived, ranked by severity then descending wait then stable id. It includes open gates, bare blocks, provider failures, actionable drift, failed/stale setup, blocked starts, quiet sessions, dormant fleeting sessions, and a single informational awaiting-developer item. A blocked lifecycle with an attached open gate does not also produce the bare-block item. Synthesized paused persistent rows with no event timestamp do not raise a quiet-session alarm. Dismissal matches lifecycle and optional kind, and holds until a newer triggering signal; a missing signal remains suppressed under that predicate. Only actionable drift is targetless dismissible attention. Serving prunes acknowledgements against projected nonterminal lifecycle ids. Gate-source cancellation/deletion, rather than generic acknowledgement history, governs gate-open attention.

Rendering tolerates evidence failures only at named boundaries. Gate reading uses `projected_current` and expectation reading uses `pending_for_projection`, avoiding whole-file silence from catching a strict parse failure as `ValueError`. Gate retention is applied in memory and no gate compaction is performed by that reader; with no supplied time, that retention filter is not requested. The inherited authority policy requires strict reads for authority-bearing rewrites and keeps rendering tolerance separate. This does not establish that every projection reader is nonmutating: present serving pickup reading calls inbox compaction, projection publication prunes dismissal records, lifecycle refresh prunes directories, and drift refresh removes orphan snapshots. The old blanket prohibition remains useful gate-log intent but is inaccurate as a description of all serving orchestration.

Pickup reading retains pending rows and carries routing, owner, retry/escalation, artifact, and delivery facts. Its strict inbox calls contain named I/O/validation failures at whole-call boundaries, not the per-row tolerance of gates/expectations. Durable-store errors are documented to propagate. Expectation rows are an owner-visible deadline surface, not correctness predicates driven by projected data; an invalid deadline string is displayed as not overdue by the local reader. The inherited five-minute pickup/check-chat and 24-hour interaction policy must remain distinguished from durable tasks, contracts, and ledgers, which are not interaction-retention targets.

Best-effort ledger enrichment explicitly catches both `OSError` and `subprocess.SubprocessError`, including the shared Git runner's timeout, and can retain hash-only rows. Local engine status and landing merge have their own containment. These concrete predicates support degradation claims at those boundaries, not an unqualified guarantee that every reader can never raise.

Drift is read from persisted snapshots, not reclassified by the fold. Valid snapshots remain for configured repository names or contract-backed existing code worktrees; valid orphans are physically removed and malformed snapshots are skipped. Verification-age sidecar inventories, histogram and stalest leaderboard are retired. Persisted drift snapshots and explicit code-anchor currentness remain distinct supported observations.

</details>

Landing refresh is serving-owned, bounded, exact-contract observation. Completed arcs can use a persisted final observation only while cleanup remains completed and its provenance does not predate the contract write. Freezing requires a nonempty probe whose every row is observed; frozen rows are restricted to reducer-known keys. Open/reopened arcs can return to live observation. A completed eligible successful-landing arc without a trusted final gets one finishing opportunity per exact contract key in this refresher lifetime, including at startup, with at most four completed admissions per sweep. An attempt that returns missing-fact placeholders after failure also spends that opportunity; later final-file loss alone does not rearm it. Reopen clears the key's spent marker. Untrusted finals remain explicitly missing until a permitted observation establishes valid history. An observation returning no applicable landing rows does not mark that key finished. Failed cycles are contained for the next cadence and cancellation propagates. PR milestone time and carryover completion remain display-only facts. Observation does not authorize landing.

### Task readers and attention

Always-on native entries/summaries do not carry the complete selected reader body. Current identity, stage/activity, counts, step/review facts and bodyRevision remain authoritative; on-demand bodies contribute long reader content and admitted matching-revision expansions. Canonical enumeration, graph-named masters and declared owner/child reads have their own actual scopes; this is not an unconditional promise of zero directory I/O or universal body-byte parity. Source-defined truncation and step-preview bounds do not become fresh execution or payload-budget acceptance.

Attention derives actionable drift and blocked-start items together with five native kinds — an unanswered permission prompt, a held role message, a started task idle for 900 continuous known seconds with no bound agent working or waiting on a declared wait still to be checked, and terminal landed and abandoned notices. A started task that waits only on other agents has no check to come and stalls like a paused one; its row names the awaited agents. The one queue sorts ascending by `(waitSeconds or 0.0, id)`, so younger entries and entries with no known age (treated as zero) precede older ones; severity is not a sort key. No provider-failure or failed/stale-setup builder contributes an item. A blocked-start item still comes from an actual blocked start-progress reason; happy-path progress or retry alone is not an alarm. The served projection carries neither a `providers` key nor setup or start-progress analytics. Every published kind is acknowledged once per occurrence — the two terminal notices and the five live and operational kinds — and a dismissal hides one occurrence until that occurrence ends (native cause ended, complete observation proved removal/recovery, or a known fingerprint changed); the kept set is bounded to the youngest MAX_DISMISSALS = 256 rows and 64 KiB, the oldest leaving first in ascending (age, itemId) order. Acknowledging a permission wait, held message or stall leaves its native cause unchanged; that occurrence ends when its cause ends, and a terminal notice keeps its own retained occurrence identity. `native_attention.py` declares the bounded fact shapes, `reducer_impl/_attention_native.py` holds the native builders, and `serving/projections/native_attention.py` reads the product-owned inputs, retains facts on incomplete reads and breaks the observed stall interval on unknown host state, boot change, bound work, a bound seat's declared wait whose check is still to come or explicit pause in the canonical task lineage. It does not reconstruct session blocked/awaiting-developer/quiet/fleeting attention. The fold suppresses the reconciled source-owned dismissal map; drift matches complete actionable fingerprints and retains admitted first-read acknowledgements when a fingerprint is missing. Missing data or elapsed age is not invented recovery.

## Invariants And Boundaries

- The workspace fold consumes already-read facts; serving owns acquisition/publication and canonical writers own mutations.
- Task stage, host activity, actual event time and display age are separate cells. Worktree admission and host liveness do not assign task stage.
- Provenance remains declared/observed/inferred/approved; a readable model or UI row does not prove execution, approval, landing or source currentness.
- Native task eventAt is retained; no served task-state age (an activity age), old session TTL or computed lifecycle-state bucket is restored. The task document summary still carries its file's own volatile `ageSeconds`.
- Removed read.packet delivery, ambient transitions, save/discard session flows, lifecycle served-key reset and cached lifecycle-log/heartbeat merging below are history only. A retained helper/schema name elsewhere does not make that removed call path operative.
- N2 still describes separate river/cursor writes. N4 summary/body bounds remain scoped reader limits. The old N6 lifecycle-log heartbeat-string comparison is historical because that reader was removed, not a current host-activity comparison rule.

## File-Level Onboarding Map

- [task_entries.py](task_entries.py.md) — one native task/state/membership join.
- [projection.py](projection.py.md) and [projection_task_documents.py](projection_task_documents.py.md) — workspace/native entry and reader schemas.
- [host_activity.py](host_activity.py.md) — published host vocabulary and retained snapshot facts.
- [tool_events.py](tool_events.py.md) — selected completed-call workspace facts.
- [store.py](store.py.md) and [event_retention.py](event_retention.py.md) — workspace lock, admission, retained tail and virtual cursor.
- [reducer.py](reducer.py.md) and [projection_graph.py](projection_graph.py.md) — supplied-fact composition and graph display.

## Historical Source-Era Account — Not Current

The complete previous account is retained below as explicit historical provenance, and its original Markdown/sidecar bytes are retained in task custody. Its ambient lifecycle, heartbeat/TTL, served-ledger, lifecycle-log cache, duplicate series projection and old attention promises are not operative. Earlier measurements/test claims remain attributed historical assertions, not new Curator execution. Useful surviving provider/process/graph/reader boundaries are retained above; no old witness is relabelled as a successor implementation.

> # Observer — Lifecycle Evidence, Schemas, And Pure Projection
>
> ## Governing Overview
> mcp/overview.md (historical target `../../../../overview.md`)
>
> ## Purpose
>
> `observer/` records observable agent and lifecycle activity and interprets already-read evidence into client-facing state. It owns the lifecycle event envelope, event storage and retention primitives, process-scoped ambient signals, save-decision vocabulary, served-onboarding deduplication records, provider-node construction, projection schemas, and pure lifecycle/workspace/attention/process/graph builders. Its output supports dashboard rendering, replay, and other consumers without becoming authority for task occupancy, parent/child relations, Git ancestry, operation execution, or recovery selection.
>
> The present ownership boundary supersedes the earlier description of observer as owning every projection reader. File-surface readers, contract snapshots, incremental input orchestration, landing observation, drift pruning, and atomic projection publication now live in `serving/projections/`. Shared observer path conventions live in `kernel/primitives/observer_paths.py`. Observer retains interpretation of the supplied evidence; serving owns acquisition and publication. The foundational observable-lifecycle design explains the inherited intent, but subsequent retention, task-document, and ownership changes qualify its original construction.
>
> Task-document references provide durable structural identity on task-aware surfaces; runtime lifecycle and agent ids provide correlation. The observer carries seats, orchestration links, execution graph views, closeout queue data, lifecycle-operation observations, and validated source-lineage results supplied by their owning readers and models. These observations do not choose occupants, authorize relations, launch operations, or prove ancestry themselves.
>
> ## Hot Path Summary
>
> Task-document DTOs are owned in projection_task_documents and re-exported by projection.py. Optional structured prose, completion time, declared waitsFor and both derived dependency directions accompany major-only progress. projection_graph carries optional cycle markers and reused sprint/master graph shapes. Strict shape declarations do not themselves validate same-master membership, compute waves, establish schema-admission parity or prove an execution.
>
> Ambient signals serialize their state changes under a process-local lock and write lifecycle events through `EventStore`. Ordinary lifecycle events append to `lifecycles/<id>/events.jsonl`; lifecycle heartbeats atomically replace one `heartbeat.json` sidecar. Lifecycle-less events use the shared workspace river. Workspace append admission and physical compaction share a cross-process exclusive lock and virtual byte-offset base. Admission enforces a 16 MiB ceiling, cuts oldest rows toward 8 MiB when necessary, and refuses a row that still cannot fit. The facts-only tool-event writer bounds lock waiting to two seconds, contains failures, and reports accumulated dropped events on its next successful write.
>
> Serving retains parsed lifecycle logs by file stat identity and merges the latest heartbeat without reparsing unchanged JSONL. Its projection input state has fixed domain slots and explicit full/change/heartbeat refresh semantics. A task refresh builds one shared contract snapshot for enclosure reads and dependent engine/drift work; retained input state can reuse that snapshot on other refreshes. Thus the enduring property is a shared contract pass when contracts refresh, not an unconditional enumeration on every heartbeat. Contract parses use `(mtime_ns, size, ctime_ns)` identity, failed or foreign contracts are skipped and not retained as successful cache entries, and entries disappear with the live enumeration. Shared cached contract objects must not be mutated by consumers.
>
> Provider refresh has a ten-second default TTL; repository sidecar/route/ledger surfaces use a 120-second TTL. Local engine status is cached separately. Remote landing observations arrive through serving's background refresher rather than remote probes in the projection fold. Lifecycle, provider, engine, workspace, drift, progress, and task domains refresh according to their declared inputs and admission changes; unrelated surfaces need not be reread for every lifecycle event.
>
> Always-on task and series nodes omit the full reader body, not every body-derived field. Task summaries retain current identity, progress, steps, navigation, graph, seats and `bodyRevision`. L127 adds model-derived form, display type/branch/status note, whole header-note and review-finding counts, bounded head/text previews and truncation flags; whole counts precede their preview windows. Step/sub-step note and outcome previews are projected without making every projected field a drawn page block. Selected full bodies remain on demand, and summary identity/progress/step/review facts remain authoritative. The old 250-document cap was removed: all canonical task documents are eligible, so this is no document-count or universal payload ceiling. The payload budget remains diagnostic. Historical N4 summary/step bounds, N6 raw timestamp comparison and N2 crash-window ordering stay named limits, not fresh conclusions.
>
> ## Construction And Ownership
>
> Task and series-child projection nodes may show typed external directGrant giver/time evidence. The schema neither reads nor writes grants and is not routing authority; authored TaskDocument remains unchanged.
>
> `events.py` defines `ar-observer-event/v1`, a closed persisted record with camelCase wire keys, explicit trust (`declared`, `observed`, `inferred`, `approved`) and actor (`model`, `system`, `developer`). Developer delivery channel is separate event data. The envelope is not an MCP response model and carries no response token fields. Writers serialize with aliases and omitted nulls; readers validate records. `ulid.py` supplies local sortable identifiers without coordinated minting. Replay relies on append-ordered, nonempty lifecycle inputs and a self-contained starting record; the reducer does not turn arbitrary input into an independently certified audit history.
>
> `store.py` resolves lifecycle/workspace paths, appends records, coalesces heartbeats, and provides tolerant event parsing. Its lifecycle single-writer rule is an ownership assumption: the live adopted session owns its lifecycle file, and the ambient lock coordinates its request and heartbeat threads. It is not a cross-process lifecycle lease enforced by `EventStore.append`. Dead-lifecycle cleanup projects or removes evidence rather than appending a foreign terminal event. Workspace storage has multiple process writers and therefore uses its own lock. The noncreating shared-lock read helper reports whether a lock was obtained; readers using that pairing must not treat a failed lock as a coherent river/base pair.
>
> `ambient.py` owns guarded start, block, blocked-only resume, turn-end notification and its separate resume path, end, phase, switch, promote, attach, tool/read attribution, heartbeat, and opportunistic fleeting cleanup. Starting while another lifecycle is current refuses. `await_developer(summary=...)` requires running, records a nonterminal notification without waiting or opening a gate, and `resume_from_await` accepts only that state; the ordinary `resume` retains its blocked-only guard. `end` refuses unknown outcomes before emitting and clearing the ambient. Attach adopts the resolved identity for subsequent attribution; it does not replay the entire state history, and a same-id attach is a no-op.
>
> Leaving persistent work pauses it. Leaving fleeting work requires an explicit save/discard decision: no decision raises `SaveGateRequired`; save promotes to a scope-tagged landing zone and pauses; discard deliberately writes abandonment. There is no automatic-save default. `save_gate.py` validates that vocabulary and computes a single-repo scope, `0_unscoped`, or explicit `1_cross-repo`; landing-zone promotion records scope rather than constructing a worktree. The literal abandonment chosen by discard is distinct from the tolerant read-side default for malformed end outcomes.
>
> `lifecycle_state.py` reads and checks the state/phase vocabulary now declared in `models/lifecycles/responses.py`. Live states are running, paused, blocked, and awaiting-developer; terminal states are the end outcomes completed and abandoned. The partition check refuses overlap, unfiled states, orphaned members, and invalid vocabulary members. Read-side end coercion defaults an unknown or absent outcome to abandoned; ambient writes refuse such input. `timeutil.py` owns the shared 15-second heartbeat, 180-second quiet threshold, and 3600-second fleeting TTL; stamp aging comes from the lower shared control-plane primitive. Provider setup timing remains a separate provider concern.
>
> The heartbeat wait uses short sleeps against a monotonic deadline and rechecks the stop flag. A beat exits when no lifecycle is current or it is terminal. After more than ten minutes without real activity it stops emitting, while the loop remains able to emit again after real activity. Heartbeats do not reset the real-activity clock. Ambient's opportunistic sweep separately deletes old, never-promoted fleeting directories, excludes the current lifecycle, and never writes a non-owner terminal event.
>
> `served_store.py` maintains a durable served-key record and a separately locked read-through set keyed by kind/path/content hash. This prevents repeated delivery of the same onboarding piece within an adopted lifecycle. Recording advances the in-memory set even when disk persistence fails. Reset deliberately removes both current cache and durable served log to permit redelivery; forget releases memory while preserving history when a lifecycle ends or is left. Neither operation calls back into ambient, preserving the documented lock ordering.
>
> `tool_events.py` constructs content-free workspace `tool.completed` facts from finalized answers and a caller snapshot: tool, result/refusal/state, delivered token count, caller identity/task, and selected target role. It excludes argument values, answer/message text, and caller-given paths; strings exceeding 120 characters are omitted. The writer retains a caller snapshot and a dropped-event counter, with no separate durable lost-event ledger. A restart can lose the count; successful publication resets it. The module documents coexistence with legacy ambient tool emission, but whole-call deduplication and server-start wiring remain outside the locally examined builder/writer.
>
> `projection.py`, `projection_closeout.py`, and `projection_graph.py` own served schemas, including version-2 workspace state, lifecycle/enclosure/provider nodes, task/series/attention/process data, operation DTO attachment, closeout queues, discarded-task proof views, and render-ready sprint graphs. These records are distinct from tool-response ownership. Operation DTOs come from the lifecycle model owner; the present public envelope includes exact candidate/plan identity digests, generation/revisions, component bindings, and public approval/worker observations. Its model refuses incoherent compositions and prevents unreadable/incoherent observations from advertising the forbidden authority described by that model. Private operation keys and worker PIDs are not fields of this top-level projection model.
>
> `reducer.py` remains a facade and lifecycle/workspace fold, with attention, metrics, process composition, and input bundles in `reducer_impl/`. `WorkspaceStructure` supplies enclosures, providers, and active worktree groups; `AnalyticalInputs` supplies defaulted analytical and supporting inputs, including closeout queues. New inputs belong in the appropriate bundle rather than a growing keyword list. Omitting analytical inputs uses empty defaults, but structural evidence can still produce derived attention or lifecycle state; it is not a universal promise of empty analytics.
>
> The reducer folds phase, block, notification, resume, pause, promotion, and end events; applies valid append-only state corrections at the corrected event's position; stamps written state changes; and computes quiet/dormant inference. Running becomes inferred paused after the quiet threshold; nonterminal fleeting state becomes inferred abandoned after the TTL. Unknown event kinds still contribute last-event timing. Notification summary rides the ask carrier and resume clears it. Live-state metrics derive bucket names from the checked live vocabulary, preserve hyphen-tail case, reject naming collisions, and populate explicitly declared closed `Metrics` fields. An undeclared computed bucket is a validation failure; there is no present bidirectional test assertion established by this proposal.
>
> Workspace assembly reconciles older persistent event-backed rows against current enclosure ownership, terminalizes nonterminal persistent rows anchored to abandoned contracts, synthesizes paused persistent rows for eligible missing-log enclosures, attaches latest open gates, and composes attention and engine nodes. Fleeting rows and fresh nonterminal, noninferred materialization windows are exceptions to missing-anchor removal. Reowned anchors reject an old lifecycle when a different owner is recorded; an enclosure with an empty lifecycle id does not impose that equality check. Missing-log synthesis excludes abandoned and reopened cleanup states; its local predicate does not inspect physical worktree existence or exclude completed cleanup by itself. Serving provides the enclosure universe and existence fields, so this local observation must not be inflated into a whole-call-path absence claim.
>
> Engine nodes join enclosure facts, status/guidance, isolated providers, and setup by worktree-group basename. Disposed completed/abandoned cleanup facts are filtered; cleanup-pending remains visible. Pre-contract starts receive synthetic nodes unless a contract for that group already anchors them; stale-base and source-lineage blocks map to preflight. Code/memory references, boot roles, edges, missing facts, and observed/derived/planned/missing distinctions preserve evidence honesty. External-memory lanes exist only for external-memory contracts. Landing refs, integration strategy, PR milestone time, carryover completion time, source lineage, and next-action guidance are display evidence supplied by their owners.
>
> Provider builders expand explicit CGC watcher and target-repository evidence into repository-scoped nodes, preserve aggregate nodes when such evidence is absent, and distinguish configured-only worktree nodes from runtime observations. One provider runtime can cover several addressable memory targets. Missing expected boot roles remain distinguishable from observed or failed roles rather than fabricated healthy state.
>
> Serving's task readers enumerate canonical JSON directly under `tasks/<repository>/<task>/`, excluding archives and enclosure folders; historical copies in deeper notes/report folders do not become live documents. Lifecycle binding is optional and uses direct ids, explicit enclosure references, or structured enclosure matches, including case-insensitive authored leaf ids and the existing filename-stem alternative. Suffixed reopen enclosures deliberately do not bind through that simple leaf map. Master binding uses the structured root mapping. Contracts are process state, not readable task content. The on-demand body reader confines the requested document to the tasks root and validates its schema. Its named read population also includes graph-named sprint masters and, for ordinary dependency facts, the owning master and its explicitly listed children; it does not enumerate the global corpus. Requested-body and newly read named owner/child inputs now check the raw task schema before tolerant parsing. The earlier missing-schema divergence is retained diagnosis, not a current implementation gap; scoped source predicates do not imply universal body-byte parity or fresh test execution.
>
> Masters have both concrete task-document and folder-keyed series surfaces. Series progress comes from declared subtask rows, not leaf step counts: completed rows count as done; abandoned rows are excluded from total and separately counted; discarded rows retain audit data. Series bodies are omitted. Creation timestamps come from structured task JSON; sibling creation order applies only when every relevant row resolves a timestamp, otherwise authored order remains. Task summaries carry orchestration commands, master-qualified references, seats, execution nature, and render-ready graph data.
>
> The graph builder accepts protocols/plain facts without importing the tasks package. Leaf title lookup uses `(owning TaskDocumentRef, leaf id)`, so equal local ids under different masters remain distinct. Serving supplies walked edges and waves; observer orders views by supplied waves and declaration order and preserves predecessor reasons/judgment ids. Landed requires completed work; resolved also permits abandonment. Frontier selection checks landed, then abandonment, then unresolved predecessors, then in-flight, then ready. A segment can display abandonment if any named leaf is abandoned while remaining unresolved until all named leaf statuses are resolved. Missing master facts never establish landed or in-flight, although a node with no unresolved predecessor can display ready. These are display predicates, not execution admission.
>
> ## Invariants And Boundaries
>
> The fold consumes already-read inputs and performs no filesystem or Git work. File acquisition and publication belong to serving. Persisted event provenance must not turn declared claims into observations; inference is marked, while contract-derived abandonment is structural evidence rather than a foreign event. Terminal vocabulary identifies end outcomes, but projected terminality also arises through valid corrections, dormant-fleeting inference, and abandoned anchors. It is therefore too strong to say every projected terminal state is reachable only through `lifecycle.ended`.
>
> Raw retention distinguishes activity from liveness. Unprotected lifecycle logs become dormant after more than one hour without real non-heartbeat activity, and pruning removes the entire directory, including heartbeat and served-record sidecars. The pruning function considers directories with an event file; this proposal makes no claim of universal orphan-directory reclamation. Fresh connects replay a recent one-hour window and start dormant lifecycle logs at EOF. Workspace age retention and byte admission are separate boundaries; virtual offsets carry reclaimed byte counts. Compaction writes the event file and cursor sidecar separately, so the inherited crash-ordering limit remains material.
>
> Durable series protection supersedes inactivity pruning for enclosure ids grouped by repository and task name. Every represented leaf of a nonretired group is protected. Retirement requires all represented leaves to have completed/abandoned cleanup and more than one week since the latest readable contract mtime; if no finalized timestamp can be read, an all-archived group retires without an extended grace. Enclosures without task names and standalone/fleeting logs are outside this protection. Retention protection does not mean full history is replayed on a fresh event connection.
>
> Durable enclosure state also supplies runtime admission when a lifecycle log is missing. A present terminal log demotes both admission sets. Provider admission additionally requires a provider-relevant phase, nonarchived cleanup, and incomplete closeout/integration; engine admission is broader and retains nonterminal close/integration work. This keeps missing prunable evidence from automatically removing a live durable enclosure. Topology receives the same sorted engine admission set. Historical enclosure collections and current lifecycle reconciliation should not be conflated into a promise that every historical lifecycle is always served.
>
> Attention is derived, ranked by severity then descending wait then stable id. It includes open gates, bare blocks, provider failures, actionable drift, failed/stale setup, blocked starts, quiet sessions, dormant fleeting sessions, and a single informational awaiting-developer item. A blocked lifecycle with an attached open gate does not also produce the bare-block item. Synthesized paused persistent rows with no event timestamp do not raise a quiet-session alarm. Dismissal matches lifecycle and optional kind, and holds until a newer triggering signal; a missing signal remains suppressed under that predicate. Only actionable drift is targetless dismissible attention. Serving prunes acknowledgements against projected nonterminal lifecycle ids. Gate-source cancellation/deletion, rather than generic acknowledgement history, governs gate-open attention.
>
> Rendering tolerates evidence failures only at named boundaries. Gate reading uses `projected_current` and expectation reading uses `pending_for_projection`, avoiding whole-file silence from catching a strict parse failure as `ValueError`. Gate retention is applied in memory and no gate compaction is performed by that reader; with no supplied time, that retention filter is not requested. The inherited authority policy requires strict reads for authority-bearing rewrites and keeps rendering tolerance separate. This does not establish that every projection reader is nonmutating: present serving pickup reading calls inbox compaction, projection publication prunes dismissal records, lifecycle refresh prunes directories, and drift refresh removes orphan snapshots. The old blanket prohibition remains useful gate-log intent but is inaccurate as a description of all serving orchestration.
>
> Pickup reading retains pending rows and carries routing, owner, retry/escalation, artifact, and delivery facts. Its strict inbox calls contain named I/O/validation failures at whole-call boundaries, not the per-row tolerance of gates/expectations. Durable-store errors are documented to propagate. Expectation rows are an owner-visible deadline surface, not correctness predicates driven by projected data; an invalid deadline string is displayed as not overdue by the local reader. The inherited five-minute pickup/check-chat and 24-hour interaction policy must remain distinguished from durable tasks, contracts, and ledgers, which are not interaction-retention targets.
>
> Best-effort ledger enrichment explicitly catches both `OSError` and `subprocess.SubprocessError`, including the shared Git runner's timeout, and can retain hash-only rows. Local engine status and landing merge have their own containment. These concrete predicates support degradation claims at those boundaries, not an unqualified guarantee that every reader can never raise.
>
> Drift is read from persisted snapshots, not reclassified by the fold. Valid snapshots remain for configured repository names or contract-backed existing code worktrees; valid orphans are physically removed and malformed snapshots are skipped. Large sidecar inventories become a histogram and bounded stalest list rather than full served inventories.
>
> Landing refresh is serving-owned, bounded, exact-contract observation. Completed arcs can use a persisted final observation only while cleanup remains completed and its provenance does not predate the contract write. Freezing requires a nonempty probe whose every row is observed; frozen rows are restricted to reducer-known keys. Open/reopened arcs can return to live observation. A completed eligible successful-landing arc without a trusted final gets one finishing opportunity per exact contract key in this refresher lifetime, including at startup, with at most four completed admissions per sweep. An attempt that returns missing-fact placeholders after failure also spends that opportunity; later final-file loss alone does not rearm it. Reopen clears the key's spent marker. Untrusted finals remain explicitly missing until a permitted observation establishes valid history. An observation returning no applicable landing rows does not mark that key finished. Failed cycles are contained for the next cadence and cancellation propagates. PR milestone time and carryover completion remain display-only facts. Observation does not authorize landing.
>
> Serving delta removes explicitly declared volatile ages from stable comparisons to avoid heartbeat-only content churn. The inherited policy requires new `*Seconds` fields to declare volatile or content status; its historical reflection-test witness is not fresh verification here.
>
> ## Historical And Verification Limits
>
> This proposal is source adjudication at the supplied checkout head, after reading all card prose and confirming the supplied card SHA256. It reports no executed tests, runtime verdict, delivery acceptance, or publication. Existing route/status/coverage metadata and reference identities are parent-owned and must be preserved separately.
>
> The original slice chronology explains intent: durable replayable events, guarded ambient transitions and save decisions, pure structural/analytical reduction, optional task binding, attention, engine process visibility, durable gate rendering, lifecycle-aware runtime admission, and eventual task/graph/operation surfaces. It is not current ownership evidence where L9 moved readers to serving or later source changed caps, vocabulary ownership, operation envelopes, and cleanup behavior.
>
> Retain the named historical follow-ups: **N2 — workspace crash-window ordering**, because replacing the river and then writing the virtual cursor is not one atomic transaction; **N4 — task summary truncation/step-list bounds**, now qualified by the intentional removal of the document-count cap and the continued presence of steps/navigation/current-step content; and **N6 — raw sidecar timestamp comparison**, because serving's cached-log heartbeat merge still compares timestamp strings whereas `EventStore.read` parses timestamps where possible. Their original task acceptance witnesses were not evaluated in this bounded source-only pass; no new decision or invariant is proposed.
>
> The historical 11.50% gate-snapshot loss figure describes an old base-commit experiment, not a present failure rate. The former bidirectional vocabulary/bucket tests, facade-surface tests, split-family coverage, monotonic-wait test claims, duplicate-leaf-title regression, serving age-classification reflection guard, py-spy timings, old module sizes, and structural-cap claims are inherited historical verification statements, not fresh acceptance. Their historical receipts are outside the evidence established here. Source can confirm present ownership and predicates without revalidating those measurements or delivery claims.
>
> The inherited no-foreign-lifecycle-append, no-silent-auto-save, tolerant-rendering/strict-authority, bounded-resource, no-fabricated-observation, and display-versus-correctness policies remain explicit semantic intent. Where present implementation differs or supplies a narrower predicate, the distinction is recorded above rather than repaired or hidden. No whole-call-path absence is inferred from a local missing guard, and no new decision, invariant, family record, code change, or synchronization is part of this proposal.
>
> ## Retained Route And Coverage Metadata
>
> These inherited tables are retained verbatim for navigation and custody. Their status/coverage cells are not a new lifecycle, test, or acceptance verdict.
>
> | Field                  | Value                                            |
> | ---------------------- | ------------------------------------------------ |
> | sourceRoute            | `mcp/src/agents_remember/observer/`              |

## Evidence
> - Retained reference account (no fresh execution or acceptance inferred): The foundational approved design for this substrate: entities, store layout, retention, and TTL project-and-prune; current retention has evolved beyond that design. (historical reference 1)
> - Retained reference account (no fresh execution or acceptance inferred): `Event` is the observer event model. (historical reference 2)
> - Retained reference account (no fresh execution or acceptance inferred): `StrictResponseModel` is the shared response-model base. (historical reference 3)
> - Retained reference account (no fresh execution or acceptance inferred): `workspace_provider_nodes` is one of the route-local provider-node helper symbols. (historical reference 6)
> - Retained reference account (no fresh execution or acceptance inferred): Active-enclosure admission is implemented by `admitted_worktree_groups`. (historical reference 7)
> - Retained reference account (no fresh execution or acceptance inferred): `drift_snapshot_path` is the shared drift-snapshot path helper. (historical reference 10)
> - Retained reference account (no fresh execution or acceptance inferred): `progress_status` is the setup-progress status record. (historical reference 15)
> - Retained reference account (no fresh execution or acceptance inferred): The ambient `end()` entry owns terminal-state publication. (historical reference 16)
> - Retained reference account (no fresh execution or acceptance inferred): `projected_current` is the gate store's tolerant projected fold. (historical reference 17)
> - Retained reference account (no fresh execution or acceptance inferred): `gate_keep_ids` is the retention keep-set helper. (historical reference 19)
> - Retained reference account (no fresh execution or acceptance inferred): The `STATE OF THE MIRROR` comment documents the Python mirror. (historical reference 22)
> - Retained reference account (no fresh execution or acceptance inferred): The primitives-only title protocol and projection lookup preserve owning-master identity. (historical reference 23)
> - Retained reference account (no fresh execution or acceptance inferred): Public-reader regression proves duplicate local leaf numbers retain their owner's title. (historical reference 24)
>
> - Heartbeats use an atomic sidecar; ordinary lifecycle appends and tolerant reads remain separate. (historical reference 26)
> - Document count is intentionally uncapped; canonical enumeration avoids deeper historical copies. (historical reference 28)
> - Lifecycle aliases are model-owned and observer checks their partition. (historical reference 31)
> - Terminal projection also comes from corrections, inference, and abandoned anchors. (historical reference 32)
> - Missing logs do not demote admitted enclosures; all-archived groups without readable mtimes receive no grace extension. (historical reference 33)
> - Public operations now include candidate/plan digests and approval observations bound to a coherent revision. (historical reference 34)
> - Graph titles are master-qualified and resolved/abandoned/landed are distinct display predicates. (historical reference 35)
>
> - Completed history without trusted finals receives bounded once-per-key finishing probes, including at startup; freeze requires observed rows and trusted reads additionally validate exact contract participants, labels and reducer shape.  Anchor: `_needs_live_probe`, `_maybe_freeze`; `LandingStateRefresher._needs_live_probe`; `LandingStateRefresher._maybe_freeze` (historical reference 36)
>
> - Host tool events contain selected facts, omit long strings, and count failed publication. (historical reference 37)
>
> - The raw event stream entry is `stream_raw_events`.  Anchor: "def stream_raw_events" (historical reference 4)
> - The lifecycle-log pruning entry is `prune_expired_lifecycle_event_logs`.  Anchor: "def prune_expired_lifecycle_event_logs" (historical reference 5)
> - Engine activity is admitted by projection input state. (historical reference 8)
> - Projection input invokes the orphan-pruning helper.  Anchor: "prune_orphaned_drift_snapshots(config" (historical reference 11)
> - The shared helper implements orphan pruning for worktree drift snapshots. (historical reference 12)
> - `ContractSnapshot` is declared here.  Anchor: "class ContractSnapshot:" (historical reference 13)
> - `ContractSnapshotCache` is the associated snapshot-cache type. (historical reference 14)
> - The `ar-durable-store/1.0` contract declares the strict/tolerant read-policy split.  Anchor: "Read policy is part of each store's authority contract:" (historical reference 20)
> - `StatesAreFiledOnce` is the TypeScript overlap-check type. (historical reference 21)
> - Workspace admission is locked and byte-bounded; file and cursor publication are separate writes.  Anchor: `_compact_under_lock`, `admit_workspace_river_row` (historical reference 25)
> - Contract enumeration is shared on task refresh and retained across other domain refreshes.  Anchor: `ProjectionInputState._refresh_tasks` (historical reference 27)
> - Full reader bodies are omitted from always-on summaries with bounded body-derived previews; the selected full body is confined to the tasks root.  Anchor: `read_task_documents`, `read_task_document_body` (historical reference 29)
> - Gate reads are nonrewriting, but pickup reads explicitly compact the inbox.  Anchor: `read_gates`, `read_agent_pickups` (historical reference 30)

No external Domain Documentation source is configured for this memory. Current implementation facts are supported by the named source owners; source inspection supplies no new code/test/host/build/landing/memory acceptance.

## Evidence

- Repository analytical caching returns route coverage and ledger only; workspace metrics and analytics no longer carry verification-age sidecar rollups. [52]

- Master validation in placement applies only to documented subTasks; other listed kinds retain list placement under existing identity/cycle guards, not a kind-rejection or own-master-validation rule. [51]

- The native workspace fold consumes supplied structural, task and host facts and publishes one TaskEntry collection with counts. [38]


- Native state separates canonical stage, optional host activity and contributing eventAt. [39]



- Terminal/planned stage wins; an unknown host cannot establish paused or waiting, and timestamp selection uses the working agents, else the earliest waiting seat's declared-wait start, else the observed agents. [40]



- The one task join creates native identity/membership and binds contracts by exact task identity. [41]



- Published host states admit only the declared vocabulary and timezone-aware event timestamps. [42]


- The host publication separately carries boot identity, completeness, agent facts and ignoredEvents. [43]
- The completed-call writer is bounded and failure-counting; it is not the removed ambient/read.packet emitter. [44]
- Current EventStore only appends and reads the workspace river. [45]
- The noncreating reader helper reports whether it obtained the shared river lock. [46]
- Every workspace append uses the shared byte-bound admission. [47]
- Compaction replaces the river and then writes its virtual base offset separately; N2 remains a crash-window limit. [48]

- The attention queue composes actionable-drift and blocked-start with native_attention_items for permission-wait, held-message, task-stalled, task-landed and task-abandoned. It suppresses matching per-occurrence acknowledgements for every kind and sorts ascending by (waitSeconds or 0.0, id), with no severity key. Native builders retain canonical task/agent targets and their own bounded fact/occurrence semantics; acknowledging a live cause does not resolve it. Drift fingerprints and complete source-owned recovery/removal remain distinct from missing data or elapsed age. [49]


- Dismissal matching distinguishes drift fingerprints from other source-owned recovery/removal. [50]

- `Event` is the observer event model. [2]

- Graph titles are master-qualified and resolved/abandoned/landed are distinct display predicates. Anchor: graph protocol, frontier and title lookup [35]

- Completed history without trusted finals receives bounded once-per-key finishing probes, including at startup; freeze requires observed rows and trusted reads additionally validate exact contract participants, labels and reducer shape. Anchor: `_needs_live_probe`, `_maybe_freeze`; `LandingStateRefresher._needs_live_probe`; `LandingStateRefresher._maybe_freeze` [36]
