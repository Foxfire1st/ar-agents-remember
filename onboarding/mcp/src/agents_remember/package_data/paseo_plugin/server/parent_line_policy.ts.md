# mcp/src/agents_remember/package_data/paseo_plugin/server/parent_line_policy.ts

## Governing Overview

[Native Paseo plugin](../overview.md)

## Purpose

Decide whether a turn end the plugin leaves alone still owes the parent its line. A parent is told of a child's end only when the end concerns it; this module holds that one decision for the ends that are not silent.

## Code Commentary

`leftAloneEndOwesLine(reason, handoff, hostFactsUnavailable)` answers from the left-alone reason alone. A permission wait owes nothing. A reason that starts `outcome-` (a failed, cancelled or unreported turn) owes the line, because such a turn cannot report itself. Any other reason owes the line only when the host's facts are unavailable and the turn holds no hand-off, since the plugin then cannot judge the end and the line is the safe act. Every other left-alone end — a hand-off to anyone, a reply to a waiting sender, a running subagent, a child in a turn, a closed or archived seat — is the leaf's normal flow and owes nothing.

## Boundaries

The module does not decide silence, read the host or send anything. A silent end, an `IDENTITY MISMATCH:` end and a declaring end are decided in `turn_ended.ts` and `declared_end.ts` before this question is asked; a delivered return to the parent still suppresses an owed line there.

## Relationships

`turn_ended.ts` calls it from `noteTurnEnded` for every role and writes the end's row through `turn_log.ts`, marked `parentLine: "none"` when nothing is owed. `turn_ended.test.ts` walks each case.

## Evidence

- A permission wait owes no line, a turn that did not complete owes it, and any other left-alone end owes it only when host facts are unavailable and the turn holds no hand-off. [1]
- Every case of the rule is exercised through the real turn-end decision, each no-line end with its row. [2]
