# mcp/tests/role_first_message_support.py

## Governing Overview

[MCP test overview](overview.md)

## Purpose

Builds one real first message through the product's own start path and holds the checks the first-message cases drive (MIK-R193 rules 1, 3, 5, 6 and 7).

## Code Commentary

`FirstMessageMatrixBase` writes the settings, the task documents and the launch context for a role and harness, starts the seat through the launch route (held or not), and reads back the prompt the host was handed. `FirstMessageMatrixBase.setUp` patches `bridge_call` on `paseo_bridge`, `paseo_catalog_reader`, `paseo_launch`, and `paseo_status` to `_CatalogRuntime`, which answers `daemon-config` (`_daemon_config`) and `agent-send` (`_agent_send`) hermetically in memory. `check_message` applies the rule checks, including the opening order `AR ROLE BRIEF:` < `SPLIT_WORK_DIRECTION` < `"AR tools, before your first tool call:"` < `"Each contentDigest records the document snapshot used for this launch."`; `check_nothing_twice` finds repeated passages other than the ones allowed to repeat; `check_projected_values` compares every projected field with the hand-over object's own value rather than with the projector's output; `check_reachable` and `_unreachable` accept a name only when it starts at a field the hand-over object has; `check_paths` and `_missing_paths` read every absolute path the message emits, whole, including a backticked or quoted span that holds a space. The pure helpers are the projection reader, the message key, the forty-word window counter, the code-font name reader, the dotted-path lookup, the value and path collectors, and `_may_repeat`, which exempts absolute paths and task-document references from the repeat rule. `_check_paths_at_send` and `sent_prompt` inspect only `agent-create` calls carrying a non-empty `prompt`, skipping the promptless first call of a two-step eager-binding launch.

## Invariants And Boundaries

The checks run on the message the host was given, not on a copy read back afterwards, and a launch with no snapshot is refused rather than read as clean. A held seat has no send until its delivery, which is why the snapshot expectation is per seat and not global. `FIXTURE_HARNESSES` extends the known harness ids with `hermes`.

## Evidence

### Repo-Internal References

- The matrix builds the real first message for every allowed role and harness through the launch route with hermetic `paseo_bridge` isolation. [1]
- Path and reachability checks read delimited spans whole and run at the send boundary. [2]
- Only absolute paths and task-document references are allowed to stand in two places. [3]
