# mcp/src/agents_remember/models/role_agents.py

## Governing Overview

[Route overview](overview.md)

## Purpose

Defines typed role-tool calls, results and finite refusal vocabulary.

## Code Commentary

`RoleMessageCall` declares wake text separately from file-only `body` and attachment paths. `RoleMessageResponse` declares `messageFile`, `messageFileSha256`, `messageLength`, `messageLimit`, `successorAgentId` and its listed held/refusal metadata. Declaring every producer-owned field remains the normative strict-contract duty, not a verified universal fact: the held-drain path now propagates the transport disposition through the same helper as a direct delivery, publishes no `turnId`, and this DTO admits the reported replacement value. The declaration alone also does not prove early unfinished-start holding filed a body or a held wait cut/filed its reply. Those composed-path gaps remain Owner/Worker-owned; declared file fields do not certify task acceptance.

RoleStartCall extends canonical selection with required UUID and optional override; result distinguishes launch status and saved execution status. `RoleStartCall` adds `feature_values` for speed choices beside agent/model/effort. `RoleStartResponse` carries launch `choices`, a `warning` and `taskDocumentFiles`; `RoleMessageResponse` carries `reportCollection` for the sender's collected execution reports. RoleMessageCall permits agent ID or exact role references and bounded wait; response distinguishes refusal, delivered/resumed/steered/wait facts and final reply. Public detail/nextAction retain native failure causes without claiming semantic acceptance. The start answer's kept shape names `handoverFilePath` beside `handoverArtifactPath`.


**L184 — the native message answer, not the task state.** `RoleMessageResponse.limitedUntil` carries the reset a held answer names to its sender. It is not the task-state activity carrier: `TaskState.providerLimit` is that one, and the task-state rule reads it there. The obligation this leaf records for this place is stated in the invariant named here; the card's earlier account of this file stands, and this paragraph adds what the change made true.

`ProductMessageReport` records the recipient, review or curation moment, delivery state and applicable file paths, hold ID or problem. `RoleStartResponse.productMessage` carries the report when direct start produces one.

## Held set and message wire states

`RoleStartSetCall` carries one set request UUID and exact leaf references with separate Worker/Reviewer/Curator choices, optional Reviewer first work and replacement IDs. `SeatLaunchOverride` carries speed choices only. Both single starts and set replacement carry explicit interruption permission. `RoleStartStatus` and `RoleMessageStatus` admit `held`: a held seat is reserved on disk without a host turn (creating on first message under deferred held seats, or re-confirming for legacy pre-created held seats), and a held message is product-stored rather than host-accepted. `RoleMessageRefusal` declares `"seat-lost"` so a lost held-seat opening refuses explicitly through the strict wire response model instead of falling through to `held`. `RoleMessageResponse` declares `recipientAgentId` (updated to the live opened agent ID, including after a single BUG-R51 retry) and `bindingConfirmation` alongside waiting IDs/counts, retained terminal lines, and held-seat opening; withdrawal is a distinct input. `RoleStartSetResponse` reports each seat and partial completion without implying task acceptance.

For consolidation leaves (`consolidationList` present), `RoleStartSetCall` accepts optional `consolidator` overrides alongside `reviewer`, and `RoleStartSetResponse` reports the two-seat Consolidator/Reviewer set with no Worker or Curator.

## Current Contract

RoleStartCall carries optional step_up reason beside the existing selection, UUID, overrides and replacement intent; it does not validate a reason sentence itself. RoleStartResponse declares optional stepUp metadata on the strict rich response. The requested reason and the reported application result are distinct. Mode and permission features are still user-owned, the ordinary no-step-up route is unchanged, and this DTO neither counts review failures nor certifies applied host choices. The composed-branch caveats about filed bodies and cut replies remain as recorded; the earlier message-field incompleteness about the held answer no longer applies.


This account is bound to the candidate source, not a claim of a running serving build or a fresh execution/acceptance verdict. Existing historical accounts remain historical.


`RoleStartStatus` adds `'completed'` and `'failed'` for terminal guided-pipeline Curator seats, and `RoleMessageResponse.taken` adds `'acknowledged-pass'` for verified canonical Reviewer memory PASS notices.

## Evidence



- Reason admission, threshold and differing-harness/model inheritance boundary. [9]

- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [10]
- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [11]

- Frozen implementation of RoleStartCall supporting the stated file behavior. [1]

- Current `RoleMessageCall` and `RoleMessageRefusal` declare body/attachment inputs, waiting-message withdrawal, and the 14 refusal literals including `"seat-lost"`; declarations do not prove every composed branch files payloads. [2]
- Frozen implementation of RoleStartResponse supporting the stated file behavior. [3]

- Current response DTO declares its listed message/held fields (including `recipientAgentId` and `bindingConfirmation`), admits the reported replacement value, and carries no `turnId` on either delivery path; source declarations are not universal completeness evidence. [4]




## MIK-R95 Preparation Answer Model

`RoleEnvironmentPreparation` declares the shared start's observed outcome: `enclosure` is `created`, `found` or `not-applicable`, and `workspace` is optional `created`, `found` or `opened` — `opened` deliberately names no host-reported creation outcome. `RoleStartResponse` carries the `preparation` block and an optional `preparationStatus`. The optional `briefsProblem` field carries the deferred file-brief advisory.

## Investigator scope and request identity

The public message refusal vocabulary includes investigator-capacity. This names a completed selected-task recipient’s unavailable slot before native delivery or resume; it adds no message-owned queue or start authority.



- `RoleMessageRefusal` includes `investigator-capacity` and `seat-lost` within its finite literal set. [5]



## Current second-server observation

RoleStartResponse declares `secondCopyLoaded: bool = False`. It records whether this
launch also carries the product's other server; unsupported one-launch exclusion keeps
the server-choice sentence in the brief. This response declaration is not host-actual
ambient exclusion/evidence5 or a first-real-agent invocation proof. The recorded D200
host-rule-six/evidence5 disposition assigns host-actual work to L132; no first-real-agent
obligation remains with L112. L112's source/input projection and supplied response/receipt
facts do not establish host consumption or exclusion. Existing F07/CODE history and
UUID/selection/refusal/messaging/wait/preparation and
requested-versus-observed semantics remain unchanged.

## Current model evidence

- Current source section contains excerpt `class RoleStartResponse(ToolResponse):`; DTO/control ownership is not execution acceptance. [6]
- Current source section contains excerpt `def harness_carries_one_server(harness_id: str `; DTO/control ownership is not execution acceptance. [7]

## The free agent's wire fields

`RoleStartCall` carries `caller_harness`, the client name the transport reported, so a model-only free-agent choice can be bound to the provider that chat runs. `RoleEnvironmentPreparation` declares `firstRun`, the report a cold start established before the seat existed: the producer emitted it and the model did not declare it, so the report was lost at the validating boundary. `RoleStartResponse` declares `dashboardAddress`, `dashboardAddressDetail`, `chatAddress` and `chatAddressDetail`, which the start answer emits and a strict response model would otherwise drop.

- The start call, which carries the caller's own harness name. [12]
- The strict environment preparation block declares the optional `briefsProblem` advisory and `firstRun` report. [13]

- The start answer, which declares the seat's continuation. [14]




- Completed typed rounds supply the worker and curator counts. Incomplete history is reported, and a record-only correction revises its existing round. [8]




- The role start response declares the product notice report and its delivery states. [17]
