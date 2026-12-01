# mcp/tests/test_paseo_live_host_evidence.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

The live-host evidence lane: three cases that run on Paseo 0.16.2, the build's pinned host, with the packaged plugin loaded and seats that run real model turns (`claude-haiku-5-5` in mode `bypassPermissions`). They show what the host-free fakes cannot: that the turn the plugin reads through `timeline.refetch` is the turn the host ran, that rows keep their own turn id across turns, and that a cancel reaches the host and comes back with the host's after-state.

## Code Commentary

### Running the lane

The module is the only member of the `provider-conformance` lane and carries the `integration` marker itself, so a default run deselects it. Its `world` fixture calls `require_live_opt_in`, so the cases run only when the command line names `--live-paseo-host`; otherwise they skip with that reason. A run costs a Node download, an `npm ci` of the packaged lock, a few model turns and a copy of the Claude login (see `paseo_live_host.py`). One world serves the whole module.

### The cases

- `test_a_hand_off_turn_is_read_through_refetch_and_a_later_turn_keeps_its_own_rows`: a parent seat registered as manager, and a child registered as worker whose prompt makes it call the stub's `role_message` once. The stub records exactly that one call, and the plugin records the child's turn as `left-alone` with reason `hand-off`. A second message to the child produces a turn without a hand-off. After the silent-end wait, it is recorded as `seat-message` with reason `no hand-off`, the only `left-alone` row is still the first turn's, and no line about the child reaches the parent.
- `test_a_cancel_stops_the_exact_running_request_and_returns_the_host_after_state`: a seat runs a turn whose tool call sleeps 150 seconds. Once the tool call appears in the timeline, `PaseoExplainerHost.cancel` is called with request id `l69-live-cancel`. The answer carries the exact agent and request pair, `requestUncertain` false and an unarchived agent. The turn becomes inactive more than 30 seconds before the sleep would have ended. The seat keeps its id, provider, model, thinking option, title, labels, workspace and folder. The bridge's `outcome` word is not used as evidence, because a cancelled Claude turn sometimes still leaves text.
- `test_a_cancel_of_a_seat_the_host_does_not_have_is_request_uncertain`: a cancel of a random agent id answers exactly `status` cancelled, the pair, `turnStopped` false and `requestUncertain` true.

### Helpers

`_create_seat` opens the world's project as a workspace and creates a seat through the bridge with an idempotency key, optional role registration, parent and stub server. `_wait_turn` follows `agent-wait` until the turn is no longer running, within 300 seconds. `_timeline_items` reads a seat's timeline through the host's own `paseo logs --json`.

## Boundaries

The cases prove Paseo 0.16.2 only. The failed-refetch branch (an unreadable last line) is not produced live; the host-free cases in `turn_events.test.ts` cover it. Cancels of other providers and a cancel while a permission is pending are not run.

## Evidence

- The hand-off turn read through refetch and the later silent turn with its own rows. [1]
- The cancel of a running Claude turn: exact pair, host after-state, early stop and kept launch choices. [2]
- The cancel of a seat the host does not have. [3]
- One world per module, built only after the opt-in check and always stopped. [4]
- The module carries the integration marker itself. [5]
