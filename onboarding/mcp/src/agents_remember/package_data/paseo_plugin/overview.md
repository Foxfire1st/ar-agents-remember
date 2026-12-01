# Native Paseo plugin

## Governing Overview

[MCP repository overview](../../../../overview.md)

## Purpose

The product-owned plugin bridges provisioned embed data and role-agent lifecycle events into the native host. It neither edits the host's implementation nor asks it at intervals.

## Hot Path Summary

`index.server.ts` retains the embed RPC, contributes the host-activity snapshot RPC and installs two separate event owners. `server/host_activity.ts` publishes recorded agents' activity; `server/turn_events.ts` registers its handlers through `server.addHook` with the pinned Paseo 0.17.4 hook names, wires parent wakes through the shared tracker in `server/turn_ended.ts`, reads the ended turn through `agents.ref(id).timeline.refetch` (the 0.17.4 SDK provides no event history) and includes background agents in the host-state read, and sinks every decision row to `server/turn_log.ts`, the plugin's own bounded file. `server/background_wait.ts` holds the declared waits' texts and names, `server/agent_wait.ts` the agent wait's declaration and its parent-line marks, `server/awaited_agents.ts` whom a declared name stands for and whether the parent is owed the unrequested line, `server/declared_end.ts` the declaring end's count of answered checks and the capped line, and `server/declared_wait_state.ts` the open declaration and its rows. `server/identity_mismatch.ts` holds pure `IDENTITY MISMATCH:` line recognition and parent-line composition. `server/role_agents.ts` supplies published role/task/report facts through one replaceable stat-generation cache, not a fresh JSON parse on each event. `server/acp_providers.ts` reads the installed host's provider classes once per boot, publishes the ACP verdict, which chooses a seat's wake sentence, as the plugin's own `acp-providers.json`, and keeps providers that reported helper calls out of ACP across restarts. `server/fixtures/evidence-rows.json` holds the five captured host rows verbatim, and `server/turn_events.test.ts` drives the contributed adapter against incomplete and complete listings.

## Structure And Boundaries

The client bridge steers the one native frame through exact parent-window/origin admission and an agent-only open. The hierarchy’s subscribed and continuation agent queries both include background agents. The bridge uses the current catalog to validate visible selection and the native Parent relation. Ready and pong advertise abilities; hello gates newer navigated/on-chat/load-failed replies. Selected-screen identity releases input, drawing completes the dashboard wait, and the application own failed-load pane ends it without invented dashboard failure prose. This does not add another frame, host polling, server lifecycle writer or semantic task acceptance. An older plugin stays message-capable where it supports open and its earlier-answer limitation is disclosed by the dashboard.



The provisioned embed list is read at plugin load, retaining visible malformed-data failure. Role facts have a different lifetime: role start and receipt-backed recovery publish them, and readers stat their path and reuse the parsed value only for the same device/inode/size/mtime/ctime generation. A changed registration replaces that single cached value; absence clears it and returns no records, while malformed content fails visibly. Pure decision tests establish selected event schedules without proving live-host installation or event delivery. Asynchronous turn-end/permission handlers catch and log failures instead of throwing into the host loop. Missing role facts yield no line; they are not reconstructed from source or titles.

Host activity is a separate replaceable publication, bounded by the existing role-agent records. It starts incomplete, becomes usable only after a complete paginated host reconciliation that includes background agents, and returns to incomplete on unload. Events arriving during the whole read win over its older snapshot. Permission waits remain activity, and an idle snapshot invents no event timestamp. A seat's declared wait is published while it has an open session beside its state as `declaredWait` and never moves the host's state or event time. The snapshot RPC returns the plugin boot identity after reconciliation; the dashboard input qualifies that boot after a usable registry pass on startup or a later qualifying publication. That attempt is driven by host events or startup. Parent-wake sends separately retain their turn/permission gates: a line goes to a parent that is mid-turn only where the product knows that provider keeps its turn under a steer, and otherwise waits for the turn to end.

A parent hears of a child's turn end only when it concerns it: a leaf seat's counted silent end, another role's silent end, a turn that did not complete or ends on `IDENTITY MISMATCH:`, a declared wait the plugin gives up on, or an end whose host facts are unavailable and that holds no hand-off (`server/parent_line_policy.ts`). A hand-off to anyone, a reply to a waiting sender and every other end give it nothing, and that end's `left-alone` row says `parentLine: "none"`. A line carries the ended turn's own last line of agent text, shortened to 300 characters, and no document; a turn with no text says so, and a refused return still gives the line. A return to the parent suppresses it wherever the row shows the recipient — Codex's input or a Hermes answer that names it — while a row that shows no recipient is only a hand-off. A parent awaiting permission holds the line, and so does one that is in a turn unless the product knows its provider keeps that turn under a steer — the build names no such provider, so in practice a running parent is told when its turn ends, never steered into it and never replaced; the same gate is asked again before each send, so a batch cannot steer into a turn it has just started. Child activity holds the line, while descendant restarts drop the older owed one, including an already claimed deferred one. Each line is sent once, in the order the turns ended, across requeues and a Manager rebind. A leaf agent whose recorded parent is archived or missing gives its line to the current Manager of its master, and an agent outside the product's list is named once in the host log. The tracker is process-local and the source cap is distinct from the settings-reloaded role_message limit.

A Worker, Reviewer, Curator or Consolidator that stops without handing off is sent back to its work instead: after every silent end the plugin waits 60 seconds, then — if the seat is open, unarchived, out of a turn and owing no permission — sends the seat one message naming its role and task, quoting the ended turn's own last line and asking it to go on, or sends its parent the counted line from the third silent end in a row. A turn start inside the wait cancels the send and the end is not counted, except the wake's own send: when that send starts the seat's turn before it resolves and the only boundary is that one still-running start, the end stays counted and its seat-message row is written; a close, an archive, a shutdown or a second start still restores no count and writes no row. A hand-off or a turn begun by another agent's message resets the run. Every other role is never sent back, and its silent end gives the parent the line at once. Any seat that ends its turn with a line starting `WAITING FOR SUBAGENTS:` (its helpers), `WAITING FOR BACKGROUND:` (a process it started, with its process id or log file and expected end) or `WAITING FOR <agent>:` (a role or agent id whose answer it awaits) has declared a wait, and that end is not silent: a declaration alone sends no parent line or silent-end increment. A real handoff gives the parent no line and can reset the silent-end run. A matching declaration in the current work generation can arm one check after the handoff path returns — three minutes for helpers, the declared `check in <N> minutes` (1 to 30, default three) for a background process, the earlier of the two for an end that declared both, which then gets one check about both. The check asks for each helper's status or each process's state and tells the seat to declare again or to go on; it passes the same turn, permission, limit and generation gates as the seat message, and the wait ends at the seat's next end without a declaration, its close or its archive, a harness's own wake being the seat's continuation. A helper or background wait gets at most three checks in a row: a check counts when the turn it opened ends by declaring that wait again, and past the third a declaring end arms no check, sends the seat nothing, writes a `<wait>-wait-capped` row and gives the parent one line marked with the count. The run returns to zero at an undeclared end, a hand-off or a turn begun by a message the plugin did not send, and close, archive and reload clear it. A wait on another agent has no check: the plugin sends the seat nothing and the seat wakes on its next message. A message from the awaited agent ends the wait on it, so a later wait on it needs a new request; at most once per open wait the parent gets one line when the seat has sent that agent nothing, unless the agent is the seat's own child, the seat sent it a `role_message` or non-refused `role_start` in some turn of the wait, or the name is `developer`. The declared-wait signal publishes an open declaration, each awaited agent and any armed check. A successful check consumes its timer. Another declaring end can arm a further check. Dashboard waiting requires an open session and either a wait on another agent or an armed check that is still due or less than 60 seconds past due, with no working seats on that task; a capped wait no longer supplies a check. A seat on ACP gets its own wake sentence; every other seat's message names the helper declaration, and every seat's message names the background declaration. Before hand-off, declared-wait, or silent-end handling, a turn whose last line begins with the case-sensitive prefix `IDENTITY MISMATCH:` cancels any pending seat wake, limit resume, subagent left-alone watcher, or open declared wait, writes an `identity-mismatch` row to `turn-ends.jsonl` without changing the silent-end count, and forwards the verbatim line immediately to the parent via `noteParentLine` without waking the seat. Every message, marked line, identity-mismatch stop, cancelled wait, skipped send, left-alone end, declared wait, ended wait and wait check the current generation emits is offered to the plugin's own `turn-ends.jsonl`, turned over at 2 MiB to one archive, with a failed write named once in `turn-ends.error.json`; an obsolete intake outcome and a generation-boundary send add no row, a sink without `PASEO_HOME` writes nothing. The separate declared-wait signal updates the activity record and clears its wait on close or other wait end. Log writes leave the activity state and event time to the publisher. The plugin's cleanup drops pending and in-flight waits and clears the runs, so a reload starts afresh.

The client also carries the tray channel. `index.client.tsx` keeps supported theme/screen/RPC wiring separate from the pinned DOM adapters under `client/`. The bridge negotiates `pick` and `showing` with the trusted parent: `showing` reports the chat actually displayed, independently of a pending navigation request, and names no agent for missing/load-failed or ambiguous chat identity. Tray chat highlights can copy through the host copy handler and offer a non-modal Add control; only clicking Add posts a pick. Each pick carries the displayed agent, message ID and time from that row's own recorded timeline data. A row without recorded time is refused in place, and unreadable adapter structure produces a named notice rather than invented provenance. The same channel observes the message-box rectangle for an external tray dock — the box's own left and width beside its vertical edge, the pair optional as a unit — and reserves finite tray-height padding in the chat scroll root; missing composer measurement is named, and teardown disconnects every observer, including the class/style watch over the box and its ancestors that re-measures a layout move resizing nothing, and releases the reservation. These pinned DOM/React-property adapters are explicit unsupported host seams; source declarations and local tests do not establish live-host acceptance.

The embedded theme supplies the complete SDK palette to preserve the chat colours across the
host's change in default fills. The plugin's type check requires every palette key.

Closure retains the role identity in the activity file and clears the closed session's active work, waits and permission state. Its next turn can show as working. Archive keeps the ended state through a later close. A closed parent remains a valid recipient, and closure preserves held lines to or about the seat while ending its own deferred work.

## Load-Bearing Files

- `index.client.tsx`: supported contribution wiring and the explicit boundary to unsupported client adapters.
- `client/bridge.ts`: trusted parent control, displayed-chat reporting and negotiated tray channel lifetime.
- `client/pick.ts`: chat highlight offers and exact row provenance, message-box measurements and reserved tray space.

- `index.server.ts`: embed and host-activity RPCs, independent event owners and unload publication.
- `server/host_activity.ts`: bound, boot-qualified host activity and atomic publication.
- `server/role_agents.ts`: typed, stat-generation-cached per-agent fact reader.
- `server/turn_events.ts`: contributed parent-wake handlers, the ended turn's timeline read, host-state reads, log sink and steering sends.
- `server/turn_ended.ts`: stateful pure notification decision, including the leaf self-wake, declared waits' timers and gates, and identity-mismatch parent routing.
- `server/identity_mismatch.ts`: pure `IDENTITY MISMATCH:` line extraction and parent-bound line composition.
- `server/provider_limit_check.ts`: the pending-only early-clear check that shares one limit-file snapshot across deferred resumes and parent flushes.
- `server/background_wait.ts`: the background-wait declaration, its check time and check text, the published wait shape and the seat-message sentences for the declarations.
- `server/agent_wait.ts`: the agent-wait declaration (`WAITING FOR <agent>:`), the check limit and the parent-line marks for a capped wait and an unanswered agent.
- `server/awaited_agents.ts`: whom a declared name stands for on the seat's task, whether the seat asked it, and the one parent line the unrequested wait owes.
- `server/parent_line_policy.ts`: which ends that are not silent still owe the parent its line.
- `server/declared_end.ts`: the declaring end's run of answered checks, its capped and unrequested rows, the parent's marked line and the check.
- `server/declared_wait_state.ts`: the open declaration per seat, its rows, its check delay and the view the host-activity record publishes.
- `server/acp_providers.ts`: the installed host's provider classes read once, the ACP verdict and its written file, and the helper-call drop-outs.
- `server/turn_log.ts`: the plugin's own bounded turn-end log and write-error file.
- `server/turn_ended.test.ts`: host-free schedules and preservation controls.
- `server/turn_events.test.ts`: the contributed adapter under incomplete and complete host listings.
- `server/fixtures/evidence-rows.json`: the five captured host rows, verbatim, for the row-shape tests.



The plugin subscribes once per boot to provider subagent updates, publishes the running counts, reads the limit file at the send-back and the parent gate, and states its host requirement as Paseo >=0.15.0. A pending resume or held parent line is also released early: while either exists, the plugin samples one limit-file snapshot every fifteen seconds and acts on a seat's current `clearedSeats` marker instead of waiting for the recorded deadline.

- Keep embed RPC while wiring turn, permission and archive events to product-owned decisions; asynchronous handler failures are logged.
## Evidence


- The client bridge negotiates display replies while keeping native navigation, selected-screen admission and drawing/failure distinct. [3]



- Read current role/task/report registrations through one replaceable stat-generation cache; absence clears it and malformed content remains visible. [2]


- Host activity is boot-qualified, record-bounded and event-driven. Reconciliation includes background agents, preserves concurrent events and invents no idle event time. [4]





- Parent-wake handlers request steer on admitted sends. A parent already in a turn may take the line immediately only when the product knows its provider preserves that turn. [5]


- The entry registers the complete typed palette and delegates web behavior to the client helpers. [6]

- The displayed chat is observed independently and published only to a dashboard that negotiates showing. [7]
- Trusted parent messages negotiate and control the tray channel, with complete teardown. [8]
- Message time comes from the exact row record; offer activation preserves the highlight and focus. [9]
- Only explicit Add posts a timed pick; unrecorded time and unreadable structure remain named. [10]
- Composer measurement carries the box's own left and width beside its vertical edge, names absence and owns the lifetime of its resize and class/style observers. [11]
- Negotiated tray space is bounded by the frame and released at teardown. [12]

- The client catalog explicitly includes background agents in subscribed and cursor reads. [13]

- Pure `IDENTITY MISMATCH:` line extraction and parent-line composition in `identity_mismatch.ts` are wired in `turn_ended.ts` before handoff, declared-wait, and seat-wake paths. [14]
