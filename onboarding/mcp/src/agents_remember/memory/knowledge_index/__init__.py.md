# mcp/src/agents_remember/memory/knowledge_index/__init__.py

## Governing Overview

[memory route overview](../overview.md)

## Purpose

**The package door of the derived knowledge index (MIK-R23).** Knowledge is text in Git (D18), and each relationship is written once, from its owner's side (D19). This package answers the reverse directions no file records — invariant to its code, test to invariant, route to families, record to what links to it, subject to its history rows — from an SQLite file derived from one memory tree and nothing else. The module docstring is the package map; the module body only re-exports.

## Code Commentary

### Logic

- The package map names `tree`, `build`, `projection`, `query`, `cache`, `budget` and `attribution`. `with_prose_companions` is public: nonexcluded onboarding Markdown and Markdown beside indexed record JSON ride as unparsed bytes for card/record comparison, never parsed JSON. The index remains derived-only and is never a write authority.

- The cache groups files by the index format, record-model revision and memory-tree key; `open_cached_index` exposes read-only reuse of an existing matching file. `budget.py` owns the working-set budget and its eviction order, and `attribution.py` owns the per-master claim recorded in a bounded sidecar and re-derived from the master's document.

- `__all__` re-exports `RecordStanding`, `RecordWriter`, and the FTS5 search surface (`ALLOWED_SEARCH_KINDS`, `DEFAULT_SEARCH_KINDS`, `FtsHit`) from `.fts` alongside the public names of those modules, so callers (`application/published_intent.py`, `mcp/tools/knowledge.py`, `cli/knowledge_index.py`) import from the package. The cache's `PrewarmOutcome` is re-exported with `CacheOutcome` and `KnowledgeIndexCache`, so the landing prewarm names the answer type through the package door.

### Conventions

- Imports are absolute (`agents_remember.memory.knowledge_index.<module>`), and `__all__` is sorted.

### Invariants And Boundaries

- No knowledge writer writes the index, and the index is never merged: it is rebuilt from the tree.

### Todos

None recorded.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The index's design authority is the coordination-root note Doc14
(`notes/ar-intent-reviewer-and-beyond/Doc14-text-canonical-knowledge-layout.md`) and the requirement
packet `MIK-R23@v1` of task `260928_maintained-invariant-knowledge`; both live outside the code and
memory repositories, so they are named here and not cited as rows.

No configured live documentation source was available for this pass.

### Repo-Internal References

The package statement and its exports.






### Cross-Repo References

No meaningful cross-repo references found: the index reads one memory tree, addressed explicitly by the caller, and nothing else.

No cross-repo boundary is crossed by this file.


- The package map and the rule that no writer writes the index and it is never merged. [1]

- Public index surface includes prose companions without making prose an indexed model. [3]


- The public lookup types include record standing and its writer projection. [5]


- The re-exported public surface, including FTS5 search kinds and `FtsHit` from `.fts`. [2]
