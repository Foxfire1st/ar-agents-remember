# mcp/src/agents_remember/memory/knowledge_index/tree.py

## Governing Overview

[memory route overview](../overview.md)

## Purpose

**A memory tree as the index reads it: its key and the bytes of its knowledge files (MIK-R23 rules 1, 2).** A tree reaches the index as a Git tree read through objects (`ls-tree` plus one `cat-file --batch`, nothing checked out; the key is the tree id) or as a working-tree directory (the key is the tree id of its *captured state*). Both end as a `MemoryTreeSnapshot`: key, source kind, location, the files the index reads and the repository when captured from Git or a working directory.

## Code Commentary

### Logic

- `is_indexed_path(path)` is the file filter: it selects JSON files under `knowledge/` and `onboarding/`, including dot-directory paths. The shared `is_excluded_from_knowledge` predicate leaves out generated `*.index.json` route caches. Files under `knowledge/census/` and opaque proof sources under `knowledge/formal-sources/` are excluded from indexed JSON paths without altering cache keys. `with_prose_companions` additionally carries nonexcluded onboarding Markdown and a knowledge record's Markdown when its indexed JSON sibling exists. Those bytes serve card/record comparison and are never parsed as JSON. Onboarding Markdown needs no JSON sibling: the source helper docstring's blanket sibling restriction is broader than its executable branch. Other files contribute to the key only.
- `git_tree_snapshot(repository, revision)` resolves `revision^{tree}`, lists it with `read_git_tree_bytes`, and reads every indexed blob with one `kernel.git_command.read_git_blobs_bytes` call, bytes unchanged.
- `MemoryTreeSnapshot.blob_ids` records the Git blob each indexed path was read from; `blob_id(path)` answers that recorded id, or derives the bytes' own hash for a snapshot built without one. The parse store keys an entry by this id and the path.
- `directory_snapshot(directory)` refuses a directory outside a Git working tree, then captures: `_capture` copies the repository's own index (for its stat cache) into a temporary directory, selectively clears `assume-unchanged` and `skip-worktree` on the copy (`_clear_index_flags`, one `update-index` per flag because it applies only the last such option), runs `git add --all -- .` and `git write-tree [--prefix=…]` with an isolated index and object directory whose alternate is the real object database, and lists the captured tree. A path that sparse checkout leaves out keeps its committed blob in the capture (`_captured_bytes` reads it through objects); a file absent without that flag is captured as deleted (MIK-R74 rule 5). It then reads the files from disk and checks each against its captured blob id (`_blob_id`, SHA-1 or SHA-256 by the tree id's length); a mismatch retakes the capture, up to three attempts, and then raises `MemoryTreeError`.
- `directory_key(directory)` is the capture alone, without reading files — what the cache uses to decide reuse.

### Conventions

- All Git goes through `kernel/git_command.py` (`run_git`, `run_git_with_isolated_index_and_objects`, `read_git_tree_bytes`, `read_git_blobs_bytes`), per the single-owner rule for Git argv.

### Invariants And Boundaries

- **Computing a key changes nothing in the repository**: the temporary index and every object the capture writes live in a disposable directory, and the real index keeps its flags.
- The capture honours `.gitignore` as a commit would, so identical content gets an identical key and ignored caches (`overview.index.json`) never reach it.
- A snapshot's bytes belong to its captured tree key. The associated repository lets the index verify the exact reviewed bytes named by a retained review fact.
- An index flag never hides an edit from the key.
- **A file rewritten in the second the index was written is never answered from its old content (L37,
  INV-656CYW).** `_capture` copies the repository's index with `kernel.git_command.copy_git_index`, which keeps the
  index file's modification time. Git compares such a file by content, and it recognises it by the entry's time
  not being older than the index file's own time. A plain copy is a new file with a new time, under which Git
  trusts every entry's recorded stat data; with the time kept, a same-size rewrite in that second changes the key,
  and the cache builds a new index for it.

### Todos

None recorded. Sparse-checkout absence keeps the committed blob (MIK-R74 rule 5); ordinary absence is still captured as deleted.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The index's design authority is the coordination-root note Doc14
(`notes/ar-intent-reviewer-and-beyond/Doc14-text-canonical-knowledge-layout.md`) and the requirement
packet `MIK-R23@v1` of task `260928_maintained-invariant-knowledge`; both live outside the code and
memory repositories, so they are named here and not cited as rows.

No configured live documentation source was available for this pass.

### Repo-Internal References

The filter, the two readers and the capture.


- Snapshot selection retains nonexcluded onboarding Markdown and indexed-record Markdown companions as comparison bytes. [11]



- Source and key cases: directory and Git tree agree, a historical tree needs no checkout, the key is the captured tree id and content-only, capture writes nothing, a plain directory has no key. [7]
- Index flags cannot hide edits from the key. Directory and Git snapshots retain the workflow card and sidecar under a dot directory, and the index resolves its realization while excluding generated route caches. [8]

- A rewrite in the second of the index write changes the key, and the cache builds a new index. [10]

### Cross-Repo References

No meaningful cross-repo references found: the index reads one memory tree, addressed explicitly by the caller, and nothing else.

No cross-repo boundary is crossed by this file.

- The two sources, the captured-state key and what the capture never writes. [1]
- The indexed JSON filter uses the validator’s route-cache exclusion, includes dot directories under knowledge or onboarding, and excludes `knowledge/census/` and opaque `knowledge/formal-sources/`. [3]




- Snapshots captured from Git and from a working directory both carry the associated repository. [13]
- The snapshot value and the read error. [2]
- The Git-object reader: one batch read, nothing checked out. [4]

- The directory reader and its key, with the blob-id check and retry. [5]
- The isolated capture and the index-flag clearing on the scratch copy. [6]
- The capture copies the index with its time. [9]
