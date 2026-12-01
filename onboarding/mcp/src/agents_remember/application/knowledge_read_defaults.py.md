# mcp/src/agents_remember/application/knowledge_read_defaults.py

## Governing Overview

[application](overview.md)

## Purpose

Owns request-level defaults for `knowledge_read` before any view runs: deterministic optional `memoryRoot` resolution (`memoryRoot` > `contractPath` > `repo_id` with a leaf-enclosure bare-`repo_id` safety guard), worktree-relative location detection against the resolved root, and per-view `compact` default resolution (`effective_compact`).

## Code Commentary

- `COMPACT_BY_DEFAULT = frozenset({"impact", "dependent"})` and `effective_compact(view, compact)` are the single shared source for resolving `compact: bool | None`: any explicit `bool` wins; `None` resolves to `True` for `impact` and `dependent` and `False` for all other views.
- `named(value)` normalizes omitted or whitespace-only selector strings to `None`.
- `resolve_memory_root(request, *, workspace_root=None, repositories=None)` resolves an omitted `memory_root` before submission refusals, checkout-epoch checks, or `relative_locations`:
  1. Explicit non-blank `memory_root` returns unchanged.
  2. Non-blank `contract_path` loads the worktree contract via `agents_remember.worktrees.worktree_contract.load_contract` and takes its `memory_worktree` (refusing `selected_input_unavailable` if unloadable or lacking `memory_worktree`).
  3. Non-blank `repo_id` checks `_inside_leaf_enclosure(workspace_root)` (looking for `.lifecycle/enclosure-manifest.json` in `workspace_root` or its parent); inside a leaf enclosure it refuses `selected_input_unavailable` so a leaf seat never silently reads the official memory tree instead of its uncommitted leaf memory. Outside a leaf enclosure, it looks up `repositories[repo_id].memory_root` (refusing `selected_input_unavailable` when unconfigured or lacking `memory_root`).
  4. When all three selectors are omitted or blank, it refuses `invalid-input`.
- `names_worktree_relative_locations(memory_root, repositories)` returns `True` when the resolved `memory_root` does not match any configured repository's `memory_root` (a leaf worktree uses relative locations), and `False` when it matches a configured checkout or no repositories are configured.

## Relationships

- Called at the top of `mcp/src/agents_remember/mcp/tools/knowledge.py::knowledge_read_payload` (before `_submission_refusal` and checkout-epoch capture) and consumed by `application/knowledge_queries.py::_dispatch`, `mcp/tools/knowledge_views/marks_rows.py::marks_rows`, and `mcp/tools/knowledge.py::_record_view`.
- Mirrors the `.lifecycle/enclosure-manifest.json` detection convention of `application/knowledge_code_pairing.py` without performing code-tree pairing itself.
- Covered by `mcp/tests/test_knowledge_read_defaults.py`.

## Evidence

- `effective_compact` defaults `impact` and `dependent` to `True` when `compact` is `None` while preserving explicit `bool` overrides and defaulting other views to `False`. [1]
- `resolve_memory_root` enforces `memoryRoot` > `contractPath` > `repo_id` precedence, treats blank strings as omitted, and refuses `invalid-input` when all three are absent. [2]
- `_from_contract` and `_from_repository` refuse unloadable/rootless contracts, bare `repo_id` inside a leaf enclosure (via `_inside_leaf_enclosure`), and unconfigured repositories with `selected_input_unavailable`. [3]
- `names_worktree_relative_locations` determines worktree-relative vs absolute row locations from the resolved memory root and configured repositories. [4]
