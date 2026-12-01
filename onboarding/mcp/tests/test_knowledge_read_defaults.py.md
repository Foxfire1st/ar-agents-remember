# mcp/tests/test_knowledge_read_defaults.py

## Governing Overview

[MCP Tests](overview.md)

## Purpose

Unit-regression suite proving BUG-R79@v1 behavior for `knowledge_read`: optional `memoryRoot` resolution and leaf-enclosure bare-`repo_id` safety, default `compact=True` on `impact` and `dependent` (preserving explicit `compact=False`), and bounded `record(compact=True)` answers across invariant, family, and dependent records within the 5,000-token answer bound.

## Code Commentary

- **Compact defaults (`effective_compact`, `impact`, `dependent`, `record`):** verifies per-view default mapping (`impact`/`dependent` default `True`, others `False`, explicit `bool` wins), verifies mounted `impact` and `dependent` return compact rows when `compact` is omitted and full rows on `compact=False`, and verifies `record` keeps its full shape when `compact` is omitted.
- **Optional `memoryRoot` resolution and safety:** verifies `contractPath` resolution and code pairing, `repo_id` resolution outside enclosures, explicit `memoryRoot` precedence over both, bare `repo_id` refusal inside a leaf enclosure (`.lifecycle/enclosure-manifest.json`), unloadable/rootless contract refusal, unknown `repo_id` and all-omitted `invalid-input` refusals, blank-selector normalization, resolved-vs-explicit answer parity, `relative_locations` computation against the resolved root, and identical continuation code-tree pairing.
- **Bounded `record(compact=True)`:** verifies synthetic large-record compaction under `count_response_tokens <= 5,000` (with `truth.record_view` untouched), end-to-end real-shaped dependent compaction keeping `dependent["document"]` and bounding `movedLinks`/`stands_on`, end-to-end large-family compaction bounding `locations`/entries/`members`/`routes`, and end-to-end real-timeline cutting on an invariant record.
- Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and as a consumer of its six shared support/fixture rows in `mcp/tests/evidence-lifecycle.toml` (source declarations, not an execution receipt).

## Relationships

- Tests `application/knowledge_read_defaults.py`, `mcp/registration/knowledge.py`, `mcp/tools/knowledge.py`, `mcp/tools/knowledge_views/read_request.py`, `mcp/tools/knowledge_views/marks_rows.py`, `mcp/tools/knowledge_views/record_compact.py`, and `application/knowledge_queries.py`.
- Complements `mcp/tests/test_kno_r07_knowledge_queries.py`, `mcp/tests/test_kno_r07_briefs_and_pairing.py`, and `mcp/tests/test_knowledge_read_fast_dependent.py`.

## Evidence

- Tests per-view `effective_compact` defaults, compact-by-default `impact` and `dependent` with explicit `compact=False` full rows, and omitted-compact full `record` output. [1]
- Tests optional `memoryRoot` precedence (`memoryRoot` > `contractPath` > `repo_id`), leaf-enclosure bare-`repo_id` refusal, error refusals, blank selectors, `relative_locations`, and continuation pairing. [2]
- Tests bounded `record(compact=True)` within 5,000 tokens across synthetic, dependent, large-family, and real-timeline end-to-end cases. [3]
