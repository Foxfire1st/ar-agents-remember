# scripts/pnt_sandbox/procfs.py

## Governing Overview

[Route overview](../../overview.md)

## Purpose and current source account

Linux proc helpers read PID/start-ticks/argv identity, environment, cwd, lineage, session members and TCP/TCP6 listening holders. A newborn identity is reread for its argv; each signal checks recorded identity first. Unknown port ownership remains occupied and zombies are not running. A check-then-signal sequence is not an atomic process handle.

`unix_listeners` gives the names to which a process's listening Unix sockets were bound, read from `/proc/net/unix` and the process's own descriptors. The kernel keeps a socket's bound name after the file of that name is removed, so a name says where the process bound the socket, not what lies at that path now. A process whose descriptors cannot be read, or an unreadable socket table, gives no names.

## Evidence

- The scoped current source carries the module/document behavior described above. [1]
- A listening Unix socket is told by the `__SO_ACCEPTCON` flag in `/proc/net/unix`, and its bound name is matched to the process's descriptors; either table being unreadable gives an empty set. [2]
