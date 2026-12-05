# mcp/tests/test_l2_it3_authoring_fixes.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Verifies regressions for dependent `stands_on_patch` rerun idempotency and malformed-shape guards, dependent link-failure cascade suppression, write-time scoped `touched_record` history enforcement, and retired-record `keep` semantics.

## Code Commentary

Proves same-handoff `stands_on_patch` reruns (including extended reruns, sequential sibling handoffs, target-reusing `remove`/`update` sequences, and chained target-reusing updates) are byte-identical and re-capture live tip `C` via base-validated sink-first fallback while failing closed on ambiguous conflicts, heading collisions, typo collisions, and leaf-created dependents without a base (`test_fix1_*`, `test_target_reusing_*`). Also proves malformed non-list/non-mapping `stands_on_patch` shapes refuse cleanly across all writer routes without uncaught exceptions, broken dependent symbol links emit only the link-resolution refusal with zero `file.blob` cascade (`test_fix2_*`), updated base decisions and facets require matching `changed`/`retired`/`no_impact` history rows while new records and weaknesses stay exempt and unreadable scoped sides emit a visible `WriteReport.notes` warning (`test_fix3_*`), and `records[] + keep` permits explicit retirement of active records while refusing retired base records without explicit `status` (`test_fix4_*`).

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`. Targets `stands_on_patch.py`, `record_keep.py`, `authoring.py`, `deferrals.py`, `history_check.py`, `writer.py`, and `predicates.py`.

## Evidence

- Proves target-reusing `remove`/`update` and chained `update` reruns are idempotent via base-validated sink-first fallback and refuse conflicts. [1]
- Proves malformed `stands_on_patch` shapes refuse fail-closed without uncaught exceptions across every route. [2]
- Proves broken dependent symbol links emit only the link-resolution refusal with zero `file.blob` cascade. [3]
- Proves updated base decisions and facets fail fast without matching history dispositions while new records and weaknesses remain exempt. [4]
- Proves `records[] + keep` admits active-record retirement and refuses updating retired base records without explicit `status`. [5]

## Citations

- Proves target-reusing `remove`/`update` and chained `update` reruns are idempotent via base-validated sink-first fallback and refuse conflicts. \[1] [1]
- Proves malformed `stands_on_patch` shapes refuse fail-closed without uncaught exceptions across every route. \[2] [2]
- Proves broken dependent symbol links emit only the link-resolution refusal with zero `file.blob` cascade. \[3] [3]
- Proves updated base decisions and facets fail fast without matching history dispositions while new records and weaknesses remain exempt. \[4] [4]
- Proves `records[] + keep` admits active-record retirement and refuses updating retired base records without explicit `status`. \[5] [5]
