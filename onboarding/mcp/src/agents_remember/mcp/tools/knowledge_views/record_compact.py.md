# mcp/src/agents_remember/mcp/tools/knowledge_views/record_compact.py

## Governing Overview

[MCP Tool Payload Adapters](../overview.md)

## Purpose

Owns list bounding and `compact=True` projection for the mounted `knowledge_read` `record` view inside the MCP tool layer, keeping large invariant, family, and dependent answers within the 5,000-token answer bound without modifying the shared `application/knowledge_reader/truth.py::record_view` used by the dashboard.

## Code Commentary

- `bound_record_lists(answer, *, compact=False, compact_formal_evidence=None)` caps `outgoing` and `incoming` (`COMPACT_LINKS = 8` when `compact=True`, `TOOL_ANSWER_LIST_MAX` otherwise) and `timeline.events` (`TOOL_ANSWER_LIST_MAX`), recording `*Count` and `*Truncated` markers beside each list, projects `formalEvidence` via `_compact_formal_evidence` whenever `compact_formal_evidence` (or `compact` when omitted) is truthy (bounding `formalEvidence` to `GuaranteeFormalEvidence.to_compact_dict()` on `INV-*`, `FAM-*`, and `ASM-*` while preserving full run and `checkedDeclarations` details on direct `FCL-*` and `PPK-*` reads), and invokes `compact_record_answer(answer)` when `compact=True` (skipping `_without_hashes` on `record["document"]` for `formal_claim` and `proof_package` records).
- `compact_record_answer(answer)` preserves record identities, paths, locators, currentness states, counts, `timeline.sources`, and `timeline.continuation` while removing raw history documents, meaning diffs, entry documents, and 40-character blob/content hashes (`_HASH_FIELDS`):
  - **Invariant:** compacts `realizations` and `proofs` via `_compact_entry` (keeping ID, kind, invariant, path, sidecar, role, facet, state, reason, and `anchor{locator, path}`) and removes raw `document` from `membership` rows.
  - **Record document:** strips blob/hash fields from `record["document"]` via `_without_hashes` while keeping structural fields.
  - **Family (`_compact_family`):** bounds `members`, `routes`, and `staleMembers` (`COMPACT_MEMBERS = 8`) and `locations` (`COMPACT_LOCATIONS = 8`), capping each location's `entries` (`COMPACT_LOCATION_ENTRIES = 3`) projected to `{id, kind, invariant, path, state, anchor{locator, path}}`.
  - **Dependent (`_compact_dependent`, `_compact_stands_on`):** preserves `dependent["document"]` (the tracked document path string), bounds `movedLinks` (`COMPACT_MOVED_LINKS = 8`) to `_MOVED_LINK_FIELDS` without recorded/observed blob hashes or moving-commit prose, strips hashes from `deferrals`, and bounds `facet["stands_on"]` (`COMPACT_STANDS_ON = 12`) whether shaped as `{count, items}` or a bare list.
  - **Timeline (`_compact_timeline`, `_compact_event`):** keeps at most `COMPACT_RECORD_EVENTS = 5` recent events carrying `_COMPACT_EVENT_FIELDS` (recovering `path` from `after`/`before` when absent), updates `timeline.page["rowsOnPage"]`, and sets `timelineTruncated = True` when truncated.
- When `compact=False`, full `record` output preserves every full entry and timeline document unchanged.

## Relationships

- Extracted from `mcp/src/agents_remember/mcp/tools/knowledge.py::_bound_record_lists` and called by `mcp/tools/knowledge.py::_record_view`.
- Keeps compaction strictly in `mcp/tools/knowledge_views/` so `application/knowledge_reader/truth.py::record_view` remains untouched for the dashboard.
- Covered by `mcp/tests/test_knowledge_read_defaults.py`.

## Evidence

- Defines compact list caps (`COMPACT_RECORD_EVENTS = 5`, `COMPACT_LOCATIONS = 8`, `COMPACT_LOCATION_ENTRIES = 3`, `COMPACT_MEMBERS = 8`, `COMPACT_LINKS = 8`, `COMPACT_MOVED_LINKS = 8`, `COMPACT_STANDS_ON = 12`) and field/hash projection sets. [1]

- `bound_record_lists` bounds `outgoing`, `incoming`, and `timeline.events` with counts/truncation flags, compacts `formalEvidence` on `INV-*`/`FAM-*`/`ASM-*` via `_compact_formal_evidence` while keeping full `FCL-*`/`PPK-*` details, and delegates `compact=True` to `compact_record_answer`. [2]

- `_compact_family` and `_compact_location` bound family members, routes, staleMembers, locations, and per-location entries with counts and truncation flags. [3]
- `_compact_dependent`, `_compact_stands_on`, and `_without_hashes` keep `dependent["document"]` intact while bounding `movedLinks` and `stands_on` and stripping 40-char blob hashes and commit prose. [4]
- `_compact_timeline` and `_compact_event` bound timelines to five compact events while retaining `timelineCount`, `timelineTruncated`, `sources`, and `continuation`. [5]
