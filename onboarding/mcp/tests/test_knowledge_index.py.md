# mcp/tests/test_knowledge_index.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

**MIK-R23 rules 1–5 and the Failure rule: sources, key, answers, partial state, cache and the `knowledge-index` command.** The main fixture builds a real memory tree in a real Git repository (`write_review_tree`) and indexes it through the public cache, so the key, capture and Git-object reads use production code. Source includes the two-value index-flag parameterization, root-route, duplicate-history-row and sparse-checkout cases; this card does not claim a fresh collected-case count.

## Code Commentary

### Logic

- **Sources and key:** a working tree and its Git tree index to the same key and answers; a historical tree is read through objects without a checkout (HEAD and status unchanged); the key equals `HEAD^{tree}` when clean, `git stash create`'s tree when edited, is restored by reverting, is equal for an identical copy, and ignores an ignored `overview.index.json`; capturing writes nothing (index bytes, object set and status unchanged); a plain directory has no key. A path sparse checkout leaves out keeps its committed blob in the capture and is never captured as deleted (rule 5).
- **Answers:** path lookups, the invariant answer (code, tests, families, links, history), family members and routes with routes answering their families, a family routed at the root route `.` governing both a root-level file and a deep file (MIK-R04, added by leaf 260928-MIK-L04 for review R3-1), incoming links, and history rows by subject and by leaf (the index query moved here from MIK-R07). Two closed files may hold one row ID, and a lookup names both (rule 4).
- **Freshness and failure:** an edited working tree is never answered from the previous content; a file failing its schema marks the index `partial` and is named; an unconverted tree indexes empty and says so.
- **Cache:** the tests cover reuse, rebuilding a corrupt file, and recreating the index, usage marker, per-destination `.<destination stem>.build.lock` and `.evict.lock` after deleting the quiescent cache directory. They also check the age pass and the working-set budget's over-budget removal, refusal before creating a cache inside a Git working tree, detection of edits under either Git index flag, and the recorded format, record-model revision and key. A built index leaves the parse store's `parses.store` file and its `.lock` beside the index files; the test's expected-file allowance admits both.
- **Command and filter.** The tests expect JSON and exit 0 for a complete index and exit 1 for a
  partial index, and the report names the namespace and the loaded build's serving digest as metadata. The command also prints the cache's `budget` block: the 16 GiB total, the 2 GiB guarantee, the 4 GiB ceiling, a zero shortfall, and the file it built as the unattributed share because an operator command serves no task context. A build reports its `parseHits`, `parseMisses` and `parseCacheBytes` beside those counts. Directory and Git snapshots retain both files of the workflow card under a dot
  directory. The Git index resolves the sidecar realization. The index selector excludes route
  caches, census files and Markdown from ingestion.
- **A rewrite in the second of the index write (L37, INV-656CYW):**
  `test_a_rewrite_in_the_second_of_the_index_write_is_never_answered_from_the_old_content` rewrites a record in
  place, same size, in the second the repository's index was written (`rewrite_in_the_second_of_the_index_write`).
  The directory key changes, the cache builds a new index that holds the rewritten statement, and the control
  without a rewrite still reuses its index.

### Conventions

- The `memory` fixture writes the review tree and commits it; the `cache` fixture places the cache under `tmp_path`, outside the repository.

### Invariants And Boundaries

- The key, capture, historical-read and freshness cases drive real Git state.

The earlier card at memory snapshot `81cfe4a8` recorded the coverage judgment:
“Each packet obligation has a case that drives real Git state, not a stub.” This
retains that earlier judgment; the present source account names the cases it
inspected and supplies no new packet-wide verdict.

The earlier card's command account also named exit statuses `0/1/2`. The CLI owner
(`mcp/src/agents_remember/cli/knowledge_index.py`) still returns `0` for a complete
index, `1` for a partial index and `2` when memory is unconverted or cannot be
read. The test module's current command case explicitly asserts only `0` and `1`.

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

The cases.

- The fixtures: a committed review tree and a cache outside it. [1]
- Sources and key. [2]
- Answers. [3]
- A family routed at the root governs every path. [4]
- Freshness, partial state and an unconverted tree. [5]


- Cache, flags and format. [6]



- The command checks index exit status. Directory and Git snapshots retain the workflow card and sidecar under a dot directory and the index finds its realization. The selector excludes the route cache, census and Markdown. [7]



- A rewrite in the second of the index write is never answered from the old content. [9]

### Cross-Repo References

No meaningful cross-repo references found: every case builds its own repository under `tmp_path`.

No cross-repo boundary is crossed by this file.

### Repo-Internal References (continued)

- The `unit-regression` lane selects `mcp/tests/test_knowledge_index.py`. [8]
