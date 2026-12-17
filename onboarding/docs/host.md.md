# docs/host.md

## Governing Overview

[Repository overview](../overview.md)

## Purpose

Explains how Agents Remember runs with Paseo and how to select a host provider for a role agent.

## Code Commentary

The guide documents `agents-remember curate` using Paseo `host_seat` profiles (`reuseSession` defaults to `true` with proactive rotation before compaction, or one seat per call when `false`, archiving seats when done) and foreground `Curator · <leaf>` chat tabs attached by opened `curator-pipeline` seats via the AR plugin's internal `ar-curator-observer` provider (`@getpaseo/plugin/server/provider` v1 pinned to Paseo `0.17.4`), streaming append-only AR state-root journal progress while keeping the composer pure read-only.

The Antigravity section directs role starts to the ACP provider. A fresh native Antigravity start is refused before workspace preparation. A saved native Retry can reconcile the recorded agent. If that agent is absent, the bridge refuses before it can create a replacement.

The guide identifies Paseo 0.16.2 adapter source for standard I/O task-server forwarding. The installed witness ran on AR 3.0.3, Paseo 0.15.4 and Default mode. It verified the seat's own task server and delivered a role message. Auto behavior was unmeasured.

## Evidence

- The host guide documents curate `host_seat` usage, foreground `ar-curator-observer` observer tabs on `@getpaseo/plugin/server/provider` v1 (pinned Paseo 0.17.4), native Antigravity refusal, ACP route, and the installed witness. [1]

- Saved native Retry checks the recorded agent before the bridge's create branch. [2]

- Paseo 0.16.2 forwards the mapped ACP servers to the session call. [3]
- The pinned ACP mapping carries the standard I/O server definition. [4]
