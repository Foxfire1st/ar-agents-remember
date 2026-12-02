# mcp/tests/test_launch_seat_server_records.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Proves which server binding records a launch confirmation rests on when a seat is served by a forwarder and a detached seat server, and proves harness-agnostic external-spawner launch confirmation when a seat-neutral external daemon spawns forwarders outside the harness subtree. The seat server writes a binding record marked `detached`, whose parent is not the harness. The forwarder writes its own attached record with the harness—or external daemon—as its parent. A launch confirms on the forwarder's record, with harness roots, via an external spawner, without harness roots, and without `/proc`. A detached record neither confirms a seat nor counts against one. A retried launch names its new agent id in the forwarder's `--seat` argument.

## Code Commentary

`TestSeatServerRecords` extends `_LaunchFixture` from `test_launch_identity_confirmation.py` and writes synthetic records with `_write_binding_file` and a synthetic `/proc` tree with `_write_fake_proc`. `_live_pids` starts real sleeping child processes, one for each record of a case, because a binding record is read only while its process lives; a confirmation that rests on the wrong record therefore names the wrong process.

- **The retried seat flag.** `_retry_launch_call` rewrites the agent id, the binding variable and the forwarder's seat argument in both spellings, `--seat <id>` and `--seat=<id>`, and leaves the original call unchanged.
- **Under harness roots.** The synthetic `/proc` holds a harness process and the forwarder it started, and `harness_root_pids` finds the harness. The seat server's detached record alone leaves the seat waiting (`binding-not-registered`). Another seat's detached record under the same root changes nothing. The forwarder's attached record confirms the seat on the forwarder's process with ancestry checked. Another seat's forwarder under the same harness refuses with `multiple-bound-servers` and names the foreign agent; without the seat's own record the refusal is `foreign-binding`; an unreadable forwarder record refuses with `unreadable-binding` and its reason.
- **Without harness roots.** With no harness root found, two seats' detached servers under one `systemd --user` subreaper leave the seat waiting with `ancestry_skipped_reason` `harness-root-not-found`. The forwarder's record confirms the seat, and another seat's detached server under the harness parent is not a sibling. Another seat's forwarder under the same parent refuses with `multiple-bound-servers`.
- **Without `/proc`.** With `PROC_ROOT` pointing at a missing folder, the detached record alone leaves the seat waiting with `proc-unavailable`, and the forwarder's record confirms it without an ancestry check.
- **External-spawner confirmation (`TestExternalSpawnerConfirmation`, 6 methods).** Proves single and two concurrent seats confirm immediately (`ancestry_checked=False`, `ancestry_skipped_reason="external-mcp-spawner"`) under a shared seat-neutral external daemon while detached records alone still stay pending; `>= 2` live attached matching records refuse immediately with `multiple-bound-servers`; direct-harness foreign or unreadable records still take precedence over an external match; a recycled direct `parentPid` or same-UID unreadable ancestor `environ` fails closed (`unreadable-binding`) while a non-same-UID unreadable ancestor is skipped; transient `roots == []` defers sibling `multiple-bound-servers` refusal on tick 1 and confirms on tick 2 when the viewer root appears, while persistent `roots == []` fails closed at the poll deadline; and a foreign-seat `PASEO_AGENT_ID` ancestor refuses immediately with `foreign-binding` (`ancestryChecked=True`), retries once, and archives both attempts leaving zero live seats.

**Limits.** The records and the `/proc` tree are synthetic; only the process ids belong to real processes. No forwarder or seat server runs. `test_seat_forwarder_processes.py` shows the real forwarder and seat server writing these records.

## Relationships

- **Code under test:** `mcp/src/agents_remember/cli/role_launch_confirmation.py` (`confirm_seat_binding`, `_retry_launch_call`) and `mcp/src/agents_remember/serving/server_bindings.py` (`harness_root_pids`, `PROC_ROOT`).
- **Support:** `_LaunchFixture`, `_write_binding_file` and `_write_fake_proc` from `test_launch_identity_confirmation.py`; `_write_binding_file` writes the `detached` field.
- **Catalogs:** `test-evidence-lanes.toml` lists the file in `unit-regression`; `evidence-lifecycle.toml` lists it as a consumer of the launch, role-tool and runtime support rows.

## Evidence

- Each record of a case gets a live process of its own. [1]
- A retried launch rewrites the agent id, the binding variable and both spellings of the seat argument, and leaves the original call unchanged. [2]
- Under harness roots a detached record neither confirms nor refuses, the forwarder's record confirms, and another seat's or an unreadable forwarder record refuses. [3]
- Without harness roots the seat waits for its forwarder, a detached server under the harness parent is no sibling, and another seat's forwarder under the same parent refuses. [4]
- Without `/proc` the detached record alone leaves the seat waiting and the forwarder's record confirms it without an ancestry check. [5]
- The shared helper writes the `detached` field into a synthetic binding record. [6]
- The file is a `unit-regression` member. [7]

- `TestExternalSpawnerConfirmation` verifies single and two concurrent seats under a shared seat-neutral daemon, detached exclusion, exact-1 uniqueness, direct-harness precedence, recycled-parent and same-UID ancestor readability guards, transient `roots == []` deferral vs deadline refusal, and foreign-ancestor retry/archive-both behavior. [8]
