# mcp/src/agents_remember/package_data/paseo_plugin/server/curator_provider.ts

## Governing Overview

[Plugin overview](../overview.md)

## Purpose

Implements the stateless, command-less `ar-curator-observer` Paseo plugin provider (`@getpaseo/plugin/server/provider` v1) that streams AR state-root curation journals into one foreground `Curator · <leaf>` chat tab with paginated reconnect catch-up and a pure read-only composer.

## Code Commentary

`createCuratorObserverProvider` returns a `CuratorObserverController` exposing `registration` (`id: "ar-curator-observer"`, `label: "Curator Pipeline"`, `requiresConfiguration: false`, no `command`, no MCP servers, no `toolPolicy`, zero daemon child processes), `attachPaseo(client)` to bind the shared Paseo timeline client, and `stop()` for plugin unload cleanup. It negotiates provider protocol v1 capabilities (`prompt.message`, `prompt.steer`, `session.persistence`, `session.can_stop_runtime`, `session.metrics`), returning `canStop: !activeRound` for Paseo's idle runtime cleanup without exposing any stop-compute control.

On `session.open`, it validates an AR-owned binding (`readObserverBinding`) rather than trusting user labels: unbound manual opens refuse journal attachment and emit an advisory read-only notice. For bound sessions, `history: "replay"` defers offset-0 draining until `paseoClient` attaches and paginates committed provider-owned timeline items (`extractCommittedEventIds`) so reconnects and cold daemon restarts fill missing events in bounded pages without duplicating committed rows; receipt terminal synthesis (`synthesizeReceiptTerminalEvent`) is gated strictly on `!hasMore` (queuing follow-up drain while `hasMore` is true). Watchers deduplicate connections, detach cleanly on close/unload, and never spawn curation compute.

Under Option 1 pure read-only composer rules, human prompts never steer or cancel `_curate-execution`: when an active display turn is running, both `delivery: "steer"` and `delivery: "auto"` respond with `session.prompt_result({ type: "steer", turnId })` and emit the read-only status `assistant_message` inline (correlated by its own `id`/`messageId`, echoing `clientMessageId` only on `session.prompt_result`) without opening an overlapping turn. `session.interrupt` is unconditionally display-only: if a display turn is active it cancels only that display turn (`session.turn(state="canceled")` + `request.completed`), emits the read-only status reply, and keeps tailing live events; if idle it returns `request.completed` alone without inventing a fake canceled turn.

## Relationships

Registered by [index.server.ts](../index.server.ts.md) (which attaches `paseoClient` via `agent.open.before` and lifecycle hooks); delegates journal/binding reading and rendering to [curator_events.ts](curator_events.ts.md); excluded from ACP in [acp_providers.ts](acp_providers.ts.md) and from turn-end nudges/parent wakes in [turn_events.ts](turn_events.ts.md). Verified by [curator_provider.test.ts](curator_provider.test.ts.md).

## Evidence

- Declares the timeline cursor/page/client interfaces and controller contract for ar-curator-observer. [1]
- Implements stateless command-less ar-curator-observer session open, deferred paginated historyPrimed reconciliation, gated terminal synthesis, pure read-only prompt/steer handling, and unconditionally display-only session.interrupt. [2]
