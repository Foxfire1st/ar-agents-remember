# mcp/src/agents_remember/cli/paseo_role_tools.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Implements single-role starts, the Manager-owned leaf-set start and receipt-bound role messaging over the public launch/runtime owners.

## Code Commentary

Caller binding decides may-start pairs and sprint/master containment. Starts call launcher dispatch with native parent, and only starter or dashboard may replay a stored request. Recipients resolve through current-line receipts. Self-addresses, ambiguous live-agent selections and cut taskless candidate sets refuse; a leaf seat with two live agents is ambiguous too. An unfinished start, permission prompt or unwritable running turn instead holds a message in the recipient workspace when its receipt locates that store. Native message delivery/resume/wait results keep explicit refusal and uncertain-delivery shapes; no second hosted AR seat is created here.

Closed-recipient resume calls `role_activity.resume_role_agent` with the saved receipt, publishing its identity before native resume. `_started` only builds the start answer and publishes no role facts. The launch-receipt owner publishes before launch/replay. Best-effort publication does not imply host consumption, delivery or task acceptance.

On ordinary resolved-recipient deliveries, `send_role_message` carries the resolved recipient's role for the
river (`_carry_resolved_target_role`): the MCP tool wrapper (`mcp/tools/role_agents.py:43-60`) may start exact-ID context without a role, so the durable receipt's recorded role is set on
the context variable the completed event reads — except when a guided-pipeline or unresolved-start branch returns earlier (`:233-245`) before attribution and report collection. Nothing is guessed — with no role on
receipt or call the event stays literal.


This module builds the tool answer a limited recipient's message returns; reserved deferred held seats bypass the pre-open provider-limit hold because they have no host agent or usage report yet, while post-open messages are held normally through `_hold_for_seat`, which calls `held_reset_delivery.hold_at_receipt` inside `open_held_store(ref)` so any known reset timestamp is published to `HeldResetIndex` before the store file is committed.

## Refusal-remedy account — local and shared recovery owners

Four `nextAction` remedies that still leave the message transportable (`_archived`, `_resume` scope-changed, `_resume` cannot-resume, `_undelivered`) name the parent with `role_message` on `agents-remember-task` first and the own chat only for an agent without one. The no-runtime and host-unreachable remedies keep their own-chat advice, while unavailable-recipient delivery uses the held-store owner rather than asking the sender to repeat a message that was taken as held.

## Leaf sets and held-message admission

Only the leaf’s owning Manager may call `start_leaf_set`; the ordinary caller may-start matrix still guards each seat. `dispatch_leaf_set` prepares Worker, Reviewer and Curator as siblings, opens Worker immediately and reserves Reviewer/Curator as deferred held seats (`hostAgentExists: false`, no host agent created until first message) unless reviewer work is carried. A repeat retains the deterministic per-seat request identities. Single-role starts retain their ordinary opening, with explicit authorized replacement for an occupied leaf seat.

`send_role_message` does not let a new message overtake waiting work. A held answer names its reason, waiting ID and sender/total counts, rather than claiming acceptance by the host. `withdraw_held_message_id` withdraws only the sender’s uncommitted waiting message; a live delivery claim refuses withdrawal. Archived-recipient answers still expose the sender’s retained terminal outcomes. The host permission guard remains: holding never answers the prompt.

## Current role-message facade and recovery owner

`role_message_limit` reloads effective settings and `send_role_message` applies the shared text refusal. Only after recipient resolution succeeds does the ordinary prologue collect reports, locate the recipient, file the message and dispatch locally. An unfinished-start resolution instead returns through `_hold_for_unresolved` before report collection and `_file_message`; its `_MessageSend` has no filed identity, so this branch does not establish a retained body/attachment file or file/hash wake pointer. That implementation gap does not weaken the normative filing obligation.

`_deliver_or_hold` preserves held-message ordering, holding behind any open `heldStoreMigration` (`has_pending_migration(located[1])`) as well as existing waiting rows. Its unheld branch enters facade-local `_deliver`, admits Investigator capacity before native send/resume, waits outside the lock and invokes the imported long-reply helper only when `filed` exists. `_hold_for_seat` delegates post-drain answer construction (`_MessageSend`, `answer_post_drain_hold`, `held_then_delivered`, `name_replacement`, `held_readback`, `held_refusal`) to `cli/role_held_answers.py` (where `held_then_delivered` merges `wait_for_turn` directly without `_file_long_reply`, so a successful held drain does not establish the ordinary character-cut/full-reply-file guarantee). `_refusal_answer` attaches `held_readback` for `"seat-lost"` as well as `"recipient-archived"` and `"recipient-not-found"`; `_refusal_receipt_path` looks up recorded `recipientAgentId` via `_receipt_path_by_agent_id` and returns `None` whenever `call.agent_id` is supplied without `recipientAgentId` so non-UUID or self-send refusals never fall back to `call.role`. The local capacity refusal is caught by the prologue and retains the filed refusal record; `role_message_delivery` holds no private delivery dispatcher to contrast it with. These are source-attribution limits for Owner/Worker disposition, not a new runtime result, waiver or CODE repair. Body/attachments travel as a file/hash line only on branches whose filed identity exists.

`role_message_delivery` is the selected shared library for file preparation/storage, links, text refusal, successor naming and long-reply filing; its remaining recipient-resolution helpers are not this public call path. The prologue's shared archived answer can name a known live successor, while local resume/refusal constructors preserve their own explicit recovery boundaries. No-runtime/host-unreachable advice, actual-parent-ID questions and ordinary role/task returns remain separate; no remedy unarchives an old agent.

Caller binding, recipient resolution and role starts live in `paseo_role_caller.py`, `paseo_role_recipients.py` and `paseo_role_start.py`, which this message facade imports.

## Hold-versus-send decision and the delivery answers

Before a native send, `_deliver` reads the host's own activity record through `agent_in_turn`. When that record says the recipient is in a turn the message is not sent: the refusal is `recipient-busy` with `holdReason` `recipient-in-turn`, and the caller holds it under the held-store owner. The bridge makes the second read at the moment of the send and answers `busy` for any provider it does not know to take a steer, so every such message is held rather than sent into the turn.

A delivery that carried held messages answers `ok` with `status` `accepted`, carries no `turnId`, and when the delivery opened a held seat applies `role_deferred_held.opened_held_seat_answer` (via `cli/role_held_answers.py`) so `recipientAgentId` names the live opened agent ID (including after a single BUG-R51 retry) and `bindingConfirmation` is propagated onto `RoleMessageResponse`; the turn id stays available to a caller that waits. A send the host did not answer is held with `host-unreachable` and the answer says the message is held, not lost. `role_held_answers.name_replacement` (aliased locally as `_name_replacement`) reports a replaced running turn on both answer paths: `taken` is `replaced` and the warning states plainly that the runtime replaced the recipient's turn to take the message, and that the turn did not continue because it was cancelled.

## Feature passthrough, choice metadata and message-time collection

`_agent_override` passes speed `featureValues` through even without an agent/model/effort override, and refuses a model or effort without its agent except for a Bootstrap model/effort-only choice, whose provider comes from the caller’s harness; an explicit agent is preserved. The start answer carries launch-choice metadata, task-document files and any warning beside preparation. On ordinary resolved-recipient deliveries (after the early guided-pipeline and unresolved-start branches at `:233-245`), `send_role_message` collects the sender's own execution reports before delivery when its receipt matches the bound agent; a collection failure is recorded and returned alongside the delivered message rather than blocking it.

## Grant-backed leaf preparation and revival

Message-time leaf resume uses the same call-time grant-aware scope verifier as dashboard Revive before native resume. The saved canonical leaf and master series contract must equal the current granted pair; an ordinary leaf retains its enclosure comparison. Receipt evidence never replaces the live grant. Recipient identity, parent-first remedies, uncertain delivery, report collection and role containment remain separate contracts.

## Current Contract — Scoped Launch And Settings Changes

_start_role carries call.step_up into the typed RoleDispatchRequest beside unchanged selection, override, replacement and chat-start facts. It does not manufacture a settings alternative or bypass the caller/start matrix.

_started delegates receipt-based answer projection to role_start_answer.started_answer. Running/held/unknown/refused meanings and report paths remain receipt-derived; the extracted answer adds observed step-up disclosure and conditional same-request recovery advice for an empty retryable successor. Plugin role-facts publication is not an answer-side effect: the receipt-aware launch/resume owners publish before their host call, best effort and separately from host execution.

The role-message facade, native held ordering, recipient identity, parent containment, scope-sensitive revival and report collection are unchanged by this extraction. This module is not an independent review or task-acceptance owner.


`send_role_message` accepts an optional caller-supplied `message_id: str | None = None` (propagated through `_MessageParties`, `_MessageSend.stable_message_id`, `_hold_for_unresolved`, and `_hold_for_seat`'s `attempted_message_id or send.stable_message_id` so deterministic delivery IDs survive filing and held-store admission) and invokes `_maybe_handle_pipeline_message` before unfinished-start holds, pre-flighting held guided-pipeline Curator wakes with `cli/pipeline/intake.py::preflight_held_pipeline_intake` and routing non-held pipeline messages to `handle_pipeline_role_message`. Guided-pipeline receipt updates in `_collect_own_reports` (merging only report-collection fields via `_persist_guided_report_collection`), `_record_held_lines`, and `_note_waiting` route through `PipelineSeatStore.transition`. `_deliver_or_hold` skips Paseo provider-limit holds for guided-pipeline seats, and `_answer_finished_hold` turns `outcome == 'open-failed'` into a `host-unreachable` refusal.

## Evidence




- The start path validates the dispatch request, checks the caller’s authority and sends it through the shared endpoint. [2]



- Implementation of `_resolve_recipient` supporting receipt-bound recipient resolution and fail-closed agreement checks. [3]
- Checks foreign IDs, contradicting `agent_id`/`role` pairs, missing addresses, and self-addresses are refused. [6]

- Checks live taskless-role ambiguity reports IDs and sends no message. [7]

- Exceeding 24 reads refuses and discloses list cut rather than selecting newest agent. [8]

## Preparation Answer

A `RolePreparationError` cause is projected into the `launch-refused` answer with its exact owner status, detail and next action, and `preparationStatus`; a successful answer carries the receipt's `preparation` block and appends `_projects_preparation_note`, which states that a masterless Projects workspace was opened and that the host reports no creation outcome. Nothing infers the outcome from timing or a pre-call list.
## Host remedy texts

The role-start host remedies name the install step where the host is not installed and the one start where it is down, so an agent started by a dashboard without a reachable host is told the same thing the dashboard line says.

- The host-unreachable remedy that names the install step and the one start. [9]


## Investigator scope and request identity

Architect, Orchestrator and Manager may start Investigator only within their admitted Projects/sprint/master containment; Investigator, Worker, Reviewer and Curator start no role. A role-addressed selected Investigator is resolved against the complete open request set, with exact IDs in an ambiguity refusal. A message that would start a new turn on a completed selected-task Investigator enters the shared selection capacity owner before send/resume; steering an already open execution keeps its slot. Host wait remains outside that short admission operation.


- A message that would start a turn on a selected-task Investigator passes the shared selection capacity owner (`investigator_message_capacity`) before native send/resume, and a full selection refuses with `investigator-capacity`. [10]


## Refreshed current evidence


- Frozen implementation of start_rule_violation supporting the stated file behavior. [1]



## Refreshed current evidence



- Checks every caller/target pair in the role-start matrix against the exact allowed table. [4]




- Checks the caller’s own sprint or master containment for role starts. [5]



## Supported successor's operative seams


- After ordinary recipient resolution succeeds, the prologue constructs the filed identity from shared attachment/link/store primitives before that resolved-recipient delivery; unfinished-start holding returns through _hold_for_unresolved before _file_message and has no filed identity.


- Unheld native dispatch owns capacity/send/resume and invokes shared long-reply filing after its wait. [13]




- Upstream held-message ordering (`_deliver_or_hold`, `_hold_for_seat`, `_refusal_answer`) holds behind pending store migrations, bypasses pre-open provider-limit holds for deferred held seats, delegates post-drain responses to `role_held_answers.answer_post_drain_hold`, and attaches readback on `seat-lost`. [14]

- The public message call uses the imported recipient-resolution owner, report collection, prologue filing and held/native dispatch. Leaf revival compares current grant-sensitive canonical task/contract scope before bridge use.




- Typed public start conversion includes stepUp. [15]




- The extracted answer owner derives second-copy status from the applied task-server flag and recorded exclusion. [16]




- Readback, provenance and retry advice are extracted without changing receipt identity. [17]


- Prepared launch and receipt-aware resume publish role facts before their host call. The answer builder projects the saved receipt. Best-effort publication establishes no plug-in consumption. [18]

## The caller's own harness and the override rule

`_start_role` carries `callerHarness` into the dispatch request, so the transport's own report about its client reaches the launch instead of being reconstructed from a settings path. `_agent_override` delegates to `cli.role_agent_override.agent_override`, and before the dispatch endpoint runs, `_start_role` validates a bound free-agent override through `bound_to_caller_harness` with the caller-harness binding — on an already configured host, a model the bound provider does not offer is refused under the binding’s own sentence before preparation. At a cold root, provider binding and model validation occur after first-run preparation, whose report retains the effects already made. Every other role keeps the refusal a model given without its agent already gets.

- The start path's own override rule, now owned by the caller-harness module. [19]

- The extracted answer owner derives second-copy status from the applied task-server flag and recorded exclusion. [16]



- The start carries the client harness; configured-host choices are checked before dispatch, while a cold root defers binding and validation until after preparation. [20]
