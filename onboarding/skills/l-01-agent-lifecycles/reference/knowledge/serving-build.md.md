# skills/l-01-agent-lifecycles/reference/knowledge/serving-build.md

## Governing Overview

[overview](../../overview.md)

## Purpose

How a Curator or other admitted command-line user binds a deciding or writing CLI run to the serving build. Serving-build authority itself stays with the orientation operation.

## Code Commentary

The mounted `knowledge_write` tool is preferred; a CLI run that decides or writes is first bound to the starting server's `server_info.servingBuild`. The original interpreter comes from `toolServer.command[0]` in the role-launch receipt or from `command` in the selected server's startup definition, with its spelling preserved, because the resolved `servingBuild.pythonExecutable` may follow a virtual-environment link to an interpreter without dependencies. If the admitted launch command is unavailable, the binding is reported unavailable rather than inferred or replaced by another build.

The rest of a seat's launch command runs a forwarder, not the tool server. The process that answers runs on the same interpreter: either the seat's one server, which the forwarder starts with its own interpreter, or the forwarder itself after it falls back to the full server. `server_info.serving` names which of the two answers and its process id, and `servingBuild` describes that process's build.

The file gives a shell recipe that sets the admitted interpreter and package parent and prints the CLI's serving identity; `version`, `sourceDigest`, `packageRoot`, `pythonExecutable` and `commit` are compared with the starting stamp before deciding or writing. A missing identity or mismatch does not establish the serving build: it is reported and the mounted tool is used where it admits the operation, and an unreported commit stays unknown. A seat's server that is lost is replaced by a server of the files installed at that moment, so the file asks for `server_info` again directly before a deciding run or write, and a `sourceDigest` that differs from the starting stamp counts as a mismatch. Public CLI commands such as `knowledge-worklist` and `knowledge-ingest` (with contract, list, authorization reference, `--commit` and `--json`) run with the same interpreter and explicit package path. The Curator role, `refused-write.md`, `curator/knowledge-ingest.md` and `curator/card-formats-and-citations.md` point here before such runs; the manifest lists the Worker and Curator as readers.

## Evidence

- The mounted tool is preferred, and CLI work binds to the starting server's serving build; orientation owns the authority. [1]
- The admitted interpreter comes from the launch receipt or server definition, and an unavailable command is reported, not inferred. [2]
- The identity is printed and compared with the starting stamp; a mismatch is reported and does not establish the serving build. [3]
- Public CLI commands run with the same interpreter and package path. [4]
- The detail states that the launch command's rest starts a forwarder, that the answering process runs on the same interpreter as the seat's server or as the forwarder after a fallback, and that `server_info.serving` names which. [6]
- The detail states that a lost seat server is replaced by a server of the installed files and asks for `server_info` again before a deciding run or write. [7]
- The launch definition's command is the interpreter running the forwarder's file. [8]
- The forwarder starts the seat's server with its own interpreter. [9]
- After a fallback the forwarder replaces itself with the full server on the same interpreter. [10]
- After a loss the forwarder reads the installed build's identity again and joins or starts that build's server. [11]
- `server_info`'s `serving` field names the way and the id of the answering process. [12]
- The composition manifest registers the file as a step detail with the Worker and Curator as readers. [13]

- The Curator role points here before a command-line run that decides or writes. [5]
