# mcp/src/agents_remember/memory/knowledge_index/parse_cache.py

## Governing Overview

[Governing overview](overview.md)

## Purpose

Keeps each successfully parsed memory document in a bounded persistent store as one `parses.store` file inside the derived-index cache directory, keyed by the Git blob it was read from, its path and the record-model revision, so a later build reuses the parse instead of repeating it.

## Code Commentary

`ParseCache` opens `<index cache directory>/parses.store`, one file inside the cache directory, and declares `PARSE_CACHE_FORMAT` (`ar-parse-cache/v1`) in a `pc_meta` row; its write lock is `<index cache directory>/parses.store.lock`. A file of another shape or format is dropped and rebuilt.

`get(blob, path, digest)` answers a stored `FileModel` only when the key exists, the stored source digest equals `digest`, the stored schema is the one the payload's model declares, the payload restores one of the knowledge-file model classes, and the set of fields the model supplied equals the stored set. Any failed check is a miss; the entry is not reused and the document is parsed.

`put(blob, path, digest, document)` stores the payload with its schema name, digest, supplied-field set and retained size. A model class the store cannot name is not kept.

`flush()` commits and then evicts the least recently used entries until the retained bytes are at or below `max_bytes` (default 1 GiB). Writes and eviction take one per-store `exclusive_file_lock` on `<index cache directory>/parses.store.lock`, with the same capability and 60-second timeout fallbacks as the index cache's per-destination lock.

`_DocumentUnpickler` admits only classes under `agents_remember.models.` plus a fixed set of scalar types, so a corrupt or foreign payload cannot run code. Any store failure — open, read, write, lock, payload — is logged and answered as a miss; `_fail` marks the store unusable for the rest of the build, and the build parses every document.

## Relationships

`build.parse_tree` consults the store through `_reader`, after the reviewer child's in-process memo and before parsing. `KnowledgeIndexCache._build_temporary` opens the store for a cache build and closes it when the build ends. The store is one `parses.store` file inside the index cache directory, so the cache's `*.sqlite` enumeration does not take it for an index and no pass of the working-set budget counts it; it has its own write lock and retained-byte bound, and the two stores are reclaimed independently.

## Boundaries

- The store is not an index and holds no derived rows. The index format, schema and answers do not depend on it.
- It never supplies a document under another blob, path, record-model revision, source digest or supplied-field set.
- A store failure is a miss, never an error; it cannot fail a build.
- The bound is in retained document bytes, not including SQLite overhead. The store evicts on its own writes and nothing else has to run for it to stay bounded.
- A model the store cannot name, and a document that failed to parse, are not stored.
