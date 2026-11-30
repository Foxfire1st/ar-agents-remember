# mcp/src/agents_remember/memory/knowledge_index/cache.py

## Governing Overview

[memory route overview](../overview.md)

## Purpose

**The index cache keeps one SQLite file per index format, record-model revision and memory-tree key, outside Git working trees.** Loaded builds share the files named `<format>+<model-revision>--<tree-key>.sqlite` in one directory — by default `<coordination-root>/runtime/knowledge-index/` — and reuse a file that matches its tree key, index format and record model; a code change reuses the file, while a format or model change builds a new namespace. A build also reads and fills the persistent parse store at `<directory>/parses.store`, one file inside the cache directory with its own `.lock`, which keeps parsed documents for the next build. The cache holds a working-set budget: a 16 GiB total with a 2 GiB guarantee and a 4 GiB ceiling for every active master, attributed per `<repo>/<master>` in a small sidecar beside each index. When the total exceeds the budget it evicts files only retired or completed masters hold first, then the least recently used files of active masters above their ceiling, then the least recently used files across active masters, never taking an active master below its guarantee, and reports a shortfall it cannot fit. It refuses any location inside a Git working tree.

## Code Commentary

### Logic

- `KnowledgeIndexCache(directory, max_age_seconds=…, budget=…, master=…)` first walks up to the nearest existing ancestor of `directory` and runs `git rev-parse --is-inside-work-tree` there; inside a working tree it raises `MemoryTreeError` **before** creating anything, so a refused location leaves no directory behind. Otherwise it creates the directory and keeps the one `WorkingSetBudget` it was given.
- `for_directory(directory)` recomputes the tree key (`directory_key`) on every call, reuses the file for that key when it opens as that key's index, and otherwise builds from `directory_snapshot`.
- `for_git_tree(repository, revision)` resolves `revision^{tree}`, reuses or builds from `git_tree_snapshot`.
- `misses_shared_index(repository, revision)` answers whether the tree has no reusable shared index without capturing, refreshing usage or building; a cache without a loaded source digest answers false.
- `_reuse(key)` opens `KnowledgeIndex(path, expected_key=key)`; a mismatch is treated as absent. Reuse refreshes a zero-byte `.sqlite.used` marker while preserving the index bytes and timestamps.
- A cold known-build lookup elects one builder per resolved destination in the process. Other callers wait, then recheck reuse, or receive the builder’s error. A later lookup can try again. The builder takes the destination's own lock file (`.<destination stem>.build.lock`) and rechecks reuse under it, so two destinations build at once while callers for one destination take turns. Installing the finished temporary file and evicting take one directory guard (`.evict.lock`) that never covers a build. If a lock cannot exclude or acquisition takes 60 seconds, process-local coordination still applies. The builder atomically installs the finished temporary file, evicts, and opens the result with its key. The temporary build opens the parse store as `<directory>/parses.store` inside the cache directory and closes it when the build ends; the store is a separate bounded file with its own `.lock`, not an index, and the working-set budget counts only the index files.
- `evict(keep=…)` removes files unused longer than `max_age`, then hands the survivors and the just-used file to `plan_eviction`: files no active master holds go first, then the least recently used files of active masters above their ceiling, then cross-master least recently used, never below an active master's guarantee. The file just built or opened is kept. A shortfall the guarantees cannot fit is reported by the pass. Eviction removes a recognized temporary file only when its builder PID is known to be gone. Registered local files and files with live or indeterminate PIDs stay.
- `_reuse` and `_build` record the serving `master` claim in a bounded `<index>.masters` sidecar, on a hit and after the rename; a cache opened with no master records nothing and its files are reported unattributed. `_resolver` re-derives each distinct master's state from its own document once per pass, so a master that completed after its indexes were cached is reclaimed first.
- `report()` stats the directory and reads the small sidecars only — no index is opened, built or evicted — and states the total, the budget, each master's usage with guarantee, ceiling and state, the unattributed bytes, the shortfall and the last pass's decisions.
- A cache object captures the loaded source digest at construction and selects the shared namespace from the index format and record-model revision. Without that digest, it uses a private UUID namespace and never reuses a file. Private files support dataset reopening and participate in the same eviction.
- `open_cached_index` opens the shared namespace's existing index only when the process has a loaded build identity, and writes no usage bookkeeping.
- `last_outcome` (`CacheOutcome`: key, reused, build report, namespace, serving digest) records how the last lookup was served.
- `prewarm(repository, revision)` builds one Git tree's index ahead of its first read. It answers `PrewarmOutcome` (`ran` / `skipped` / `failed`, with reason, key, bytes, seconds and detail), never raises, and takes the cold read's own path: the destination's build lock, a temporary file renamed under the directory guard, the master attribution and the same eviction pass. Its one added rule is admission: the built file must fit the budget's free room, so a prewarm never evicts another entry, breaks an active master's guarantee or leaves the cache over its total. A process without a loaded build identity skips as `no-servable-build` before any build because its private namespace would make the entry unreadable.

### Conventions

- The chosen spellings are named constants: `CACHE_DIRECTORY_PARTS` (`runtime/knowledge-index`), `DEFAULT_MAX_AGE_SECONDS` (14 days), and in `budget.py` `DEFAULT_MAX_BYTES` (16 GiB), `DEFAULT_PER_MASTER_GUARANTEE_BYTES` (2 GiB) and `DEFAULT_PER_MASTER_CEILING_BYTES` (4 GiB).

### Invariants And Boundaries

- **A pass never reclaims a live master below its guarantee**: a master whose document cannot be read stays active, and a total whose guarantees do not fit is reported as a shortfall rather than resolved by taking an active master's last files.
- **Attribution is a hint, never a read dependency**: a missing, foreign or torn `.masters` sidecar costs an eviction preference or a rebuild at most.
- **An index is never placed where it could be staged or committed**: a cache directory inside any Git working tree is refused.
- An edited working tree is never answered from the previous content: the key is recomputed on every lookup and the opened file is checked against it.
- **A speculative prewarm never evicts**: its entry is admitted only within the budget's free room, and a refused attempt leaves the next open building on its own.
- SQLite indexes can be rebuilt from their source trees. Keep the cache directory and its empty per-destination `.<destination stem>.build.lock` and `.evict.lock` files in place while any process can use the cache: removing a lock file would let two callers hold two different files for one resource.
- **The parse store is not an index.** It has its own write lock and its own retained-byte bound, its failure is a miss that falls back to parsing, and it never supplies an entry whose blob, path, record-model revision, source digest or supplied fields do not match.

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

The cache location, the reuse-or-build rule and eviction.



- Eviction by age, then size, keeping the file just built.
- Reuse selects the current format and record-model namespace with the matching tree key; builds publish through a temporary file and rename.

### Cross-Repo References

No meaningful cross-repo references found: the index reads one memory tree, addressed explicitly by the caller, and nothing else.

No cross-repo boundary is crossed by this file.

- The cache contract covers location, key selection, freshness, eviction and quiescent regeneration.
- A location inside a Git working tree is refused before anything is created.  Anchor: "inside a Git working tree"


- The chosen location and eviction defaults. [2]


- Directory lookups derive the current key, and Git lookups resolve the requested tree before both enter the shared cache lookup. [4]



- Reuse selects the current format and record-model namespace with the matching tree key, and a loaded build's digest is only metadata; builds publish through a temporary file and rename. [6]




- The cache tests cover reuse, rebuilding after corruption or quiescent directory deletion, eviction, and refusal to create a cache inside a Git working tree. [7]


- An edited working tree is never answered from the previous content. [8]
