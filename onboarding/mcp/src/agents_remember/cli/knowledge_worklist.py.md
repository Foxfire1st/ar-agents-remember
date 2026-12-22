# mcp/src/agents_remember/cli/knowledge_worklist.py

## Governing Overview

[mcp/overview.md](../../../overview.md)

## Purpose

**CLI adapter `agents-remember knowledge-worklist` (MIK-R08).** It computes the change-to-knowledge
worklist for a leaf (`--contract`), exactly as the curator's memory-quality run does and persisted beside
the contract using its recorded code and memory bases. The explicit form compares the four supplied sides. Both forms print JSON.

## Code Commentary

### Logic

- `add_arguments`: `--contract`, or the explicit form `--code`, `--base`, one of `--candidate` or
  `--code-worktree`, `--memory`, `--memory-base`, one of `--memory-candidate` or `--memory-worktree`, plus
  `--maintenance-scope`, `--owner`, `--output`, `--cache-dir`, `--coordination-root` (MIK-R14: where
  requirement endpoints' owning tasks live), `--bundle-dir` (writes `curation-bundle.json` and `curation-bundle.md`
  through the shared `application/knowledge_curation_bundle` builder without persisting `knowledge-worklist.json` or
  using a runtime base cache), and `--no-persist` (skips persisting `knowledge-worklist.json` in `--contract` mode).
- `_explicit` names the missing required flags, or the "exactly one of" pair that is wrong, and otherwise
  builds `ExplicitSides` (K_B taken as given, not searched by trailer).
- `_bundle` and `_bundle_request` map either `--contract` or explicit four-side flags (including `--code-worktree`
  captured read-only via `capture_worktree`, writing zero bytes to `.git/objects`) onto `build_for_request` and
  `write_bundle_pair`, printing the JSON summary and exiting 0 on `complete` or 1 on `incomplete`.
- `run` dispatches `--bundle-dir` to `_bundle`, otherwise calls `leaf_worklist(load_contract(...), persist=not args.no_persist)`
  for `--contract` or `worklist_for_sides`; `--output` also writes the document there.
- **Exit status:** 0 for a complete worklist/bundle, 1 for an incomplete one, 2 when no worklist applies (both
  memory sides unconverted, or not a leaf's contract) or the explicit/bundle flags are invalid.

### Conventions

- Registered as a subcommand in `cli/__main__.py`, next to `knowledge-index`.

### Invariants And Boundaries

- The explicit form writes only `--output` or, when `--bundle-dir` is given (`:128-130`, returning before normal `--output` handling at `:142-143`), the shared JSON/Markdown bundle pair into `--bundle-dir`; it never writes a memory tree or an enclosure.
- The converted-base cache is used only when `--cache-dir` is named, and it refuses a directory inside a
  Git working tree.

### Todos

- None recorded.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The design authority is the requirement packet `MIK-R08@v2` of task
`260928_maintained-invariant-knowledge` (with the architect rulings in the task's leaf document
`08_change-to-knowledge-worklist.json`) and the coordination-root note Doc14
(`notes/ar-intent-reviewer-and-beyond/Doc14-text-canonical-knowledge-layout.md`); they live outside the
code and memory repositories, so they are named here and not cited as rows.

No configured live documentation source was available for this pass.

### Repo-Internal References


- Explicit sides, with named argument errors. [3]
- The optional coordination root for requirement endpoints (MIK-R14), in the usage line, the parser and the sides. [4]

### Cross-Repo References

No meaningful cross-repo references found: the command reads the repositories its flags or the contract
name.

No cross-repo boundary is crossed by this file.

- The subcommand registration. [6]


- Contract mode uses both recorded bases and persists beside the leaf contract. Explicit mode compares the four named sides and writes only `--output` (or the shared bundle pair under `--bundle-dir` when specified, returning before normal `--output` handling). Both print JSON; exit statuses distinguish complete, incomplete and nonapplicable comparisons. [1]

- The arguments. [2]
- The run and its exit status. [5]
