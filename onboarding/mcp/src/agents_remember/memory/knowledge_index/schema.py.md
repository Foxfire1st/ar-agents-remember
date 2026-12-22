# mcp/src/agents_remember/memory/knowledge_index/schema.py

## Governing Overview

[memory route overview](../overview.md)

## Purpose

**The index's own `ix_*` tables (MIK-R23 rule 3) and its format name.** The index file holds the eight logical tables the projection fills alongside these lookup tables, so the existing read code runs over the index unchanged. `INDEX_FORMAT` is `ar-knowledge-index/v9` and `RECORD_MODEL_REVISION` (`2`, indexing live `AssumptionRecord` fields into `ix_fts` while excluding retired `ASM-*` records) names the parsed record model; a cached file of another format or record model is rebuilt.

## Code Commentary

`INDEX_DDL` creates `ix_meta` (name/value: format, modelRevision, key, source, location, state, converted, builtAt, and servingDigest when the building process has a loaded identity), `ix_problem`, `ix_record`, `ix_entry`, `ix_member` and `ix_route`

Under `ar-knowledge-index/v9`, `ix_revision` stores a `consolidation` column recording what a consolidation pass did with the revision it read, `ix_formal_package`, `ix_formal_claim`, and `ix_formal_edge` (with reverse index `ix_formal_edge_target` on `(target_kind, target_id)`) store strict formal verification rows and edges, and `ix_fts` (`record_id UNINDEXED, kind UNINDEXED, title, statement, conditions, applicability, tokenize='porter unicode61'`) indexes live records (including live `FCL-*` and `PPK-*`) for FTS5 keyword search alongside `ix_link`, `ix_history_row`, and `ix_revision`. The revision table uses the record and revision as its key and carries standing and writer attribution. History rows are keyed `(path, id)` (MIK-R74 rule 4): two closed files may hold the same row ID, and both are indexed. Secondary indexes cover the reverse lookups. Every regular `ix_*` table is `STRICT` while `ix_fts` is an FTS5 virtual table; each record, entry and row keeps its canonical JSON `document` so a lookup returns what the file recorded.

### Invariants And Boundaries

- Nothing here is authored: every row is a join over recorded fields of one tree's files, and deleting the file loses nothing.

## Evidence



- History rows are keyed by file and ID [7]


- The index format name a cached file must carry is `ar-knowledge-index/v9`. [5]
- The `ix_*` tables (including strict `ix_formal_package`, `ix_formal_claim`, `ix_formal_edge`), reverse lookups (`ix_formal_edge_target`), and `ix_fts` virtual table are defined in `INDEX_DDL`. [6]


- The derived revision table keys each row by record and revision. [8]

- `RECORD_MODEL_REVISION` is `2` so cached SQLite indexes rebuild cleanly to index live `AssumptionRecord` fields into `ix_fts` while excluding retired `ASM-*` records. [9]
