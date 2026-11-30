# skills/l-01-agent-lifecycles/core/authority.md

## Governing Overview

[overview](../overview.md)

## Purpose

Retained shared authority corpus defining structural seat addresses, escalation and change ownership.

## Current Contract

The current source binds ordinary seats to canonical task selection plus role at role_start, while the Architect starts at Projects without a document. The caller of role_start is the started agent's parent; a dashboard or roleless-chat start has none. An identical request ID/selection reconciles one agent; a refused start has no alternative-tool fallback, and `role_start_set` is not the stage-start route: each stage starts its role with `role_start`. The starter retains per-start overrides, checks and sets the seat's features after an overridden start, and records a product issue if the resolved choices differ. Harness helpers hold no AR seat or independent-review authority. Questions travel one rung to the actual parent, no role watches, polls or runs a timer loop, and the host's turn-end rules wake a silent Worker, Reviewer or Curator twice before marking the parent; a declared helper, background or agent wait is not a silent end. Coordinating roles check report senders' turns and send continuations immediately for ended turns with unfinished authorized work and no valid wait or stop, with a Manager's `WAITING FOR <child>:` end line naming the awaited stage declaring a named wait. The wait line itself names all three declarations, the 3-check cap and the request-first agent form. Full code-quality and full-suite runs require an explicit task or developer request. A requirement's Final checks section supplies that request for its listed runs once after code review passes. Curation runs complete memory quality; authorized closeout carries that result without rerunning it and publishes only the approved code and prepared memory pair. The file also holds the shared rules for naming a sandbox run's host, plug-in and build versions (in this authoring reference), and for removing scratch paths (no forced recursive removal through a shell variable; harness commands only in the supplied scratch roots) and stopping a process or acting on the live host (only by a checked PID or the sandbox's PID file; dashboard rebuilds, host restarts and seat reloads only when the developer or the Architect assigns them), which `core/every-role.md` delivers to every role.

Follow the shared `retire_child` instruction in `core/every-role.md` for the scope that governs retirement and replacement (Architect covers all scopes; Manager covers its master and leaves; Orchestrator covers its sprint, masters and leaves). A role's Turn-1 wire ceiling is its entry in `WIRE_TOKEN_CEILINGS`, and a compiled capsule's ceiling is its entry in `COMPILED_CAPSULE_TOKEN_CEILINGS`, both in `mcp/src/agents_remember/application/role_capsules/wire_budget.py`; the complete entry is read before the ceiling is stated, and only the developer sets or raises a ceiling.

## Canonical Source Ownership

The byte-equal packaged skill is a distribution carrier, not an independent role, task or permission authority. The current source account above does not certify inherited prose, actual execution, launch delivery or grading.

- Canonical structural seat and parent authority; the file is an authoring reference whose shared duties reach roles through the every-role digest. [1]

- Shared rules for sandbox evidence, wire/capsule token-ceiling authority, scratch-path removal, and live-host operation. [2]

- The starter keeps per-start overrides and checks and sets features after an overridden start, and defers to the shared `retire_child` scope rule for retirement and replacement. [3]
