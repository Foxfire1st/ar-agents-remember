# mcp/src/agents_remember/package_data/paseo_plugin/server/curator_provider.test.ts

## Governing Overview

[Plugin overview](../overview.md)

## Purpose

Node unit test suite proving `curator_events.ts` journal security/pagination and `curator_provider.ts` protocol v1 reconnect reconciliation, pure read-only composer handling, and unbound-open safety.

## Code Commentary

Covers six test cases in `node --experimental-strip-types --test`: (1) AR state-root containment, symlink refusal, torn-tail handling, and internal line corruption reporting in `curator_events.ts`; (2) `extractCommittedEventIds` reading only provider-owned timeline items while ignoring `user_message` text; (3) `historyPrimed` partial-history paged reconciliation across 0 prior rows, 1 committed row, multi-page backlogs, and offline completion; (4) `prompt.steer` inline read-only reply, unconditional display-only `session.interrupt` preserving live tailing, and idle `session.interrupt` returning `request.completed` with no fake canceled turn; (5) unbound manual open refusing journal attachment and emitting an advisory read-only notice; and (6) deferring `history: "replay"` until `paseoClient` attaches, steering `delivery: "auto"` without overlapping display turns, and gating `synthesizeReceiptTerminalEvent` on `!hasMore`.

## Relationships

Tests [curator_events.ts](curator_events.ts.md) and [curator_provider.ts](curator_provider.ts.md) as part of the `paseo_plugin` `npm test` suite.

## Evidence

- Proves state-root containment, symlink refusal, torn-tail/corruption handling, and provider-owned committed eventId extraction. [1]
- Proves historyPrimed partial-history reconciliation, pure read-only steer/interrupt/idle-interrupt behavior, unbound manual-open refusal, and deferred replay + delivery:auto + !hasMore synthesis gating. [2]
