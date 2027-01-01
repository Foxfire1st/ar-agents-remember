# dashboard/src/cockpit/role-launcher/RoleLauncher.tsx

## Governing Overview

[Route overview](../../overview.md)

## Purpose

The extracted role launcher: one row of controls that fills or accepts a selection, reports preparation progress and one failure line, and dispatches a start.

## Code Commentary

`RoleLauncher` follows TaskEntry children for its reference options, without reconstructing document/series joins, and composes extracted [`LauncherDocumentFields`](LauncherDocumentFields.tsx.md), override fields, [`RoleLaunchFeatures`](../RoleLaunchFeatures.tsx.md), and the action bar (keeping `RoleLauncher.tsx` compact at 819 lines). roleLauncherDisplay owns pure chosen/default labels, roleLauncherReadiness owns readiness predicates, and useLauncherSelectionRepair owns seeded document repair. Catalog arrivals preserve explicit agent, model, effort and mode overrides. The local field components render accessible selectors without visible titles, information chips and action buttons from the admitted selection and options. Selectors use `launcherSelect` from `grammar/viewTabLook`; chips and buttons take their look from the same shared tab definition. Start uses the selected-tab look and Refresh the unselected look. Role, agent, model, effort and selectable-feature hovers retain their complete chosen-or-default label, purpose and applicable default provenance. A document selector whose reference matches a selected option retains its complete document label, purpose and canonical identity in hover. When no option matches (`optionIndex` is empty), its hover names only the purpose — Sprint, Master or Task — not the visible empty placeholder or a document identity. Long selected values may ellipsize, but their recovered hover text does not.

Extra controls or narrower space wrap by whole controls, without an overflow menu; the strip is not an unconditional fixed-height or wide-nowrap container. Free-form reply prose is absent so reply length cannot grow it, while `RoleExecutionStatus` renders a single actionable failure line (including unknown/failed guided-pipeline `stopReason`/detail) or, when no failure exists, a single compact status notice (advisory warning, active guided-pipeline progress, or `catalogWarning`) before fallback. During preparation, the Start label carries the shared progress phase. The [mode selector](ModeOverrideSelect.tsx.md) sits beside the agent, model and effort controls. Optional Instructions and permission-bearing features use chips. Selectable features share the row’s selector. Service-tier disclosure keeps its test id as a shared chip; while the selected execution is stepped up, its Base label and hover explicitly deny that it is the applied tier.

The Chats pane and document rail share this extracted owner. Bootstrap is the first role offered. Its row hides Sprint, Master and Task selectors and starts with no document. A Bootstrap options answer that carried `coldStart` publishes the one host-install step, and the row keeps it while the host is installed and the real catalog is read; once the catalog arrives the ordinary controls return. A retry is offered once, and a failure that persists is reported in the single failure line. Bound callers hide references already determined by their selection and retain uncertainty/retry identity. Ordinary singleton and Projects bound rows prohibit a second open-request start; selected sprint/master Investigator rows retain their backend-admitted per-request exception. Choice ordering and start/options payloads retain their existing owners. The row renders feature controls for the resolved shown model. The shown model stays selectable and carries the pending indicator while its features are being discovered. A selected bound seat with status `held` is labeled “(held)” and counts as a live occupant, disabling another ordinary bound Start. That state extension does not change the shared visual authority or add execution prose. Explicit model and effort changes retain feature values and mode. An agent change clears earlier mode, model, effort and feature overrides. Readiness uses known agent, model, effort and service-tier offers and reports a mismatch. Unknown catalog parts can preserve configured values for a host attempt. The host judges mode applicability. No second workspace list, report navigation or execution-prose surface is introduced.

## Current Contract

The shared `roleLauncherGrid` composes the launcher. Its action row shows one configured Step up control and shared receipt-derived StepUpStatus beside Start/Retry/Revive/Result/Refresh. Step up is disabled for incomplete selection, unavailable options, busy/loading state or an offered retry. Ordinary Start still uses its existing readiness/occupancy guard. A current step-up receipt makes the base mode, instructions, features and service tier explicit Base previews. StepUpStatus shows the reported mode when the receipt records an observation. The failure component receives showStepUp=false to avoid duplicate status. Existing whole-control wrapping is retained; no unconditional single-visual-line promise follows from these additions.

The document fields admit a master that no sprint commands. The Sprint field's empty choice reads “No sprint”; the Master field shows for every master-naming role once its content is served and lists the masters the served tree places outside every sprint while no sprint is chosen; the Task field then follows the chosen master. A manager, worker, reviewer or curator start is complete without a sprint, while the Orchestrator still requires its sprint before Start.


This account is bound to the candidate source, not a claim of a running serving build or a fresh execution/acceptance verdict. Existing historical accounts remain historical.


For `curator-pipeline`, the model `<option>` exposes `unavailableReason` as its tooltip title, the agent/defaults tooltips include `settingsPath`, the Start button uses `startButtonTitle` (explaining held reservation, occupied terminal seat, or settings refusal), and `LauncherActionBar` forwards `catalogDiscovery?.warning` to `RoleExecutionStatus`.

## Evidence

- Preparation is carried by the Start label rather than an extra ordinary status line.

## Investigator scope and request identity

Ordinary singleton and Projects bound rows still adopt an open request and disable a second start. Selected sprint/master Investigator rows may start another per-request execution under backend capacity admission; existing uncertainty still preserves the exact request for Retry. The exception changes receipt cardinality without adding controls, execution prose, report navigation or primary-chat replacement.

- Readiness retains ordinary singleton gating and the request-scoped exception. [5]

## Refreshed current evidence

- The shared composition wires field sections, seeded document repair, catalog provenance and the action bar; no catalog override-pruning effect remains.

- The shared launcher retains the reasoned StepUp/base-preview composition, runs seeded document repair only, and adds catalog provenance without pruning configured overrides.

- Retired at the fifth freeze d59c3493: dashboard/src/cockpit/role-launcher/RoleLauncher.tsx:1142-1183 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 6a8b5b78bbc182bfdcef9e6120de94290e1710bb. Retired means the anchor no longer stands, not that the cited subject was deleted.

- Completed typed rounds supply the worker and curator counts. Incomplete history is reported, and a record-only correction revises its existing round. [11]

- The backend checks the explicit reason and the configured failed-review threshold. A step-up reads mode from its own settings row, falls back to spawnHarness when stepping up from curator-pipeline without inheriting pipeline fields, and otherwise follows the same-harness and model inheritance rule. [12]

- The final Start guard joins backend startability, preparation and bound-seat occupancy. [1]
- Reference fields follow the role and whether the row is bound to a document through extracted `LauncherDocumentFields`. [2]
- The Start label carries preparation progress. The action bar shows failure and step-up status separately, and the step-up chip uses the receipt’s observed mode when present. [3]
- The visual grid keeps whole-control wrapping. [6]
- The complete selected document label and identity survive truncation in hover; an empty or unmatched document selector instead names only its purpose. [7]
- The override row carries the shown model’s feature controls beside mode and shared failure presentation. [8]
- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [9]
