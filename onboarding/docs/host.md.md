# docs/host.md

## Governing Overview

[Repository overview](../overview.md)

## Purpose

Explains how Agents Remember runs with Paseo and how to select a host provider for a role agent.

## Code Commentary

The guide also documents `agents-remember curate` using Paseo `host_seat` profiles: by default `reuseSession` is `true` so a leaf reuses a seat with proactive rotation before compaction (or uses one seat per call when `reuseSession` is `false`), and archives the seat when done.

The Antigravity section directs role starts to the ACP provider. A fresh native Antigravity start is refused before workspace preparation. A saved native Retry can reconcile the recorded agent. If that agent is absent, the bridge refuses before it can create a replacement.

The guide identifies Paseo 0.16.2 adapter source for standard I/O task-server forwarding. The installed witness ran on AR 3.0.3, Paseo 0.15.4 and Default mode. It verified the seat's own task server and delivered a role message. Auto behavior was unmeasured.

## Evidence

- The host guide states the curate `host_seat` usage, native Antigravity refusal, ACP route and the distinct installed witness. [1]

- Saved native Retry checks the recorded agent before the bridge's create branch. [2]

- Paseo 0.16.2 forwards the mapped ACP servers to the session call. [3]
- The pinned ACP mapping carries the standard I/O server definition. [4]
