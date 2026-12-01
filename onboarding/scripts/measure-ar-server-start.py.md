# scripts/measure-ar-server-start.py

## Governing Overview

[Route overview](../overview.md)

## Purpose

Measures one AR tool-server start on the host it runs on, as a seat's harness starts it, from process spawn to the completed `tools/list` answer, and reports that wall-clock number against a 5.0 s bound taken at one-minute load of at most 40. It records the conditions that make the number readable instead of presenting a bare duration.

## Code Commentary

- Each run is a new seat in a throwaway coordination world: a Worker binding in ordinary mode, or an explainer binding carried in `AR_EXPLAINER_BINDING` in explainer mode. `seat_launch` takes the command and the environment from the product's `tool_server_definition`, so the measured command is the seat's forwarder. `--route plain` replaces only the command, with the full server on its own standard streams (`-m agents_remember.mcp --config <settings>`), for comparison.
- A run starts two threads of the seat with the same command. On the forwarder route the first thread's forwarder starts the seat's server, and the second thread, started while the first is still open, joins that server. Both threads are timed: the second thread's figures are kept under `second_thread` and `best_second_thread_tool_list_seconds`, and the bound is judged on the first thread.
- The clock starts before the spawn; `initialize` and `tools/list` arrival are timed separately, so the reported figure is the spawn-to-discovery span that includes `initialize` and the server's own tool-call-free start-up path. Standard error is read while a thread runs, so a server that writes more than a pipe holds does not stop answering, and its last 40 lines are kept for the failure message.
- After both tool lists, outside the times, each thread is asked `server_info`. On the forwarder route a run counts only when both threads still run the forwarder, both are served by the way `seat server` with one and the same process id, and that process is the only server the script finds for the seat. On the plain route each thread must be served by `own server` in its own process. Every other outcome, a thread without an answer included, is listed in the run's `route_errors`, and the script exits 1 when any run has one, whatever its times.
- The script finds a seat's servers by command line only: a process whose arguments name the entry file `mcp/seat/serve.py` and the seat's agent id. It only reads these processes and signals none. It ends each thread by closing its input and kills only a thread that is still running 10 seconds later. `seat_servers_ended` records whether the servers it saw ended by themselves within 90 seconds, or `null` when it saw none.
- Each run also records the resident memory of each thread's process and of the seat's server.
- The bound is judged against the fastest run of `--repeat`, so `best_tool_list_seconds` is a best case and not a mean, and the record says so by naming the field.
- A run whose starting one-minute load exceeds the stated 40 is reported as unrepresentative rather than dropped: `load_representative` goes false and the timing is still disclosed, which is why an out-of-starting-load number is not silently kept as representative. The recorded `load_after` does not enter the `load_representative` predicate.
- The environment block pins interpreter, platform, logical CPU count, dependency versions, source root, source head, dirty-file count and bytecode-cache condition; the claim is a bounded wall-clock witness on this host, not a promise at any load.

## Relationships

The forwarder route depends on the product's launch: `tool_server_definition` in `mcp/src/agents_remember/cli/paseo_launch.py` gives the interpreter, the forwarder's file and the `--seat` and `--config` options. The way and process id a thread reports come from `server_info`'s `serving` field, which the answering process fills with its own process id. A seat's server ends by itself after it has been idle, which is what `seat_servers_ended` waits for.

## Evidence

- The requirement's bound is stated as 5.0 s at a one-minute load of at most 40. [1]
- The measured span starts before the process is spawned and ends when the tool list arrives. [2]
- Each run records its own launch command, tool count and load before and after. [3]
- The reported bound is judged against the fastest of the repeated runs. [4]
- A starting load above the stated limit marks the aggregate unrepresentative; load_after remains disclosed without entering this predicate. [5]
- Each run binds a new seat id, as a Worker binding or as an explainer binding in `AR_EXPLAINER_BINDING`. [6]
- The command and the environment come from the product's tool-server definition; the plain route replaces only the command. [7]
- The definition's command is the interpreter running the forwarder's file with `--seat` and `--config`. [8]
- A run starts two threads with the same command, asks each for its route after the times, and records the second thread's times beside the first's. [9]
- The record keeps the best second-thread time, the route measured and whether every run observed its route. [10]
- Standard error is read while a thread runs and its last 40 lines are kept. [11]
- Each thread's `server_info` is read for its way, its serving process id and whether the thread's process still runs the forwarder. [12]
- A forwarder-route run needs both threads forwarding to the seat's one server; a plain-route run needs each thread served by its own process; an unanswered thread is an error. [13]
- The script exits 1 unless the bound holds and every run observed its route. [14]
- A seat's servers are found by a command line naming the entry file and the seat's id. [15]
- A thread is ended by closing its input and is killed only when it has not ended after 10 seconds. [16]
- The script waits up to 90 seconds for the seen servers to end and records `None` when it saw none. [17]
- Resident memory is read from `VmRSS` for each thread's process and each seat server. [18]
- `server_info` reports the answering process's own id with its serving way. [19]
- By default a seat's server ends itself after 30 idle seconds. [20]
