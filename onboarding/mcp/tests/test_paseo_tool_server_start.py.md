# mcp/tests/test_paseo_tool_server_start.py

## Governing Overview

[Route overview](overview.md)

## Purpose

Starts a launch's tool-server definition for real over stdio, as a harness starts it, and checks what answers. The definition's command is the seat forwarder; the seat server it starts answers behind it. The file also checks that the start measurement counts a sample only on the route it observed, and that a repeated launch or an adoption leaves a served seat with its one serving process.

## Code Commentary

Each case starts the forwarder through the launcher of `seat_forwarder_support.py`, which replaces the user's socket folder with a folder of the test's own, gives the seat's server an idle time of 1 s, and gives the forwarder the hang guard as its time to reach a server, so a slow start is waited for instead of ending in the fallback. The definition cases pass a launch's definition through `in_private_folder`; the start-measurement case passes the support's own forwarder command (`SeatWorld.command`) with the world's settings file.

- **The definition starts this build's seat server.** The settings file names a temporary coordination root and workspace, and the agent's working directory holds decoys: a package named like the build's, a `__main__` module and a loose `json.py`, each of which ends the process if it is loaded. The harness environment carries the definition's variables over inherited ones of another launch (another `PYTHONPATH`, seat identity and task references), and the definition is built while the launching process has `XDG_STATE_HOME` and `GIT_OPTIONAL_LOCKS`. Two threads started from the definition at once are both served by one process with transport `stdio` and way `seat server`. That process was started with the carried variables and the definition's `PYTHONPATH`, and it ends after its idle time. The answer names this build's package root, the given settings and coordination root, the opening instructions sentence, the server name `agents-remember` with tool-server name `agents-remember-task`, and the launch's binding alone.
- **The start measurement.** The case runs `measure` of `scripts/measure-ar-server-start.py` with its seat launch and its server lookup replaced by the test's world. With the socket folder open to other users, both threads fall back, no seat server is found, and the sample gets route errors that name the fallback; `servers_ended([])` answers `None`, so no observed server is no ended server. On the shared route, both threads forward to the seat's one server and the sample has no route error.
- **A repeat and an adoption keep one serving process.** On the fake host of `PaseoLaunchTestCase`, with this build's own source and a settings file a tool server can read, the first create call's definition names this build's forwarder, and a thread started from it is served by a seat server. Then the launching build and a carried variable change, and the launch is repeated after its first answer was lost, or the agent the host made is adopted. A thread started from the definition the host is handed then is served by the same process, and the world has that one seat server, which ends after its idle time once both threads close.

**Limits.** The harness is the MCP SDK's stdio client or the support's `Thread`, not a real harness, and no model turn runs. The definition is run through the test's launcher, not exactly as saved. The cases run in the `integration` lane, which ordinary `pytest` does not select.

## Relationships

- **Code under test:** `tool_server_definition` and `launching_source_root` in `mcp/src/agents_remember/cli/paseo_launch.py`; the forwarder, seat server and `server_info` behind it; `measure` and `servers_ended` in `scripts/measure-ar-server-start.py`; the launch route through `PaseoLaunchTestCase`.
- **Support:** `seat_forwarder_support.py` (`SeatWorld`, `Thread`, `alive`, `in_private_folder`, `settings_payload`) and `test_paseo_launch.py` (`PaseoLaunchTestCase`).
- **Neighbours:** `test_paseo_launch_outcomes.py` shows that a repeat and an adoption hand the host the same definition; `test_seat_forwarder_processes.py` shows twenty threads on one server.
- **Catalogs:** `test-evidence-lanes.toml` lists the file in `integration`; `evidence-lifecycle.toml` lists it as a consumer of `seat_forwarder_support.py` and of the launch and runtime support rows.

## Evidence

- A definition started for two threads at once is served by one seat server of this build with the carried variables, and answers with the given settings and the launch's binding alone. [1]
- The module states that the definition's command is the forwarder and that the launcher replaces the socket folder, shortens the idle time and lengthens the forwarder's time. [2]
- The decoys in the working directory and the inherited variables of another launch are what a harness could hand the tool server. [3]
- The serving process's environment is read while the session still holds the server. [4]
- The start measurement counts a sample only when each thread's own `server_info` shows the route measured. [5]
- A repeat and an adoption of a served seat leave its one serving process. [6]
- The file is an `integration` member. [7]

- The definition cases pass a launch's definition through `in_private_folder`, and the start-measurement case uses `SeatWorld.command` with the support's forwarder and the world's settings file. [8]
