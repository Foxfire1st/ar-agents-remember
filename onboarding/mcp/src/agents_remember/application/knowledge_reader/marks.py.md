# mcp/src/agents_remember/application/knowledge_reader/marks.py

## Governing Overview

[Owning route overview](../overview.md)

## Purpose

Read weakness anchors and derive dependent movement at the selected code tree, while sharing one open-weakness count over an already-open knowledge index.

## Code Commentary

`weakness_list` reads valid typed records in id order, filters folder, kind, open state, and optional `WeaknessRead.paths` before observing anchors through one `open_code_tree(selection.code_tree)` handle per call via `_anchor_observation` and the shared currentness owner. A stale anchor remains a readable marked row. Anchor observations are cached within the call by `(path, canonical anchor JSON)`; invalid records are skipped as validator findings. `open_weakness_counts` delegates to `open_weakness_counts_in`, which counts only open records with a path at the supplied index and omits zero-count paths.

For a closed weakness, `weakness_list` obtains the `closed` display from `weakness_closure.closure_document`. That returned copy preserves an explicit closing commit or derives it from the closure's memory-history origin; pending or unavailable attribution is disclosed as `commitNote`, without changing the stored record.

`dependent_movement` walks recorded links in order: record revision mismatch/missing record, whole-file absence or an unexcepted blob change, or anchor-content movement produces a moved row. Missing-file and missing-record moved-link reasons are single-sourced through exported constants `FILE_GONE_REASON` (`"the file is gone"`) and `MISSING_RECORD_PREFIX` (`"the tree holds no record "`), used by `_file_link_moved` and `_record_link_moved` and shared with `knowledge_curation_bundle/obligations.py` to classify unresolvable links. Any moved link gives stale, including any additional unverifiable rows; only unverifiable links with none moved gives unverifiable, otherwise current. This state is derived and never stored. For a whole-file link, a changed blob stays current when its only changes substitute the product's complete confirmed version token with its complete selected version token; unchanged blobs return immediately without reading product versions, `_confirmed_version` returns `None` immediately when confirmation provenance is absent, and `_product_version_of` caches version reads per call by confirmation revision or selected tree. Product identity comes from `project.version` in `mcp/pyproject.toml` at the dependent's exact confirmation revision and the selected code tree, rather than the runtime version resolver or working files. A token may remain unchanged; a changed token must exactly match the old-to-new product substitution, preserving a leading `v` or `V`, and all other bytes must remain unchanged. An epoch, extra release component, or pre, post, dev or local part belongs to the complete token, so an embedded matching product substring does not excuse a different version. Missing old or selected version provenance excuses no changed blob. Text-only comparison cannot distinguish a dependency whose complete old and new version tokens equal the product's from an own-product substitution; this is the recorded weakness of the rule.

File attribution names the newest path commit only when its value matches the observed blob/absence, including deletion. Anchor attribution follows bounded newest-first path commits and requires the observed anchor transition, so an unrelated constant edit is not called the mover; `_anchor_at` reuses the already-opened `OpenedCodeTree` whenever the requested revision matches `opened.tree.tree` or `selected_commit` and opens only historical commit trees. Selected commit provenance is exact, or HEAD only when its whole tree matches; dirty/unpaired/historical trees without that provenance do not borrow later HEAD history, and `_selected_commit_of` and `_moving_commit` cache answers per call inside the read's shared cache. Unknown attribution names its reason. `DependentRead.include_moving_commit` defaults to `True`; setting it to `False` skips `_moving_commit` and `_anchor_moving_commit` history walks while preserving link states, `deferrals`, `stalenessState`, and `movedLinks` counts.

`dependent_list` accepts `folder`, `stale_only`, `stands_on`, and `read: DependentRead | None` (`code_path` and `stands_on_records` applied as a union pre-filter via `_stands_on_scope` before calling `dependent_state`, plus `include_moving_commit` and a per-call shared `cache`), opens `selection.code_tree` once, and emits each moved link. `dependent_counts` counts documents per distinct anchor/file path. Record-link movement is a memory revision fact, not a code commit. `dependent_state_at` returns absent for no dependent, unverifiable for invalid/read-failed data and otherwise the derived state.

`dependent_list` and `dependent_detail` project open deferrals through `derive_deferrals`, `infer_reading_leaf`, and `load_task_facts`, marking deferred dependents with `state: "deferred"` (while preserving `stalenessState` and `deferred: True` and surfacing them under `staleOnly=True`); `dependent_state_at` returns `"deferred"` when deferrals are open, and `dependent_state` accepts an optional pre-opened `code` tree and `read: DependentRead | None`.

## Invariants And Boundaries

No function writes a record or stores derived staleness. All anchor, product-version, selected-commit, and moving-commit caches are strictly per-call with no process-global mutable cache added. Card counts carry quantities, not weakness sentences or dependent text. The index-taking helper performs the same validated open-record count as the ordinary selection reader and lets focused cards reuse the bound after index already open.

## Evidence

- Weakness lists open the selected code tree once, filter by folder/kind/open state and optional `WeaknessRead.paths` before observing anchors, and share open-index counting omitting zero paths. [1]
- Mixed moved/unverifiable links follow explicit stale-first precedence, with lazy per-call version reads and optional moving-commit history walks. [2]
- Attribution checks the observed file/anchor transition rather than unrelated path edits, reusing the open tree for the selected tree/commit and caching path movers per call. [3]
- Only exact committed provenance can select history for attribution, cached once per opened code tree by `_selected_commit_of`. [4]
- Dependent union pre-filtering (`_stands_on_scope`), shared per-call caching, per-path counts and single-record failure labels remain derived. [5]
- Closed weakness rows use the shared closure display without changing the stored record. [6]

- Whole-file product-version substitutions use exact confirmation/selected metadata and complete token boundaries; equal dependency/product token pairs remain indistinguishable. The regression cases exercise both dependent reading and landing computation.
