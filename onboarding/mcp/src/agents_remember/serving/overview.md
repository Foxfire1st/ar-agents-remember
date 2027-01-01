# Serving — Dashboard, Hosted Sessions, And Review Boundaries

## Governing Overview
[overview](../../../overview.md)

## Purpose

The serving package composes the local dashboard, projection/event streams and retained file, note, task, requirement, change-set, Knowledge and review readers over configured application ports. Native Paseo integration remains a separate retained subtree; the removed hosted terminal catalogue, harness adapter/control, conversation, notifier and supervisor plane is not this package's current responsibility. The package also owns the dashboard daemon's start, identity and restart, and the build-currentness reading by which a running dashboard or MCP server knows whether the Python build it loaded still matches the files at its package root.

Role launch instructions are generic capsule-or-refused values; compilation and admission remain application-owned. The current ordinary source literal `PUBLIC_TOOLS` has 44 names, including `knowledge_write`, `user_settings_init` and `explainer_control`; a valid launch-bound explainer adds its four tools to that ordinary roster. Declaration, installation content, native receipt identity and observed host execution are separate facts; this overview creates no new CODE grade.

The explainer’s state, stale and revision reads project saved inventory or its recorded omission from the addressed frame. Build prefers the provenance host workspace ID and falls back to the physical path. State keeps the physical path separate and may have no host ID.

## Hot Path Summary

`app.create_app` builds app-scoped collaborators and registers retained reader/action/grant routes before the static mount. Projection version 2 serves reference-keyed `tasks` (TaskEntry), `taskCounts`, unbound enclosures and retained analytics; state SSE uses task/task.removed/taskCounts rather than lifecycle rows. `/api/task-document` returns separately requested TaskSummary content, not another status authority. The retained action path acknowledges/dismisses attention and the developer grant route calls shared grant authority; gate-decision and operator-inbox routes are absent.

`create_app` registers typed `canvas-authoring-replaced` 409 responses before the old canvas Generate, regenerate, publish, cancel, replace and attempt-operation POSTs can match. Those retired POSTs start no process or session and write nothing; retained frame/session/revision reads keep their owners. The review page's explicit Build/Send/Update/Retire/cancel and state/revision/planned routes instead use `register_explainer_routes` over injected host and application ports. Missing composition refuses `explainer-unavailable` rather than pretending a seat exists. Recorded and planned comparisons stay distinct; preparation is bound to the comparison owner, and a planning leaf binds its master line's tips. The explainer's state answer also carries the leaf workspace's own `lastRender` failure record and `browserNotice` sentence, so the review page can say the explainer's browser message where the user asked without a new route. `RefuseCrossOriginWrites` refuses a state-changing browser request that is not from this dashboard's own page — `Sec-Fetch-Site` other than `same-origin`, or, when that header is absent, a foreign or `null` `Origin` — with a named 403 before any route, while a request carrying neither header comes from no browser page and passes; `RefuseForeignHosts` refuses every request, reads included, whose `Host` names another host or port. A frame that navigates itself keeps its sandbox flags and its writes still fail the origin guard.

The explainer’s Build route forwards the validated history along with the composed message to the seat builder. The builder sends the requirement-and-planned-effects request for blank planned content.

_app_lifespan compacts the workspace river, primes the projector and starts projection, leaf-archive recovery, held native-role message delivery (which also invokes optional composition-root `pipeline_recovery: PipelineRecoveryPort | None` once at loop startup under `OWNER_HELD_DELIVERY` and on each `_held_delivery_tick` for bounded guided-pipeline crash/delivery recovery without serving importing CLI), optional held-reset delivery (`held_reset_scheduler.run_held_reset_scheduler`, running a 1-thread coordinator and a bounded 16-worker delivery pool accounted under `"held-delivery"` via `background_accounting.offload_on` whenever `held_reset_delivery` is wired), and river-compaction tasks, plus the moved watcher only when its application port is supplied. Optional heap/allocator tasks remain opt-in. It does not prime or poll a terminal catalogue or run a hosted-seat notifier. The archive worker drains cancellation before close; held-message sweep and reset-pass failures are contained. Shutdown invokes the injected review-tree owner, cancels and awaits owned background tasks (including the reset scheduler when started); there is no removed terminal-host shutdown.

The projector retains change-driven invalidation, stable/current publication, subscription delivery and task-input retry ownership. Canonical task status maps to planned/started/aborted/completed; only started tasks receive bound host-agent works, waiting, paused or unknown activity with the contributing eventAt. A provider limit annotates a paused task when no seat works or waits. Declared lists, documented-subTask master precedence and unambiguous commanded-master relations determine membership independently of worktree bindings. Only an absent subTask master uses list fallback; its present contrary or unresolvable master remains explicit and unbound. Other listed document kinds retain list placement under identity/cycle guards without own-master validation by that path. The same producer reports distinct list/record disagreements once per master rather than dropping contrary facts. Host reads occur at startup and host invalidation, with boot reconciliation and a proved supervisor-exit subscription; ordinary heartbeat/full healing is not host polling. File readers retain their own absence and last-good-data policies. Review/read shims do not turn an unwired adapter into an empty catalogue, body or comparison.

The read-only catalogue and changed-intent summary routes accept an optional recorded comparison number and forward it through their typed ports. Catalogue negative numbers receive 400; summary negative numbers produce the typed unavailable result without inventing counts. The summary cache includes that number in its question key, so different numbered comparisons cannot reuse each other's answer. `RecordedAnswerReuse.answer` also accepts an explicit keep predicate: a freshly produced value rejected by it is returned but never retained, while ordinary input-observation and age/capacity bounds remain with that cache owner. These transport additions select no arbitrary tree and confer no review or acceptance authority.

The process-shared moved watcher compares on review-page opening and relevant leaf turn ends, with planning bindings checked only on page opening and a short binding-keyed cooldown for repeated opens. It captures through the existing comparison owner and publishes exact-leaf notices in process, without messaging a seat or writing a held store. An open stream without an explainer can still carry a moved notice without an Update offer; an unavailable precise block count there remains a provisional notification value. The existing state SSE connection multiplexes projection/memory events with notices: notice exhaustion cannot close that page stream, ordinary stream exhaustion does, and close cancels/gathers pending reads and releases subscriptions. The lifespan cancels and drains the watcher with its other background tasks.

`create_app` stamps `app.state.ar_replay_mode` from the supplied replay (`replay.before_tick is not None or replay.now is not None`) before it invokes the collaborators' extra API routes, which is how the settings-route registration declines inside a replay app. The stamp is a composition fact carried on app state, not a request value, and it changes no route's admission, refusal or acceptance behavior.

## Construction And Ownership

Native requests own variable packed-reference and Git census observations during each call. Dashboard reads retain their separate bounded process caches. Shared Git generation history keeps a fixed-size alternate-path witness and uses the full incoming census for revision changes.

Configured McpRuntimeConfig and admitted roots feed the dashboard; untrusted request values do not install arbitrary host roots. Compilation, task authority, canonical knowledge comparison, native role launch and independent acceptance remain with their actual owners. Serving capsule_delivery is an immutable copied value, not a harness-specific carrier/protocol planner.

The dashboard composition root's `api_routes` registers the native role-launch routes, then the developer chat/tray routes, and then — only when `include_settings_routes` is true and the app is not in replay mode — the user-settings routes, all as the app's extra API routes beside the retained review/read ports. `serving_collaborators` takes that keyword with a default of true; the simulation app composes its collaborators with `include_settings_routes=False`, so a replay dashboard never mounts the settings routes. This is a composition decision made at build time, not a request-selectable surface, and it confers no new authority on any route.

## Running Processes And Build Currentness

`build_currentness` compares the Python digest a process loaded with the digest of the `*.py` files now at its package root (`runtime_source_digest`, defined once in `kernel/source_digest.py` and imported by `build_info` for the boot stamp; a seat's forwarder loads the same file by its path, so a forwarder and a server that read the same package name the same build); the installed digest is computed only when a reading is asked for and cached for 30 s per root (unless `inspect_build(..., refresh=True)` bypasses and replaces the cached reading on demand for mixed-version lazy-import recovery), and a digest that cannot be computed reads `unknown`. A process whose package root is a source checkout's `mcp/src/agents_remember` is compared only when a status request or lazy-import recovery asks. A stale reading names both digests, the time the difference was first seen and the remedy for the process's role: restart the dashboard; for a seat server, reconnect the seat's threads or reload the seat, because no one restarts that server and it ends by itself when its last thread has left; for every other role, restart or reconnect the MCP server. Markdown and other package data never make a process stale. The MCP server reads it under its own running-server role before every tool call and, for an installed stale build, refuses the declared publication writes with `server-build-stale` (`mcp/build_staleness.py`); reads, dry runs and checkout processes are not refused unless a lazy module load fails (`ImportError` or `LazyToolLookupError`) against files proven stale on disk.

`server_registry` keeps one record per running dashboard or MCP server at `<coordination root>/runtime/servers/<pid>.json`, removed at exit. Each record names a role: `dashboard`, `mcp` for an own server, `mcp-seat` for a seat's one server or `mcp-fallback` for a forwarder that became a full server; a record with a role this build does not know is still listed and gets the tool-server remedy; a reader removes the records of dead processes, and `server_inventory` reports each live server with its reading to `server_info` and `runtime_install`. The served state tail carries `buildCurrentness` and `servingProcessId`, the state ETag includes the reading, and the stream sends a `buildCurrentness` event when it changes.

`server_bindings` keeps a separate per-PID binding and process-ancestry record for each running MCP server at `<coordination root>/runtime/server-bindings/<pid>.json`, outside `runtime/servers/` so legacy inventory readers and single-file glob checks stay unchanged. Each record stores `pid`, Linux `/proc/<pid>/stat` `processStart` (for PID-reuse detection), `startedAt`, `configPath`, `parentPid`, `parentProcessStart`, up to `BINDING_ANCESTOR_LIMIT` (8) `ancestors`, and `bindingState` (`bound` with `BoundIdentityPayload`, `unbound`, or `unreadable` with `unreadableReason`). A seat server's record also carries `detached: true`, because its parent is not the harness; an ordinary record omits the field. A seat's forwarder writes its own record in the same folder through the standard-library mirror `mcp/seat/binding.py`, with the seat server's binding and the forwarder's own ancestry. `register_server_binding` writes the file atomically and returns an idempotent `atexit`-registered cleanup; `live_server_bindings` verifies liveness against `pid` and `processStart` and unlinks exited or recycled-PID files; `harness_root_pids` scans `/proc` for root processes carrying `PASEO_AGENT_ID=<agent_id>` whose command line names neither the plain server module, a seat forwarder nor a seat server (returning `None` when procfs is absent); `check_record_ancestors_for_foreign_seat` (`AncestorBindingCheck`) walks a binding record's recorded lineage (`parentPid` + `ancestors`), checks live `process_start` before reading `/proc/<pid>/environ` (failing closed on a recycled direct `parentPid`), skips non-same-UID system ancestors silently, skips capability-protected same-UID ancestors (`EACCES` with `(CapPrm & ~CapEff) != 0` and unchanged post-`status` `process_start`) into `skipped_ancestors` as `(pid, "capability-protected")`, fails closed on all other unreadable same-UID ancestor environments, and flags any ancestor carrying a foreign `PASEO_AGENT_ID`.

`daemon` records the dashboard's source digest in `daemon.json`. `ensure` adopts a running dashboard only when version, host, port and the installed Python digest agree, restarts it otherwise, and answers `unknown` without restarting when the installed digest cannot be computed. `daemon_identity` proves which dashboard answers a port from the process that owns the listening socket (`daemon_processes`, a native read per platform) and that dashboard's own `servingProcessId`, not from the saved PID; a dashboard whose identity cannot be proved, or that serves another coordination root, gets no signal. `plan_running_dashboard` and `ensure_running_dashboard` give `runtime_install` its read-only preview and its restart of a running dashboard on a build change; a dashboard that is not running stays stopped.

In the Paseo subtree, a call that only talks to a running host runs on `communication_node`: the product Node when it is installed, otherwise the Node of the owned running host; starting a host uses the product Node only. A provisioning that would stop its own host refuses first with `harness-home-would-change` when a harness-home variable (package data `host-harness-homes.json`) of the running host would not reach the new host with the same value, unless the change is accepted with `--accept-harness-home-change`; the status and the provisioning report name the inherited harness homes. The install preview's `changes` come from the same plan descriptions as the real pass.

## Invariants And Boundaries

Snapshots/deltas, raw observer events and separately requested bodies are different transports. Refusal/unavailable and absent/empty are not interchangeable. Retained internal compilation and old stored data do not restore public compile, gate or structural-session operations. A page asset's session and containment answers precede its `Range` header: an unknown session is 410 and a missing asset is 404, both with no `Content-Range`, and no partial or unsatisfiable answer may drop the asset's media type, isolation policy or origin headers.

## Historical And Verification Limits

Old terminal/session launch-site, provider-specific carrier and first-prompt acceptance claims are withdrawn as current facts. Retained source declarations and static tests are not fresh runtime/test acceptance; the existing bounded producer seals remain literal and separately graded.

## Retirements

- Retired at the fifth freeze d59c3493: mcp/src/agents_remember/serving/_app_common.py:220-225 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit b52adc8bc0564f6328d3543e48998e9235f1e417; mcp/src/agents_remember/serving/app.py:185-185 - the bytes it recorded now occur 2 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/_app_common.py:221-226 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit b52adc8bc0564f6328d3543e48998e9235f1e417. Retired means the anchor no longer stands, not that the cited subject was deleted.

- Retired at the fifth freeze d59c3493: mcp/src/agents_remember/serving/review.py:627-709 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit c5a74a85af20a8fb48cc44f59de7e926d589d3fc; mcp/src/agents_remember/serving/app.py:218-231 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit c861abfeff33c9ef8f1ca066604c8f971b613361. Retired means the anchor no longer stands, not that the cited subject was deleted.

- Retired at the fifth freeze d59c3493: mcp/src/agents_remember/serving/review.py:644-655 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 4a0442d62eb842661a3dd04686c376d0f0dbc61f. Retired means the anchor no longer stands, not that the cited subject was deleted.

- Retired at the fifth freeze d59c3493: mcp/src/agents_remember/serving/_app_common.py:215-216 - the bytes it recorded now occur 42 times in the file, so no single home can be named and it is not given to the likelier one. Retired means the anchor no longer stands, not that the cited subject was deleted.

## Retained Route And Coverage Metadata

These inherited tables are retained verbatim for navigation and custody. Their status/coverage cells are not a new lifecycle, test, or acceptance verdict.

| Field                  | Value                                            |
| ---------------------- | ------------------------------------------------ |
| sourceRoute            | `mcp/src/agents_remember/serving/`               |

### Native-source claim qualifications

- A numbered recorded comparison is looked up exactly; code/memory ranges use its recorded sides (converted memory base when present), and the list returns those four tree operands. A comparison combined with mode is refused by _comparison_mode_refusal, with explicit query-presence checks in register_changeset_routes.

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/changeset_comparison.py:16-27`; `mcp/src/agents_remember/serving/changeset.py:636-642`.

- **The comparison route's handler over its injected port.**  Anchor: "def api_review_intent("

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:661-709`.

- **The entry route's handler: the task context alone, and an unwired process answered with a named refusal rather than an empty list.**  Anchor: "def api_review_intent_entries("

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:644-655`.

- **The expansion route's handler and the module-level transport behind it (`260921-ICR-L3`).**  Anchor: "def api_review_intent_source_content("

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:657-659`.

- The query parser that admits only those two.  Anchor: "def review_request_from_query("

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:294-327`.

- The refusal code a process with no adapter produces.  Anchor: `review_adapter_unavailable`

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:607-624`.

- The 404 for a candidate that does not resolve.  Anchor: `status_code`

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:607-624`.

- **The registration that must precede the static mount and that takes all three ports.**  Anchor: "def register_review_routes("

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:627-709`.

- The review registrar is mounted before static routing and accepts three review transport ports; the summary route is mounted separately.

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:627-709`.

- The GET-only route handler over the injected port.  Anchor: "def api_review_intent("

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:661-709`.

- **The status mapping the routes inherit from the change-set routes; the signature accepts all three typed results and reads success as `refusal is None`.**  Anchor: "def _status_for("

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:607-624`.

- **The 400 a selector kind outside the admitted set gets, inside the comparison handler.**  Anchor: "def api_review_intent("

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:661-709`.

- Retained transport mapping includes the legacy candidate_dataset_absent code as404; this does not establish a live dataset candidate path.

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:607-624`.

- **The 200/refusal split the entry handler makes: `entries` serves `200`, anything else goes through `_status_for`.**  Anchor: "def api_review_intent_entries("

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:644-655`.

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:627-709`.

- The shared status mapping accepts three typed transport result classes and treats refusal is None as success.

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:607-624`.

- **The status mapping widened to the third result type, where the expansion's refusal code reaches `400` through the same fall-through as `comparison_refused`.**  Anchor: `source_content_unresolved`

Source account retained from the parked claim (anchor currency not renewed here): `mcp/src/agents_remember/serving/review.py:607-624`; `mcp/src/agents_remember/models/knowledge/review_refusal.py:15-30`.

- A numbered recorded comparison is looked up exactly; code/memory ranges use its recorded sides (converted memory base when present), and the list returns those four tree operands.

The retained app shares one always-on background ledger across actual worker units, synchronous publication, event tails and startup. Diagnostics expose owner/wake facts with explicit incomplete windows rather than acceptance. Transaction-bound own-write suppression and pending invalidations retain healing for their admitted domains; native host activity is excluded from periodic healing. Raw event SSE reads only the workspace River, with writer/compactor-owned retention and virtual offsets; it is neither a lifecycle catalogue nor task/activity truth. Server-side host-start loading keeps its shared OS lease/progress and cancellation-drained driver without restoring the removed terminal catalogue or notifier plane.

## Landing Interest And Periodic Safety

Landing discovery and new remote-probe admission are conditional on the Projector's actual shared state-stream subscribers, bound by app composition before startup. Per current exact contract identity, semantic-answer age increases the due interval from 30 seconds to 120, 600 and 3600; changed answers/contracts reset it. One-shot state reads and frontend signals create no landing interest. Existing accounting, drained cancellation, sweep-local remote sharing and exact terminal-final/reopen boundaries remain.

This is not a dashboard-wide stop switch. Projection/watch/healing and other owned loops retain obligations within their domains; native host activity has no periodic healing poll. In particular, provider sample/record/degradation/compact remains periodic and independent of page interest or launch-authority absence: leftover labelled stacks must stay observable after revocation/restart or malformed authority. No fleet-retirement witness is inferred from permission to launch. Runtime measurements and installation acceptance remain separate from these source contracts.

## Native Read Reuse And Content Boundaries

`register_changeset_routes` creates one bounded ChangesetCache, shared with the intent-summary route through its typed inputs/read port. Native Git remains the selector/diff owner. Observed ref-keyed and working-input change sets re-observe their recorded generations before retention and reuse. A route can retain a typed refusal on a matching unknown working-status stamp when its policy admits it. The immutable-ID and explicit master-range rules are described in the change-set cache card. Object-absence proofs invalidate on additions. Successful change-set/summary responses derive weak ETags from their returned bytes and honor If-None-Match; an unwired summary keeps its named 503.

Full task bodies have a separate app-scoped LRU of at most 1,024 entries/16 MiB, distinct from the background task-payload parse cache and native change-set/summary reuse. Captured filesystem inputs revalidate before body reuse; serialized TaskSummary bytes define its content revision. Unreadable/changing generations are served uncached and cannot justify a 304. State GET/SSE retain their separate projection-instance dump memo and served tail (`servingBuild`, `buildCurrentness`, `servingProcessId`). None of these caches changes task stage, host activity, recorded operands, permission or acceptance.

## Open Review Memory Invalidations

The existing state SSE route accepts optional reviewRepo/reviewMaster/reviewLeaf. No selector keeps
ordinary stream behavior; any supplied selector forms the complete identity tuple for canonical
single-segment/root admission through the injected port. Collaborators and app runtime carry that
port. Request strings do not select arbitrary memory roots or alter the projector state schema.

The connection owns native nonrecursive directory handles, excluding symlink directories and named
generated/temporary subtrees. Startup and relevant directory events reconcile registrations; this is
not idle timer filesystem polling. A separate ready future precedes the size-one coalescing change
queue, and nonce/counter revisions are invalidations, not Git trees or acceptance observations.
Handled admission/watch errors publish review.memory.error with recovery; ordinary event delivery
retains its own stream path. Closing the connection drains queued async reads and joins the native
worker rather than abandoning its handles. No measured total shutdown bound is claimed.

A missing comparison number is not a dataset-mode discriminator: enabled live leaf-wide tree reads
can start without one, while focused card-entry reads require one. The transport retains some legacy
refusal spellings for status mapping; that does not reinstate removed candidate producers.

## Current Behavior

the change-set routes now run on a dedicated `_BoundedReads` scheduler: eight workers plus eight pending jobs, an explicit 503 over the cap, a queued job withdrawn on disconnect and a running job releasing its slot only at its physical end; the route returns 499 and the runner's one `_wait_process` kills the Git child and its group. The pool closes with its app: when the app's lifespan ends, `shutdown` cancels queued and running reads and joins every worker, and `weakref.finalize` is only the fallback for an app that is never entered. Freshness is Git's own: id-keyed commit pairs are served with no observation, working views run `git status --porcelain=v2 -z` and have no cache where a plain read costs no more, and the object store is a `count-objects -v` census; the object/worktree walks are removed. The cache's result/repository/per-read maps are capacity-bounded, an abandoned read admits nothing, and the id-keyed accepted gap is named in the cache module. The intent-summary route keeps its 200/503/304 idiom and shares the same cache.

The serving tick reads usage reports at a new stamped end or when a stored report is due for its five-minute recheck, writes `provider-limits.json` (`ar-provider-limits/v1`) and its sibling `provider-limit-suppressions.json` sidecar atomically as a rollback-protected pair (`_commit_pair_locked`) under `provider-limits.lock`, projects exhausted windows against active window-scoped suppressions (`project_reports_with_suppressions` in `provider_limit_suppressions.py`, recomputing `until` or dropping fully suppressed reports with `clearedSeats`), checks the provider limit before the ordinary recipient read and can confirm archive or absence once per ended stamp during the limit, and reaches the bridge through the port the composition root binds. `suppress_provider_limits_for_live_tool_call` enforces the causal `host-activity.json` turn-start guard (`in-turn`/`permission` with `eventAt > recordedAt`, fail-closed on missing/idle/legacy) for automatic MCP-triggered suppressions, and `provider_limits_status`/`suppress_provider_limit_windows`/`unsuppress_provider_limit_windows` serve operator CLI overrides. The usage batch runs before the tick's held-message delivery, so a clear recorded there reaches that same delivery pass.

- The collaborator port and the registration before the static mount.

- The 404 for a candidate that does not resolve.

- **The registration that must precede the static mount and that takes all three ports.**  Anchor: "def register_review_routes("

- Review route registration precedes the static mount and accepts knowledge-review, entry-list and source-content ports.

- **The 200/refusal split the entry handler makes: `entries` serves `200`, anything else goes through `_status_for`.**  Anchor: "def api_review_intent_entries("

- The registration that must precede the static mount.  Anchor: "def register_review_routes("

- **The route's optional query parameters and the `400` body that now names the "omit both" option and reports whichever parameter was supplied.**

- The collaborator that stops the route's child computations.

- The composition root composes one worklist process owner.

- The tree port passes the process owner to the application.

- A live read reuses the record of the same trees, and pins before it writes a new record.

- The value handed to the port, and whether it asks a focused question.

- The one selection value and its refusals.

- The port runs on the route's executor with cancellation and arrival bound; a disconnect and a cancellation set the event.

- The route: its own executor, the unwired 503, the selection's 400 and the typed 200.

- Tick cancellation drains filesystem work; state commits before subscriber notification.

- Shared app composition binds real landing interest before startup.

- Pending cache results are retained only when fresh post-read input observations match their captured generation.

- The transport still maps the literal legacy candidate_dataset_absent refusal code to404; a status mapping does not establish a currently produced dataset candidate path.

- The connection-owned watcher filters generated/temporary paths, separates ready from coalesced changes, emits invalidation revisions rather than tree identities and drains its worker/merge ownership on closure.

- The summary reader keys retention by the numbered question and current age window.

- The native recorded-answer cache returns predicate-rejected values without retaining them.

- Serving composition refuses retired canvas authoring before registration, composes explicit explainer ports and comparison-bound routes, and owns moved-notice stream/watch lifetime. The ordinary roster has 44 names, and a valid explainer binding adds four tools to that roster.

- Retired at the fifth freeze d59c3493: mcp/src/agents_remember/serving/changeset_comparison.py:18-29 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 23cb164fa24dcbc4a98a56fa1324e1fb42c1bf41; mcp/src/agents_remember/serving/projector.py:348-434 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit a66314c555d873dd01b4dbefbe18fb3f2ee44d4b; mcp/src/agents_remember/serving/review.py:667-715 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit c5a74a85af20a8fb48cc44f59de7e926d589d3fc; mcp/src/agents_remember/serving/review.py:715-715 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit a8d2431926d6b130012ca81ed2e85b14721c0615; mcp/src/agents_remember/cli/dashboard.py:71-96 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit de5a7adbb21b2f6f22c3ced0eed9dd7189fe93c7; mcp/src/agents_remember/cli/dashboard.py:149-168 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 3104b78bb309a8e1a912503557adb08599b52ef0; mcp/src/agents_remember/cli/dashboard.py:75-100 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 842b487b854503d95c9c2d9dce1841198ba93c7d; mcp/src/agents_remember/cli/dashboard.py:153-172 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit c702e1c2e111ec6e07c6b68a78a5d05add8aceab; mcp/src/agents_remember/cli/dashboard.py:139-142 - the region it cited is not in the file at the candidate and no re-point was possible; mcp/src/agents_remember/cli/dashboard.py:143-146 - the region it cited is not in the file at the candidate and no re-point was possible; mcp/src/agents_remember/serving/review.py::register_review_routes - the bytes it recorded now occur 2 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/review.py::api_review_intent - the bytes it recorded now occur 3 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/application/review_tree_comparison.py::_recorded - the bytes it recorded now occur 2 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/review_trees.py::ReviewTreesQuery - the bytes it recorded now occur 5 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/review_trees.py::ReviewTreesSelection - the bytes it recorded now occur 4 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/review_trees.py::_request_result - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit c702e1c2e111ec6e07c6b68a78a5d05add8aceab; mcp/src/agents_remember/serving/review_trees.py::register_review_trees_route - the bytes it recorded now occur 2 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/app.py::_build_serving_runtime - the bytes it recorded now occur 2 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/changeset_cache.py::finish - the bytes it recorded now occur 5 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/review_memory_watch.py::_memory_events - the bytes it recorded now occur 2 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/review_memory_watch.py::_native_worker - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 20624f979e2b89067a3e42019c9611a8e18ff848; mcp/src/agents_remember/serving/review_memory_watch.py::_admitted - the bytes it recorded now occur 5 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/intent_summary_cache.py::_response - the bytes it recorded now occur 2 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/review_answer_reuse.py::answer - the bytes it recorded now occur 60 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/explainer_watcher.py::unexplained_turn_notice - the bytes it recorded now occur 2 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/change_watcher.py::MoveNoticeWatch - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 5f8398b32760677c370e3145add73cfa8388357b; mcp/src/agents_remember/serving/explainer.py::_comparison - the bytes it recorded now occur 4 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/explainer.py::explainer_composition - the bytes it recorded now occur 3 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/app.py::create_app - the bytes it recorded now occur 4 times in the file, so no single home can be named and it is not given to the likelier one. Retired means the anchor no longer stands, not that the cited subject was deleted.

The Paseo registry writer serializes ordinary registration and dashboard recovery under one lock. Its archive and exact-absence comparisons protect newer registrations. The host activity publisher reads those role facts and owns the independent activity file.

The canvas page-asset route now serves HTTP byte ranges. `page_asset` reads the stored payload once, advertises `Accept-Ranges: bytes`, and answers 200 with `Content-Length` only when the `Range` header is absent or blank (including for a 0-byte empty asset), 206 with `Content-Range: bytes start-end/total` for a bounded, open-ended, suffix or end-clamped range, and 416 with `Content-Range: bytes */total` and an empty body when the `Range` is malformed, multi-range, out-of-bounds, inverted, wrong-unit, or sent against an empty asset. Range parsing is the shared `parse_range`/`RangeNotSatisfiable` pair in `mcp/src/agents_remember/serving/media.py`. Session and containment refusals are decided before the range is read, so 410 `unknown-session` and 404 `asset-unavailable` carry no `Content-Range`. Every answer keeps the asset's media type, `nosniff`, `no-referrer`, `private, max-age=31536000, immutable`, `access-control-allow-origin: *` and `cross-origin-resource-policy: cross-origin`; `asset_headers` adds `Content-Security-Policy: default-src 'none'; sandbox` only for `text/html` and `image/svg+xml` assets (a `video/mp4` answer carries no CSP), and that is the HTML/SVG asset's own neutering CSP, not the explainer document's `document_headers`/`frame_csp` policy. The added `PageAssetRangeTests` case in `mcp/tests/test_canvas_serving.py` walks these branches; source inspection establishes its assertions, not a fresh execution.

## Evidence

- The query, the port and the GET handler with its three answer classes. [3]

Retired at the fifth freeze d59c3493: mcp/src/agents_remember/serving/_app_common.py:220-225 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit b52adc8bc0564f6328d3543e48998e9235f1e417; mcp/src/agents_remember/serving/app.py:185-185 - the bytes it recorded now occur 2 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/serving/_app_common.py:221-226 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit b52adc8bc0564f6328d3543e48998e9235f1e417. Retired means the anchor no longer stands, not that the cited subject was deleted [4]

- LaunchCapsuleMode has only capsule/refused and no resolver or legacy carrier policy. [9]

- Internal compile_launch_capsule admits task/free-agent seats through retained compiler ownership and returns a generic delivery/refusal. [13]

- The shared naming primitive appends the same physical lock suffix. [21]

- Every-directory filtering retains lock suffix exclusion. [22]

- The catalogue handler forwards task context and its optional recorded comparison number; an unwired process still returns a named refusal rather than an empty list. [30]

- **The expansion route's handler and the module-level transport behind it (`260921-ICR-L3`).**  Anchor: "def api_review_intent_source_content(" [31]

- **The unwired-entry body: `unavailable` with the "not served rather than served empty" reason and next action — and, since `260921-ICR-L3`, its sibling for the expansion route.** [32]

- **The entry route constant, and the comment recording why it is a second path rather than a second adapter.** [33]

- The two admitted selector kinds, refused rather than mapped. [34] [46]

- The query parser that admits only those two.  Anchor: "def review_request_from_query(" [35]

- **The status mapping the routes inherit from the change-set routes: success is `refusal is None`, and the four candidate codes — including `subject_unresolved` — answer `404`.** [36]

- The refusal code a process with no adapter produces. [37] [49]

- The 400 a selector kind outside the admitted set gets. [38]

Retired at the fifth freeze d59c3493: mcp/src/agents_remember/serving/review.py:627-709 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit c5a74a85af20a8fb48cc44f59de7e926d589d3fc; mcp/src/agents_remember/serving/app.py:218-231 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit c861abfeff33c9ef8f1ca066604c8f971b613361. Retired means the anchor no longer stands, not that the cited subject was deleted [40]

- **The entry port type: the task context in, one typed entry result out — and, since `260921-ICR-L3`, the expansion port beside it.** [41]

- **The unwired-entry body: `unavailable` with the "not served rather than served empty" reason and next action.** [42]

- **The entry port type: the task context in, one typed entry result out.** [44]

- The query parser that admits only those two.  Anchor: "def review_request_from_query(" [47]

- **The status mapping the routes inherit from the change-set routes; the signature accepts all three typed results and reads success as `refusal is None`.**  Anchor: "def _status_for(" [48]

- The transport still maps the literal legacy candidate_dataset_absent refusal code to404; a status mapping does not establish a currently produced dataset candidate path. [51]

Retired at the fifth freeze d59c3493: mcp/src/agents_remember/serving/review.py:644-655 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 4a0442d62eb842661a3dd04686c376d0f0dbc61f. Retired means the anchor no longer stands, not that the cited subject was deleted [52]

- The registration that must precede the static mount.  Anchor: "def register_review_routes(" [53]

- The status mapper accepts the three review result types; success is refusal absence, with distinct unavailable and missing-subject/candidate refusals. [54]

- **The new owner: which exact Git objects a committed range binds, the three absence kinds, and the one absence that may degrade to empty.** [55]

- **The caller that owns the degradation policy and (260921-ICR-L25) carries the code half's named absence instead of raising it: the two sides resolve independently, and only an unrecorded memory half empties.** [56]

- **The doc-reader entry point that publishes the unrecorded state in the body.** [57]

- **The cases that measure this route's half of the change: the recorded range bound and unmoved by a later commit, the state answered instead of a `HEAD` read with the route's own `200`, and the one-half degradation.** [58]

- **The new owner: which exact commits a master net binds, the deterministic digest, same-call currentness, and the named refusal for a missing endpoint.** [59]

- **The thin delegating entry and the pinned file view, with the shared master 400/404 mapping.** [60]

- **The served vocabulary: the generation identity, the net's `generation` + `currentness` + `scope`, and the `committed`/`working` leaf-row state.** [61]

- The two cited cases assert a zero master net with nonzero leaf counters and a named refusal when a validated diff later fails; source inspection establishes their assertions, not a fresh execution. [62]

- **The parser's two admitted shapes, and the refusals it keeps: a half-named selector and an unadmitted kind still return `None`.** [63]

- The status mapping and the serializer, unchanged by that leaf (the mapping serves a third result type since `260921-ICR-L3`). [65]

- **The composition the task-context answer reaches, which is where the complete inventory is measured.** [66]

- **The case that admits exactly the two reviewable selector kinds and refuses every other spelling, and the case that drives the same route with no selector parameters at all.** [67]

- **The third route constant, GET-only, with the comment recording why it is a third path rather than a payload field: the inventory is the whole task's change set and a payload carrying every file's text would be a document dump.** [68]

- **The expansion's whole selector as one value: the task context, the entry path, and both camel-case tree ids, which travel together because any one alone selects nothing.** [69]

- **The parse that refuses a blank component rather than defaulting it — a defaulted tree id would make the server choose a generation.** [70]

- **The one-line route registration, and the module-level transport behind it: the unwired `503`, the incomplete-generation `400`, and the same two exception shapes the comparison handler uses.** [71]

- **The expansion route's own unwired answer: "not served rather than served as an empty file".** [72]

- **The third port type and the third collaborator field, with the reason it is a port rather than a payload field.** [73]

- **The status mapping widened to the third result type, where the expansion's refusal code reaches `400` through the same fall-through as `comparison_refused`.** [74]

- The `400` body for a query that did not name the generation whole, and the exact expected set it names. [75]

- The registration call in the app factory, which passes all three collaborator ports and still precedes the greedy static mount.  Anchor: `register_review_routes` [76]

- **The composition root's third review port, whose docstring names the two facts the route rests on: the caller's generation rather than the server's choice, and no working tree or `HEAD` as a source of bytes.**  Anchor: `read_review_source_content` [77]

- **The application owner behind the port: the admitted paths (a changed path of a measured change set, or unchanged context a recorded realization of the same comparison links — decided by the admission owner), both bound trees read by object id, and the per-side states.** [78]

- **The cases that drive the new route through the real composition: an incomplete query refused by the transport, an unwired process refused by name, and an unmeasured generation that still confines the path to a measured change set.** [79]

- **The one mapping and the one body builder: the `400`/`404` idiom cannot differ between the two adapters.** [80]

- **The two actions the bodies gained, and where they are named.** [81]

- The expansion read's whole transport, whose docstring now states the shared mapping. [82]

- The published surface, unchanged: the three route constants, the three ports and the two parsers. [83]

- The dashboard composition root registers the native role-launch routes, then the developer chat/tray routes, and then the user-settings routes when `include_settings_routes` is true and the app is not in replay mode, as the app's extra API routes beside the retained review/read ports; `serving_collaborators` takes that keyword (default true) and the simulation app passes `include_settings_routes=False`. [84]

- The collaborator that stops the route's child computations. [89]

- The runtime receives the shutdown callable from the collaborators. [90]

- Serving shutdown calls it on a worker thread before the background tasks are cancelled. [91]



- An enabled live leaf-wide tree read may start without a comparison number; focused card-entry reads require one. Absence of a number does not imply a dataset review. [96]


- A busy default executor cannot delay a tree read. [97]

- A disconnect, the deadline, shutdown and a queued request each end with the children reaped. [98]

- The bounds of a selection and the size of the route's thread pool. [100]

- The start-only supervision the dashboard composes. [105]

- The install host part. [106]


- App registers three intent handlers plus separate summary, tree and reader ports before static delivery.  Anchor: create_app [110]

- Startup ordering, native held-message sweep registration, review-tree/master-preparation shutdown, and awaited background teardown are explicit. [111]

- Leaf-archive recovery is the one loop under the terminal-observation owner: it sleeps after each attempt returns, and no terminal-observation prime or poll remains. [112]

- Live pacing adds post-completion rest, so interval/heartbeat alone is not a total freshness bound.  Anchor: projection_completed; _next_deadline [113]

- Missing wheel exits degraded; watch establishment, retry and native-watch options are explicit.  Anchor: run; _watch_once [114]

- Source content admits attributed unchanged context only with measured requested inventory. [120]

- Leaf range returns empty for missing repository before endpoint-owner admission. [121]

- Host ensure is start-only, with observation, lock, and outcome receipt. [128]

- Landing interest gates actual discovery and probe admission, while due policy retains exact identities. [130]

- Complete reconciled host input joins role-agent task identities only while its supervisor observation is armed. [132]

- Native cache values reuse only complete matching input generations; additional consumed inputs must have pre-read observations. [133]

- Full TaskSummary preparation has separate bounded retention and generation checks, not a second task-status producer. [135]

- Task-body 304 requires a still-current captured generation and matching content revision. [136]

- Master validation in placement applies only to documented subTasks; other listed kinds retain list placement under existing identity/cycle guards, not a kind-rejection or own-master-validation rule. [137]


- The injected canonical memory-root port is carried from collaborators into the shared serving runtime, not resolved from arbitrary client roots; `create_app` also stamps `app.state.ar_replay_mode` from the supplied replay before it invokes the collaborators' extra API routes. [138]


- The existing state stream opts into review-memory invalidations only through supplied review identity; no-selector streams retain their ordinary event path. [139]

- The connection-owned watcher filters generated/temporary paths, separates ready from coalesced changes, emits invalidation revisions rather than tree identities and drains its worker/merge ownership on closure. [140]

- The catalogue handler admits optional comparison, refuses negative values and forwards all four port arguments. [141]

- The summary handler forwards optional comparison and names a negative number as unavailable. [142]

- Summary ports and cache keys include exact optional comparison identity. [143]


- The HTTP Build handler forwards the history that selects planned composition for a blank request. [147]

- `ServerBindingRecord` schema, `register_server_binding` atomic write and idempotent cleanup, `live_server_bindings` liveness/PID-reuse reclamation, `harness_root_pids` procfs discovery, and `check_record_ancestors_for_foreign_seat` PID-reuse-safe foreign-ancestor inspection (with capability-protected same-UID skipping and `skipped_ancestors`) live in `serving/server_bindings.py`. [148]

- The installed digest comes from `runtime_source_digest`, which `build_info` imports from the kernel module, the one definition of the build identity rule. [149]
- The seat forwarder loads the kernel digest module by its path and computes the build identity with it. [150]
- The stale remedy depends on the role: the dashboard's, the seat server's reconnect remedy, and the restart-or-reconnect remedy for every other role. [151]
- The tool dispatcher reads currentness under the process's running-server role. [152]
- The registry records each server under the role its caller gives; own servers and fallbacks register under their way's role, and the seat server under `mcp-seat`. [153]
- A live record is listed whatever its role. [154]
- A binding record carries `detached`, written only when true; the seat server registers its record as detached. [155]
- The forwarder's standard-library mirror writes its own record from the seat server's greeting and its own ancestry. [156]
- Harness root discovery leaves out processes whose command line names the plain server module, the seat forwarder or the seat server. [157]

- It supplies that owner's shutdown to the app. [93]
- The host acquisition. [107]
- Serving composition refuses retired canvas authoring before registration, composes explicit explainer ports and comparison-bound routes, and owns moved-notice stream/watch lifetime. The ordinary roster has 44 names, and a valid explainer binding adds four tools to that roster. [146]


- The page-asset route reads the stored payload once, advertises `Accept-Ranges: bytes`, and answers 200 with `Content-Length` only when the `Range` header is absent or blank (including for a 0-byte empty asset), 206 with `Content-Range: bytes start-end/total` for a bounded, open-ended, suffix or end-clamped range, and 416 with `Content-Range: bytes */total` and an empty body when the `Range` is malformed, multi-range, out-of-bounds, inverted, wrong-unit, or sent against an empty asset; session and containment refusals are decided before the `Range` header is read, and every answer keeps the asset's media type, isolation policy and origin headers, with `asset_headers` adding `Content-Security-Policy: default-src 'none'; sandbox` only for `text/html` and `image/svg+xml` assets. [160]

- The added case walks full 200, empty 200/416, partial 206 (bounded, open-ended, suffix, clamped), unsatisfiable 416 and the 404/410 precedence, asserting the security headers on each branch; source inspection establishes its assertions, not a fresh execution. [159]
