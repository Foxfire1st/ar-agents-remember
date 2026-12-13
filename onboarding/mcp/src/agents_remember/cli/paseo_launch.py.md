# mcp/src/agents_remember/cli/paseo_launch.py

## Current operative account — MIK-R112

The native task-server environment carries the host AR_PLAYWRIGHT value when present so the seat uses the host browser module; absence does not invent another installation or browser value.

`StartingAgent` also carries the starter's canonical sprint/master/task references beside its native id, role and subject. Handover preparation uses those references to publish a role-addressed return route that survives parent replacement; they are not caller-supplied launch-mode authority or evidence that a host consumed a launch setting.

- Saved calls carry serverExclusion alongside agent/workspace.
- A held `RoleLaunch` retains all resolved creation choices but omits `agent.prompt`; its compiled opening handover remains in the receipt for the first addressed work. An ordinary launch keeps `agent.prompt` in the saved call; for eager providers with a task tool server, `run_launch_call` creates the seat prompt-free first, confirms its bound server, and then sends the prompt with `skipToolServerWait=True`. This is product-held state, not a rewrite of the host’s idle state.
- `LaunchExecutionPolicy` (`mode` `"create"` or `"open-held"`, plus optional `on_retry_agent` callback) configures `run_launch_call` after `before_create` and `role_launch_progress.starting()`: it delegates agent creation and held-seat opening to `role_launch_confirmation.execute_confirmed_launch`, and `LaunchOutcome` carries optional `binding_confirmation` and `effective_launch_call` fields when binding confirmation or a single retry ran.
- `LAUNCH_IDEMPOTENCY_PREFIX` (`"ar-role-launch:"`) and `FIRST_MESSAGE_SUFFIX` (`":first-message"`) anchor Paseo's opening-message ID derivation (`opening_first_message_id`, citing pinned `@getpaseo/server` / `@getpaseo/client` `0.17.4` and `cli/paseo_bridge.mjs` under `INV-0TCWT9`), and `adopted_execution` reads `agent-get` (with `workspace-open` fallback) to build complete host-owned `execution` (`kind="paseo-agent"`, `serverId`, `workspaceId`, `agentId`) and `applied` choice facts for crash-adopted seats.
- agent_create_input removes only agents-remember from an eligible supplied MCP map and forwards the provider options already saved in the agent definition. The internal serverExclusion record is not a host payload key. build_launch_call writes the supported Claude providerOptions.disallowedTools rule beside the host's existing deny rules.
- serviceTier is projected into featureValues.service_tier.
- Saved native Antigravity Retry uses a bridge-only existing-agent marker. The bridge can reconcile the exact recorded agent. A known absence returns the ACP-directed refusal before creation. The marker does not go to Paseo.

For a provider that accepts MCP definitions, role creation attaches the seat's task-server definition, a forwarder bound to the seat, and asks the shared seat policy for that provider's startup grant.

Every such provider gets one definition from `tool_server_definition`: this build's seat forwarder. Its command is the interpreter that runs the launch, run isolated (`-I -S`, so it reads no `PYTHON*` variable, no site packages and nothing from the agent's folder), on `<package>/mcp/seat/forwarder.py` (`forwarder_file`) with `--seat <agentId>` and `--config <settings file>`. The forwarder joins each thread of the seat to the seat's one tool server and starts that server when the seat has none. The server's socket is named from the seat id, the settings file and the build identity, so two seats never share a server. The definition's environment, with `PYTHONPATH` always set and the carried variables and binding, is for the server the forwarder starts.

The receipt's `toolServer` record (`applied_to_agent`) names in `plannedServing` the plan of the command the call applies, read by `planned_serving`, and writes `plannedServingReason` (`UNKNOWN_COMMAND_REASON`) beside `unknown`. A provider that takes no tool server gets `applied: false` and no plan. A held seat that an earlier build queued opens with that build's command; when its opening retries, `apply_held_open_confirmation` rewrites the receipt from the call it opened with, so the receipt names the plan of that command. That is the plan, written before any thread has run; how each thread is served is read from its `server_info`, and a fallback's reason also from the seat-serving record. `planned_serving(command)` reads the plan from a recorded command alone: this product's forwarder file means `seat server`, the plain `-m agents_remember.mcp` module of an earlier definition means `own server`, and any other command is `unknown`. Codex gets the ordered tool allowlist of the seat's role on that server, the same list the task server advertises for that binding. Claude gets `server_info` for the session. The creation receipt's retained `assignmentReadGrant` field records the MCP preapprovals in the stored create call and describes their lifetime.

## Recovery note bound

`recovery_note` composes the role, the task references and one `Assignment file: <locator> (SHA-256 <digest>).` line. The path it names is the launch's absolute bounded locator — the product-owned directory alias of the report folder — so the note's length does not grow with the folder the hand-over lives in. Both the reference-fitting budget and the `RECOVERY_NOTE_LIMIT` (600 characters) check use `_measured(text, _home_part(locator))`, which counts the locator's `Path.home()` prefix as one character (as if spelled `~`) while any locator outside `Path.home()` counts whole; the written note still names the absolute locator and SHA-256 byte for byte. Task references are shortened, least specific first, before the measured note would cross 600 characters; the locator and the digest stay whole. A note that still cannot fit by that measure is refused before the agent starts, and the refusal names the task references and the locator as the cause while stating that the home folder is counted as one and the folder is not the cause.

### Source and authority bounds

- The recovery note keeps its complete absolute locator and digest within the 600-character bound measured with the locator's home-folder prefix counted as one character. [11]

- The launch record keeps server-exclusion metadata. The outbound agent payload applies it and marks saved native Antigravity calls existing-only. [12]

Source inspection supplies no new test, native-host, whole-build, landing or memory acceptance. Retained internal services and historical fixtures do not re-advertise deleted MCP tools. Numbered references retain historical custody and may include disclosed inherited stale targets; currentness or proof truth is not inferred from them.

build_launch_call merges the saved featureValues with service_tier and keeps the other keys. The launch applies Claude disallowed-tools options; `secondCopyLoaded` is derived from the applied record. Codex, Hermes/ACP and Pi remain exception cases with the second copy reported as loaded.

## Historical launch and producer accounts

<details>
<summary>Retained launch accounts and producer history</summary>

## Governing Overview

[Route overview](../../../overview.md)

## Purpose

Builds the exact saved native workspace/agent launch call and classifies its result.

## Code Commentary

RoleLaunch carries minted identity, canonical selection, actual folder/workspace and selected provider options. tool_server_definition uses this interpreter/source/settings and exact binding; recovery_note retains artifact path/digest within its bound. The saved call keeps first message as JSON data and native parent/mode/feature inputs: model, effort, mode and feature values go to the runtime at creation. A reply is accepted only for the minted agent and expected server/workspace; unconfirmed replies remain retryable rather than reminting.

**L184 — NEW-R192-EXTRA-ARGS.** The launch is where a plan becomes provider options, so the separation between taken and noted arguments is realized here. The obligation this leaf records for this place is stated in the invariant named here; the card's earlier account of this file stands, and this paragraph adds what the change made true.

## Creation inputs and read grant

`build_launch_call` writes `modeId` and `featureValues` into the agent creation payload so a first edit cannot race them. `_created_outcome` applies observed `mode`/`modeId` and feature values from the created agent beside model/effort/tier, and `applied_to_agent` reports the grant as `assignmentReadGrant` with its exact preapprovals.

## Prepared-start closing mark (MIK-R76)

`run_launch_call` calls the admitted leaf before-create check between workspace opening and the
unchanged agent-create RPC. When the leaf's closing mark is present, an unentered prepared start
creates no agent and is refused; an already-entered create is not waited for, and its returned agent
is archived and refused when the response returns. Ordinary launches without a mark are unchanged.

## Evidence

- Frozen implementation of tool_server_definition supporting the stated file behavior. [1]

- The runtime opens the saved workspace, checks the leaf closing boundary, submits the saved agent call and classifies the reply. [3]
- Checks interpreter, isolated forwarder invocation with the seat id, source path variable, selected settings and single canonical server definition. [6]

- Checks interpreter, -P module invocation, source, selected settings and single canonical server definition. [6]
- Starts generated stdio server and checks serving build package root and binding from selected source. [7]



- Checks emitted binding and explicitly empty absent references and seat identities before round-trip. [8]


## MIK-R95 Preparation Outcome And Phase

The launch outcome carries `workspace_preparation` (`created`, `found` or `opened`) taken from the public open result, and `role_launch_progress.starting()` moves the one working notice to the starting phase once the workspace call returns. Task placement therefore reports a real created/found outcome, while a Projects open reports `opened` and no invented creation outcome.

</details>

- The task server receives the host AR_PLAYWRIGHT value when present so it can use the host browser module. [9]

- The definition runs this build's forwarder isolated with the seat id and the settings file, and keeps the source path variable, carried variables and binding in its environment. [14]
- A receipt's applied tool server names the plan that `planned_serving` reads from the applied command, with `UNKNOWN_COMMAND_REASON` beside `unknown`, beside the command and environment; a provider without a tool server gets `applied: false` and no plan. [15]
- A held seat's opening that retries rewrites its receipt through `applied_to_agent` from the call it opened with. [19]
- `planned_serving` maps this product's forwarder file to `seat server`, the plain module to `own server` and every other command to `unknown`. [16]
- The seat server's socket is named from the socket folder, the seat, the settings file and the loaded build identity. [17]
- A launch's tool-server definition starts one server for two threads of the seat, which answers as `seat server` with the launch's binding. [18]

- The runtime opens the saved workspace, checks the leaf closing boundary, submits the saved agent call and classifies the reply. [3]
- The launch record keeps server-exclusion metadata. The outbound agent payload applies it and marks saved native Antigravity calls existing-only. [12]

- `build_launch_call` preserves the selected provider, session choices, seat binding, `LAUNCH_IDEMPOTENCY_PREFIX` idempotency key, and first-message state for creation. [2]
- The repeatable call binds the selected provider, session choices, workspace, configured tool-server identity, and deterministic `LAUNCH_IDEMPOTENCY_PREFIX` idempotency key. [10]
- `LaunchOutcome`, `LaunchExecutionPolicy`, `run_launch_call`, `opening_first_message_id`, and `adopted_execution` own confirmed launch delegation, pinned Paseo 0.17.4 `:first-message` ID derivation, and crash-adopted host execution reconstruction. [13]
