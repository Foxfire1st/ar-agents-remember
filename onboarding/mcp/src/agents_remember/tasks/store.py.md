# mcp/src/agents_remember/tasks/store.py

## Governing Overview

[tasks/overview.md](overview.md)

## Purpose

Read and write one or more task documents: the JSON is the source, the markdown a render.

## Canonical task bytes in actual-read evidence

`read_task_doc` reads JSON bytes once, records their digest/path through the generic source-read observer, including explicit absence and unreadable failure identities, and parses those same bytes after strict UTF-8 decode and the prior universal-newline normalization. There is one task reader and no opt-in observer or compatibility loader. Both maintenance-scope and declared-effects reads therefore contribute their consumed data to leaf-view identity validation, including conflicting repeated reads. JSON remains authoritative; writers, rollback and publishability behavior stay with their existing owners.


- The canonical task parser records the original bytes it consumes. [7]

## Code Commentary

### Logic

`write_task_doc(task_root, doc)` delegates through `write_task_docs` to
`write_task_doc_batch([(task_root, doc)])`. The batch form accepts documents under distinct task
roots, creates each root, prepares every JSON payload
(`model_dump_json(by_alias=True, exclude_none=True, indent=2)`) and rendered markdown
string before any write, rejects duplicate JSON/markdown output targets, snapshots every prior
destination byte-for-byte, then publishes through the kernel's atomic-write primitive. If a write
raises, it restores every prior file (including prior absence) before re-raising; this is
exception-failure rollback across roots, not a claim of multi-file crash atomicity.
`read_task_doc(json_path)` loads via
`model_validate_json` — the markdown is never parsed back. `doc_stem(doc)` is `task`
for a `light` **or `master`** document and `<slug>` for a `subTask`; `json_path_for` /
`markdown_path_for` derive the sibling `.json` / `.md` paths in the task folder.

Before rendering, `write_task_doc_batch` builds an exact candidate JSON-path override map for the whole prepared batch. For an ordinary master (`kind == master` and not `is_sprint`) it calls `load_master_children` on explicit nonempty listed files, prefers matching prepared overrides, skips OSError/ValueError/ValidationError child failures, accepts only subTask children keyed by their id, and supplies `derive_master_order` to the renderer. Sprint/non-master documents receive no master Order. The derivation returns None unless a same-number listed subTask has a nonempty waitsFor; row status remains the authoritative Order status. This introduces named-child read cost, not a corpus census or waitsFor permission check. Prepared parent/child writes see candidate dependency bytes rather than stale disk data.

> **Retained historical source account — superseded by the current contract:**
> Since 260831-CCR (commit `99dc249b`) the batch writer refuses to publish a document whose route
> review carries a missing or stale task intent: `_require_publishable_task_document` (line 221)
> runs on every document before the batch prepares target paths and calls
> `require_task_intent_identity(review.taskIntent, owner="route-review",
> next_action="record_route_review")` (line 225-227). A legacy review with no canonical identity can
> therefore no longer be written back to disk as current task truth.

Current store gate: for a route-review-bearing document, `_require_publishable_task_document` calls `require_task_intent_identity` with owner `route-review` and next action `record_route_review`. This checks canonical identity presence/shape; it does not recompute current normative intent or compare against it. Missing canonical identity still blocks publication. Fresh-currentness belongs to the owners that compute/compare intent, not this store gate.

### Invariants And Boundaries

- Each destination replacement is atomic; the JSON is authoritative and the markdown is always a
  fresh render. A multi-document batch adds exact rollback for raised publication failures.
- Batch writes prepare all payloads before replacing any file. The duplicate-target guard is necessary
  because leaf/master coupled writes would otherwise risk overwriting one prepared document with another.
- Reads go through `model_validate_json`; never reconstruct a document from markdown.
- A document carrying a route review without canonical task intent is not publishable; the store
  refuses before any file is touched.

## Publication rollback helper

`restore_task_doc_sources` restores an accepted JSON/Markdown source set when its derived-file publication fails, so a failed task-document copy refresh leaves canonical sources as they were.

## Publication-time grant snapshot

Markdown publication reads the external grant census once per batch and coordination-root/repository/task key, then reuses that batch-local value; the next batch reads again. Absent/unreadable display evidence does not block authoring. Grants are never serialized into canonical task JSON, and rendered Markdown is only a publication-time annotation snapshot, not direct permission. Exact JSON actual-read evidence, task-intent publishability and exception rollback stay intact; rollback is not crash atomicity.

## Evidence

### Repo-Internal References



- The TaskDocument class is the JSON-primary schema the store serializes with aliases/exclude_none and reads through model_validate_json. [1]




- Every prepared write renders Markdown from the candidate and supplied contexts; ordinary masters receive derived Order from explicit listed children and batch overrides. [2]





- Application publication batches the leaf and resolved parent when sync changed or waitsFor was explicitly supplied by create/replace/set_field; parent accepted source bytes are required. [3]



- Publishability gate refusing legacy review intent. [4]
- The shared identity rejection seam it calls. [5]


## 260815-DAG-L12 Title Threading

`write_task_docs` and `write_task_doc_batch` gained the optional `graph_titles` keyword (L12-R1/R4): the batch passes it to `render_markdown` for every document that carries an `executionGraph`, so a sprint's `task.md` mermaid boxes are labeled with real master/leaf titles at publish time. `write_task_doc` delegates through unchanged; the atomic prepare/publish/rollback contract is untouched.


## 260821-CLIVE Final Store Contract

The current source seams include `TaskDocSourceSnapshot`, `TaskDocSourceReadError`, and `doc_stem`.
Exact task-document bytes and absence are explicit publication inputs so stale before-state fails
precisely. The store now also owns rollback-safe write-plus-remove mechanics, but it still does not
compute projection blast radius or publish refresh effects; those remain application concerns after
canonical task publication.

### Reconciled Source Evidence

- The current module exposes `TaskDocSourceSnapshot`, `TaskDocSourceReadError`, `doc_stem` at this ownership boundary. [6]

## 260821-CLIVE Atomic Parent-Write And Child-Removal

`write_task_docs_and_remove` publishes prepared task documents and removes exact sibling source
paths as one rollback-safe file set. It forbids write/removal overlap, snapshots every touched path,
and restores exact prior bytes if any replacement or unlink fails; a rollback failure is loud.
The surrounding task-publication CAS provides serialization. This prevents discard-unstarted from
exposing a parent audit without removal or deleting the child without the audit.

## CCR-R02@v2 Publishability Boundary

Per `requirements/CCR-R02-v2-normative-task-intent-identity.md`, newly published containers must
carry the exact canonical intent identity and writers may not emit the sentinel. The batch writer
enforces this for route-review-bearing documents, so a legacy review cannot be persisted as current.


- Markdown grant lookup caches one census per batch task key and reads anew for the next batch; prepared candidate overrides and explicit child Order reads are separate inputs/costs. [8]
