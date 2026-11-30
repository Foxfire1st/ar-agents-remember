# mcp/tests/test_knowledge_index_build_identity.py

## Governing Overview

[Tests](overview.md)

## Purpose

Checks index namespace identity, cold lookup coordination and abandoned temporary-file cleanup.

## Code Commentary

A code change that leaves the index format and record-model revision unchanged reuses the same file; a record-model bump starts a new namespace and rebuilds while the old file stays evictable. The loaded build's source digest is recorded in the file and reported with the cache entry, never used to name the file, and a file at the destination whose record-model revision differs is refused and rebuilt.

Tree-key-only and serving-digest-named files cannot be reused or migrated. An unknown build creates private files that support real knowledge reads, cannot be reused by another cache object, and participate in the common eviction.

The concurrency cases check eight readers sharing one build with the real lock, a capability error or a timeout, and two processes sharing one result through the file lock. They cover shared failure and retry, ordinary lock errors, changed keys during capture, and eviction that prunes dead-builder files while active or ambiguous files stay. The per-destination cases overlap two cold destinations under their own `.build.lock` files, answer `misses_shared_index` without building, and keep only the empty `.lock` files and the parse store's `parses.store` file after a maximum-byte eviction. The build doubles take and forward the `parse_cache` keyword, so the lock accounting counts the destination lock and directory guard as before; the store's own write lock is a different door.

## Relationships

These tests exercise `KnowledgeIndexCache`, the process serving-build identity and actual indexed read APIs. Usage-marker preservation, the age pass and the budget policy have separate tests in `test_knowledge_index_access_time.py`.

Concurrent index tests use the shared hang guard around worker joins, events and build results. The in-process thread success and failure cases check that the `_builds` dictionary and `_active_temps` set have no entries for the fixture cache directory after the threads finish.

## Evidence

- A code change reuses the index; a record-model change rebuilds it in a new namespace. [1]
- A matching build reuses its file after restart. [2]
- The serving digest is recorded in the file and reported with the cache entry, never in its name. [3]
- Tree-key-only and serving-digest names are never read and are evictable. [4]


- Unknown builds use private files for knowledge reads, and shared eviction removes their SQLite files while leaving the existing directory lock in place. [5]


## The Cache State The Build Recorded

`test_the_stage_table_reports_the_cache_state_the_build_recorded` opens one cold side and one reused side under one table and requires the rows to report `miss` then `hit`, with a build span only on the cold side.

- A cold side reports a miss and a span; the reused side reports a hit and no span. [6]
