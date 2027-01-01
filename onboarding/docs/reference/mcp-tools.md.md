# docs/reference/mcp-tools.md

## Governing Overview

[Repository overview](../../overview.md)

## Purpose

The reference of the tool server's tools. Each tool has one row, and the sections follow the groups of the tools.

## Code Commentary

The worktree section tells a caller whose client stopped waiting for a sync to look for the `worktree_sync` row in the tool log once the call has ended, and to read the sync's current state with `worktree_status`. The closeout section gives the same direction for a `worktree_closeout_apply` call whose wait ended first: the row and its detail record the outcome.

The knowledge section documents all 12 `knowledge_read` views (`source_context`, `invariant`, `family`, `record`, `records`, `impact`, `search`, `weakness`, `dependent`, `writers`, `consolidation_proposal`, `curation_bundle`), optional `memoryRoot` (resolved from `repo_id` or `contractPath`) and automatic code-tree pairing (`contractPath`/`repo_id`/`memoryRoot`, overridden by `repositoryRoot`/`codeTreeId`), text IDs (`recordId`/`recordIds`, including `INV-`/`FAM-`/`WKN-`/`DPD-`), text-bearing `records`/`impact`/`search` responses, compact-by-default `impact` and `dependent` views (passing `compact=false` for full guarantees, `familySiblings`, or moved-link and unverifiable receipt rows), bounded `record(compact=true)` inside the answer bound, `curation_bundle` inline metadata (`obligationsSummary`, `formattedBytes`, `estimatedReads`, `worklistDigest` parity with `agents-remember knowledge-worklist` and `knowledge_integrity_check`, `familyCatalog` `baseMembers` emission whenever candidate and base member sets differ, and prior-pass `added`/`retired`/`reanchored` anchors on `linkedItems[]`), and the authoritative `Declared fields` short-form table mirroring `tool_answer_short_fields._DECLARED_FIELDS` (including `knowledge_write` `true` and `memory_quality_check` `true`/`false`), while keeping retrieved claims subordinate to reading source code and running tests.

The `role_message` held-delivery section documents that provider-limited holds with a known reset time publish to the durable reset index and wake through an independent 16-worker reset scheduler delivering within roughly 30 seconds for up to roughly 300 due recipients (and at roughly 11 recipients per second beyond that host-bridge ceiling), separate from the 512-entry / 24-hour held-receipt queue.

The `### The answer of a start` section documents eager-harness and legacy `open-held` server-binding confirmation (`bindingConfirmation` on start receipts and held-seat opening answers): direct-harness servers confirm under the harness subtree (`ancestryChecked: true`), seat-neutral external daemons confirm on exact-1 live attached match with a PID-reuse-safe same-UID foreign-ancestor check (`ancestryChecked: false`, `ancestrySkippedReason: "external-mcp-spawner"`), on seat creation (never legacy `open-held`) discovery-then-disconnect external spawners settle on an exact-1 live detached seat server outside the harness subtree after a 1.0-second settle window with the same foreign-ancestor check (`ancestryChecked: false`, `ancestrySkippedReason: "external-mcp-spawner-detached-seat"`), across both external-spawner paths a capability-protected same-UID ancestor (`EACCES` on `environ` with `(CapPrm & ~CapEff) != 0` and unchanged post-`status` `processStart`) is skipped and disclosed in `bindingConfirmation.skippedAncestors` (`[{"pid": <pid>, "reason": "capability-protected"}]`, omitted when empty) while every other unreadable same-UID ancestor still fails closed with `unreadable-binding`, and hosts without `/proc` confirm by `(agentId, requestId)` (`ancestrySkippedReason: "proc-unavailable"`).

## Relationships

Both directions link the `Tool log` entry of `docs/concepts.md`, which says how a cancelled request is logged.


### `record_review` Typed Directives and `producerChecksConfirmed`

Documents `directives` on blocking memory findings (baseline and `addedFindings`) and optional `producerChecksConfirmed` on code review rounds in the `task_doc` `record_review` reference.

## Evidence



- The MCP reference groups tools and their main arguments; the mounted schema supplies the complete argument contract with lossless wire compaction, role-scoped allowlists, and fail-closed bindings. [5]


- A sync caller who stopped waiting finds the outcome in the tool log and the current state through worktree_status. [1]


- A closeout caller who stopped waiting finds the outcome in the tool log. [2]

- The answer-of-a-start section documents eager-harness and `open-held` `bindingConfirmation` across direct-harness (`ancestryChecked: true`), external-daemon (`ancestrySkippedReason: "external-mcp-spawner"`), create-mode 1.0-second settled detached seat-server (`ancestrySkippedReason: "external-mcp-spawner-detached-seat"`), capability-protected same-UID ancestor skip disclosure (`skippedAncestors`, omitted when empty) vs fail-closed `unreadable-binding`, and `/proc`-absent (`ancestrySkippedReason: "proc-unavailable"`) paths. [6]

- `docs/reference/mcp-tools.md` documents `directives` on blocking memory findings and `producerChecksConfirmed` on code rounds. [7]
