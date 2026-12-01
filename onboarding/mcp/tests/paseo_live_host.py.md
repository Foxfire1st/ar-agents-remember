# mcp/tests/paseo_live_host.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Builds, runs and tears down one disposable world for the live-host evidence lane. The world runs the build's own pinned Paseo host with the packaged plugin loaded, on a free port, and everything it installs, starts or writes lies under its root. The module is shared support: `test_paseo_live_host_evidence.py` runs real turns in the world, and `test_paseo_live_host_world.py` checks the world's confinement without a host.

## Code Commentary

### Opt-in

The lane runs only when its command line names `--live-paseo-host` (`OPT_IN`). `require_live_opt_in` reads that option from the pytest configuration and skips before anything is built. No exported variable can opt a run in: `conftest.py` strips the former variable `AR_LIVE_PASEO_HOST` with the other inherited live opt-ins.

### The world

- `open_world` lays out the folders (`paseo-home`, `paseo-prefix`, `actor-home`, `project`, `receipts`, the XDG and temporary folders, empty npm configuration files) and writes a settings file whose `paseoRuntime` block names the world's own prefix, home and `127.0.0.1:<port>` listen address. The product's `parse_paseo_runtime_settings` judges the block before it is written, so the world cannot hold a host setting the build would refuse. Nothing is installed or started yet.
- `free_port` binds port 0 and retries until the port is none of the reserved defaults that other hosts and dashboards on a developer machine listen on (6767, 6820, 9785, 9786, 9797).
- `_world_environment` keeps only an allowlist of the running process's variables (`_KEPT_NAMES`: `PATH`, locale and time zone, terminal, user and shell, proxy and certificate settings, plus names that start with `LC_`) and adds the world's own `HOME`, XDG, `TMPDIR`, npm and Git settings. No runner harness session, socket, token, Claude or Anthropic configuration or key reaches the host or its actor. Paseo 0.16.2 removes only four Claude names itself, so a denylist would not be enough.
- `world_environment` swaps the test process's whole environment for the world's while a case talks to the host through the product's bridge, and restores it afterwards.

### Host start and stop

- `start_world` copies the Claude login and then runs `agents-remember paseo provision` on the world's settings through `run_host_command`. That command runs the checkout's own CLI under `mcp/.venv/bin/python -P`, with the world's environment and `PYTHONPATH` set to the checkout's `mcp/src`. Every call is appended to a receipt with its arguments, exit code and output. A non-zero exit, an answer that is not JSON or an answer without `ok: true` raises `LiveWorldError` naming the receipts folder.
- `copy_claude_credential` reads only `expiresAt` from the user's `~/.claude/.credentials.json` and refuses a login with less than an hour left, because a copied login may refresh and rotate its token. The copy is mode 0600 inside the actor's home. The receipt records path, presence, size and mode, never the value.
- `stop_world` runs `paseo stop`, then removes the credential copy, then looks for every process that still names the world and ends it. Each step runs whatever the one before did: a failed stop (`LiveWorldError`, `OSError` or `subprocess.SubprocessError`) still removes the copy, and a failed removal (`LiveWorldError` or `OSError`) still leads to the survivor scan and the kill. It raises when either step failed or anything outlived it, naming each failure, the processes it ended and any still running after the kill.
- `processes_naming` reads `/proc` for processes whose command line, environment or working folder names the world's root, and leaves out the scanning process and its ancestors, which may name the world on their own command line. `end_processes` sends SIGTERM and then SIGKILL after a 10-second grace. `_signal_if_still_naming` checks again just before each signal that the process id still names the world, so a reused id is never signalled.

### Seats and observation

- `register_seat` publishes a role record for a seat through the plugin's `publish_role_agent`, as a role start does, so the plugin treats the seat as a role agent.
- `stub_server` gives a seat the stand-in `agents-remember-task` tool server `live_host_role_stub.py`, started as `python -I`, with the file that records its calls and the recipient it reports.
- `stub_calls` reads the recorded tool calls, `turn_end_rows` reads the plugin's `turn-ends.jsonl` rows of one agent, and `wait_for` polls once a second until a condition holds or names what never happened.

## Relationships

- `test_paseo_live_host_evidence.py` runs its three cases on one world per module, under the `world` fixture built in `module_tmp_path`.
- `test_paseo_live_host_world.py` checks `_world_environment`, `require_live_opt_in` and the failed-stop path without starting a host.
- The lifecycle catalog `evidence-lifecycle.toml` holds the module as permanent `shared-support` in category `provider-conformance` with cadence `provider-bump`. Its owner and replacement contract is `paseo-live-host-world`, whose evidence node is the hand-off case of `test_paseo_live_host_evidence.py`.
- The world uses the product's own `PaseoCli`, `load_config`, `parse_paseo_runtime_settings` and `publish_role_agent`; it adds no host adapter of its own.

## Evidence

- The lane's opt-in is the command-line option, read before the world is built. [1]
- The world's environment is an allowlist of the running process's variables plus the world's own folders. [2]
- The variables of the running process that the world keeps. [3]
- A free port that is never a reserved default. [4]
- The world's folders and the host settings block the product's parser accepts. [5]
- The login is copied only with at least an hour left, and only its expiry is read. [6]
- Host provision and stop run the checkout's own CLI on the world's settings and fail on a non-JSON or not-ok answer. [7]
- Survivors are found through `/proc`, leaving out the caller's ancestors. [9]
- A process id is checked again just before each signal. [10]
- The stand-in tool server a seat hands off through. [11]

- The stop always removes the login copy, scans for survivors, ends them and fails naming them. [8]
