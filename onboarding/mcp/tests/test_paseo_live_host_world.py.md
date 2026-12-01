# mcp/tests/test_paseo_live_host_world.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Checks the live-host world's confinement without a host. The live lane cannot show what the world keeps out, how a run opts in, or what happens when the world's stop or its login removal fails, so these unit-regression cases check `paseo_live_host` and `conftest` directly.

## Code Commentary

- `test_an_exported_opt_in_variable_neither_survives_the_run_nor_opts_the_lane_in` passes a plain dictionary holding `AR_LIVE_PASEO_HOST` and `PATH` to `conftest._strip_inherited_service_inputs`, and only `PATH` remains. A second dictionary holds each of the 23 harness and cloud credentials in `_CREDENTIALS_THE_SUFFIX_RULE_MISSES` (the same names as conftest's `_HARNESS_CREDENTIALS`) and `PATH`, and again only `PATH` remains. With the variable set again in the process environment, `require_live_opt_in` still skips (the skip names `--live-paseo-host`) for a configuration whose option is off and passes for one whose option is on. `_Options` is that minimal configuration; it asserts that the option asked for is `OPT_IN`.
- `test_the_world_keeps_no_session_login_or_selector_of_the_process_that_runs_it` sets near-miss variables (the runner's Claude Code messaging socket, token and session id, `CLAUDE_CONFIG_DIR`, `CLAUDECODE`, `ANTHROPIC_API_KEY`, `ANTHROPIC_BASE_URL`, `PASEO_HOME`, `AR_COORDINATION_ROOT`, `CODEX_HOME`, `SSH_AUTH_SOCK`) and a locale. The world's environment holds none of them and no name starting with `CLAUDE` or `ANTHROPIC_`. It keeps `PATH` and `LC_ALL`, its `HOME` is the actor home, and its XDG folders and `TMPDIR` lie under the world's root. The port is none of the reserved defaults.
- `test_a_failed_stop_still_ends_and_names_every_process_left_in_the_world` replaces `run_host_command` with a failing stop and starts a sleeping child process in the world's folder. `stop_world` raises an error naming the stop failure and the child's process id; the child is ended within 30 seconds, no process names the world afterwards, and the credential copy is gone. The test's `finally` kills the child if it still runs.
- `test_a_failed_credential_removal_still_ends_and_names_every_process_left_in_the_world` lets the stop succeed and makes `remove_claude_credential` raise `PermissionError`. `stop_world` still ends the sleeping child within 30 seconds and raises an error naming the child's process id, `credential removal failure` and the removal's cause; no process names the world afterwards.

## Relationships

The module is in the `unit-regression` lane and is an exact consumer of `paseo_live_host.py` and `live_host_role_stub.py` in the lifecycle catalog. It imports `conftest` as a module to call the strip function on a mapping.

## Evidence

- The world's environment keeps no runner session, login, key or selector, and its folders lie in the world. [2]
- A failed stop still ends and names the processes left in the world and removes the login copy. [3]

- A failed removal of the login copy still ends and names the processes left in the world. [4]

- An exported opt-in variable is stripped and does not opt the lane in; only the command-line option does. [1]
