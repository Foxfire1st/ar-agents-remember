# scripts/pnt_sandbox/record.py

## Governing Overview

[Route overview](../../overview.md)

## Purpose and current source account

Dashboard records bind schema/boot/identity and require command/settings/cwd proof; older records without boot ID remain subject to the same proof. Paseo records distinguish absent/unusable/own/stale/unreadable using supervisor argv and PASEO_HOME. Unrecorded owned processes are searched even without ports and are reported rather than signalled; unreadable unrecorded supervisor attribution remains unknown.

A seat's tool server has no record. `seat_servers` looks over all processes for those whose command line names the entry file `mcp/seat/serve.py` and, after it, this sandbox's settings file. A command line proves nothing by itself, so such a process is `proven` only when three things hold. Its command line has exactly the shape a forwarder starts: any first word, `-P`, the entry file, then option pairs drawn only from `--config`, `--seat`, `--socket`, `--alive-fd` and `--idle-seconds`, each named once, with the first four present. Its `--config` resolves to this sandbox's settings file. It listens on the socket that the entry binds under its own process id, the `--socket` path with `.sock` replaced by `.<pid>.tmp`. Every other such process is `unproven`, and the caller reports it and never signals it.

## Evidence

- The scoped current source carries the module/document behavior described above. [1]
- The entry file's last path parts, the required and optional options and the two socket suffixes are fixed constants. [2]
- The command-line shape is checked: `-P` second, the entry file third, then complete pairs of known options, each once, with every required option. [3]
- A candidate is a process whose command line names the entry file and, after it, this sandbox's settings file. [4]
- The listening proof is the name `<socket without .sock>.<pid>.tmp` among the process's bound listening Unix sockets. [5]
- Candidates are split into proven and unproven over all processes. [6]
- The seat server's entry binds a name made of the socket path and its own process id before it puts the socket in place. [7]
- A forwarder starts the seat server with the interpreter, `-P`, the entry file and the options `--config`, `--seat`, `--socket` and `--alive-fd`. [8]
