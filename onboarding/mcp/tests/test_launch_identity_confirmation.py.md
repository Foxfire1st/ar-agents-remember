# mcp/tests/test_launch_identity_confirmation.py

## Governing Overview

[Tests route overview](overview.md)

## Purpose

Unittest suite verifying launch-time binding confirmation, single retry under the same `requestId`, zero-live-seats refusal, multiple, unreadable, and unbound server discrimination, `/proc`-absent and lazy-harness (`claude`) behavior, held-seat create and open re-confirmation, real `paseo_bridge.mjs` `skipToolServerWait=true`, and unspoofable `role_message` sender-line derivation from `AgentBinding`.

## Code Commentary

- Builds on `PaseoLaunchTestCase` (fast-polling `_LaunchFixture` with `write_server_bindings = False` and synthetic `/proc` helpers `_write_fake_proc`, `_write_binding_file`, `_seed_harness`; `_write_binding_file` also writes a record's `detached` field), `RoleToolsTestCase`, and `AgentCommandScriptTests` (driving the real `paseo_bridge.mjs` script).
- Seven test classes (19 test methods) cover: foreign-binding single retry succeeding, with the retried create carrying the new agent id in the binding variable and in the tool server's `--seat` argument, and double-failure HTTP 502 refusal with zero live seats; missing-registration timeout retry and refusal; immediate refusal under the 5 s window for two bound servers under one harness root, and deadline refusal when two bound servers share `parentPid` with `roots == []`; unbound server allowed versus unreadable server refused under the same harness; `/proc`-absent identity-only confirmation (`ancestrySkippedReason="proc-unavailable"`); lazy `claude` provider skipping Step 2 confirmation in one `agent-create` call; deferred held-seat create-and-confirm on first message with `skipToolServerWait=True` (and legacy pre-created held-seat `open-held` re-confirmation, including external-spawner `open-held` confirmation with `ancestrySkippedReason="external-mcp-spawner"` and retry on a foreign-seat daemon ancestor), single retry when confirmation fails returning the live `recipientAgentId` and `bindingConfirmation`, a retried open of a held seat an earlier build saved naming the plan of that seat's command (`own server` for the plain module, `unknown` with `UNKNOWN_COMMAND_REASON` for a foreign command), skipped confirmation carrying the record and live agent, and double-failure archiving both with zero live seats while refusing `role_message` explicitly as `ok=False, status="refused", refusal="seat-lost"` (validating `RoleMessageResponse`); real bridge skipping `TOOL_SERVER_START_MS` (5000 ms, read from `paseo_bridge.mjs` by `test_paseo_bridge_agents.py`) when `skipToolServerWait=True`; `sender_line`/`role_message` deriving sender strictly from `AgentBinding` despite spoofed message text or ambient env vars; and `TestSkippedAncestorsReceiptDisclosure` verifying `bindingConfirmation.skippedAncestors` serialization (`[{"pid": ..., "reason": "capability-protected"}]`) on attached and detached external-spawner confirmations and `foreign-binding` refusal receipts, and complete omission of `skippedAncestors` on direct-harness receipts when empty.
- Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`; source assertions only, not a live run record.

## Relationships

- **Code under test:** `mcp/src/agents_remember/cli/role_launch_confirmation.py`, `role_deferred_held.py`, `role_held_opening.py`, `paseo_launch.py`, `role_launch_outcome.py`, `role_held_messages.py`, `paseo_role_caller.py`, `paseo_role_tools.py`, `paseo_bridge.mjs`, and `serving/server_bindings.py`.
- **Support:** `paseo_launch_test_support.py`, `paseo_role_tools_test_support.py`, `test_paseo_launch.py`, and `test_paseo_bridge_agents.py`.
- **Dependants:** `test_launch_seat_server_records.py` imports `_LaunchFixture`, `_write_binding_file` and `_write_fake_proc` for its detached-record cases.
- **Catalogs:** `mcp/tests/test-evidence-lanes.toml` and `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- Receipt disclosure tests verify `bindingConfirmation.skippedAncestors` on attached and detached external-spawner confirmations and `foreign-binding` refusal receipts, and omit `skippedAncestors` on direct-harness receipts when empty. [10]
- The skipped wait is checked against the bridge's own `TOOL_SERVER_START_MS`, 5000 ms. [8]

- The retried create carries the new agent id in the binding variable and in the tool server's `--seat` argument. [6]
- The binding-file helper writes the `detached` field. [7]
- Absent `/proc` confirms by identity only (`proc-unavailable`) and lazy `claude` skips Step 2 confirmation in one `agent-create` call. [3]
- Real `paseo_bridge.mjs` skips `TOOL_SERVER_START_MS` when `skipToolServerWait=True`, and `role_message` and `sender_line` derive sender strictly from `AgentBinding`. [5]
- A held seat whose receipt an earlier build saved with the plain module or a foreign command, and no plan, reopens on a retried confirmation, and its receipt then names that command with `plannedServing` `own server`, or `unknown` with `UNKNOWN_COMMAND_REASON`. [9]

- Foreign binding on attempt 1 archives attempt 1 and retries once under the same `requestId` (`:retry-1`); double failure refuses HTTP 502 with zero live seats. [1]
- Missing registration retries once then refuses; duplicate bound servers under one harness root and unreadable servers refuse immediately, sibling servers sharing `parentPid` with `roots == []` refuse at deadline, and unbound servers pass. [2]
- Held seats create and confirm on first message (or re-confirm legacy pre-created seats, including external-spawner `open-held` confirmation and foreign-ancestor retry) with `skipToolServerWait=True`, return live `recipientAgentId` and `bindingConfirmation`, and archive both on double failure while refusing `role_message` explicitly as `seat-lost`. [4]
