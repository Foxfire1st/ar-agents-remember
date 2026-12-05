# skills/l-01-agent-lifecycles/reference/curator/worklist.md

## Governing Overview

[overview](../../overview.md)

## Purpose

The Curator's rules for answering the persisted leaf worklist: pointers to the writer's row and evidence procedures, and the meaning of the returned worklist and gate blocks.

## Code Commentary

The first section links the hand-off templates at each action: the writer's input sections before answering a history row or grouping changed paths, reconsideration of a rejected alternative before answering a reconsideration candidate, invariant entries before attaching a document-local invariant, replacing evidence or authoring a test proof, and realization rationale and role before correcting a target in a rerun (which replaces this leaf's entry while keeping its identifier). The hand-off ingestion template links back to the response-block section.

For leaf intake, `## Worklist and gate response blocks` directs Curators to start with `knowledge_read(view="curation_bundle", contractPath=...)` as the prepared single-call reading aid over the leaf worklist, opening `markdownReport` first and falling back to the lossless `report` JSON for diffs clamped over `4096` bytes or full metadata; its `worklistDigest` matches the computed worklist 1:1 without modifying `.git/objects` or persisting `<enclosure>/knowledge-worklist.json`. During authoring, `knowledge_write` resolves absent or stale `<enclosure>/knowledge-worklist.json` on demand in memory without persisting it (while still refusing unreadable files); after `knowledge_write(commit: true)`, run full `memory_quality_check` (which covers converted integrity), and when `qualityChecklistStatus="ready-for-closeout"` and `checklistStatus="coherence-required"`, run `curator_coherence` `prepare` -> `publish` -> `validate` and stop once `validate` returns `state="valid"` and `closeoutReady: true` without re-running `memory_quality_check` unless code or memory changed (or assessments need rendering). The persisted worklist and the full memory-quality result in its log are read together; the bounded MCP answer names artifacts rather than inlining the blocks. `knowledgeWorklist` summarizes the computed worklist (`state`, `path`, `digest`, `itemCount` of all items including satisfied ones, `itemsByKind`, `incomplete` inputs) and is not proof that items are answered; an absent block is neither a pass nor an empty result. `knowledgeGate` judges the exact paired candidate and current satisfying rows and reports `state` (`pass` or `refused`), owner, worklist identity and finding, open-item, incomplete, violation and report-only counts. Its subtotals are not summed into a verdict, report-only observations are not blocking, a closeout refusal is `knowledge-gate-refused`, and a changed candidate needs its own exact-tree check.

## Evidence

- Row, reconsideration, invariant-entry and rationale-correction procedures are reached through the hand-off templates. [1]

- Leaf intake starts with `knowledge_read(view="curation_bundle", contractPath=...)` (`markdownReport` first, lossless `report` JSON fallback) matching `worklistDigest` 1:1; `knowledgeWorklist` summarizes the computed worklist and is not a verdict, and an absent block is not a pass. [2]

- The gate block's fields, and the rule against summing subtotals or counting report-only observations. [3]

- The hand-off ingestion template links the response-block section. [4]
