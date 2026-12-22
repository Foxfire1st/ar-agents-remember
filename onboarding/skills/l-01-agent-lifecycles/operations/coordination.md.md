# skills/l-01-agent-lifecycles/operations/coordination.md

## Leaf stages and message delivery

Normal leaf stages start individually: Worker at build, Reviewer at the freeze and Curator when curation begins after code PASS; the Worker's freeze notice and the Reviewer's code-PASS notice reach the Manager first, and the peers then hand over directly. Messaging resolves one live seat or refuses ambiguity. A message to a recipient already in a turn may be held until that turn ends, and a recipient at a permission prompt is never sent a message, because that would answer the permission. CODE and MEMORY keep separate recorded counts under the settings limit and recorded extra-round authority. The Manager retains gate and transaction ownership and relays no peer contents.

If the host delivers a message into a recipient's running turn, that turn may be cancelled. If the host has not delivered it, the answer names `held` and its reason.

## Current Source Qualification

A leaf hand-over is addressed by the role and the exact task reference in `leafSeats.roleMessageArguments`.

## Message/file transport

This canonical role/operation requires messages to be short wake-ups naming requested work or a handover and its files. Report, verdict, list and evidence contents travel through file-only `body` or existing-file `attach`, not pasted into message text. Within a shared task, files stay with its record and a leaf workspace exposes the message-folder link. Text uses the effective settings limit without a pinned number. The canonical source and generated copies share this contract; transport does not change their existing write/start powers, peer destinations or independent acceptance authority.

## Governing Overview

[overview](../overview.md)

## Purpose

The coordination operation instruction.

## Code Commentary

The instruction is how coordinating roles start and message AR roles on Paseo: the coordination owner, exact task binding and permitted starters, leaf stage order and first intake, landing order, message addressing and waiting calls, message files, closeout recovery, task-edit projections and permission-notice relay. It grants no additional role authority.

When a start is refused as `intent-review-open`, the Manager waits for the Architect's `go` and does not retry the start.

Unfinished closeout recovery, task-edit projection rebuilds, and child permission-notice relays are delegated to `reference/coordination/shared/closeout-recovery.md`.

## Current composition and authoring contract

The common instructions retain explicit canonical bindings, allowed role starts, same-request recovery and exact-seat refusal. The individual leaf-stage starts (Worker at build, Reviewer at the freeze, Curator when curation begins) and the direct peer repair handovers sit in the Architect/Orchestrator/Manager section. Held messages, permission-prompt handling, file payloads and ordinary report returns retain their established boundaries.

The Manager-only section delivers the first Reviewer intake; Architect/Orchestrator sections state Manager gate/ordering retention; Architect/Orchestrator/Manager sections cover leaf stages, landing order, message addressing/waiting/files, closeout recovery, task-edit projections and permission-notice relays; all-role text covers canonical `role_start`/`role_message` binding, coordination-owner choice and canonical role starts. Audience markers do not transfer Manager work or create a new authority.

The Worker reports listed final-check results and their code tree to both the Manager and the Reviewer. The Manager uses the report with both verdicts at the gate, with targeted results beside the original run after repair.

## Evidence

The file's sidecar retains the realization entries for its current anchors.

## Canonical Source Ownership

The byte-equal package copy is a distribution carrier, not an independent role, task or permission authority. Whole-file source evidence does not certify inherited statements, execution, grading or the whole card.
















- The authored source owns this contract; the distribution copy is not a separate authority. [2]







- Current coordination text keeps exact role/task bindings all-role, scopes individual stage starts, direct peer handovers, messaging, receipts and closeout-recovery/permission links to coordinating roles, and scopes the first Reviewer intake and admitted-notice boundary to Manager; audience markers do not create another owner. [3]




- Current coordination separates coordinating-role stage-start and seat/message boundaries from Manager-specific first Reviewer intake and notice duties. Worker starts at build, Reviewer at freeze and Curator after code PASS; the recipient reads the exact object and the sender does not resend a held message. [4]


- A Manager receiving intent-review-open waits for the Architect's go and never retries the start. [5]


- Normal leaf stages start individually: Worker at build, Reviewer at freeze and Curator after code PASS; required notices reach Manager before direct peer handovers. Messaging resolves one live seat or refuses ambiguity. A message to a recipient already in a turn may be held until that turn ends, and a recipient at a permission prompt is never sent a message, because that would answer the permission. The product's active sweep or ended-turn drain delivers admissible held work without sender resubmission. CODE and MEMORY keep separate recorded counts under the settings limit and recorded extra-round authority. Manager retains gate and transaction ownership and relays no peer contents. [1]
