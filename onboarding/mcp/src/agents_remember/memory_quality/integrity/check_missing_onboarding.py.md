# mcp/src/agents_remember/memory_quality/integrity/check_missing_onboarding.py

## Governing Overview

[overview.md](../../../../overview.md)

## Purpose

`check_missing_onboarding.py` checks only the current Git worktree additions
for eligible source files that do not yet have their required onboarding pair.

## Code Commentary

### Logic

The script derives one isolated add-all candidate tree and diffs it against `HEAD` using `git diff-tree --raw --find-renames --diff-filter=ACR -r -z`, then parses raw modes via `parse_raw_diff_tree` to keep only regular-file targets (`_REGULAR_FILE_MODES = {"100644", "100755"}`, excluding tracked symlinks `120000` and submodules `160000`) before resolving each target through the kernel storage/path-rule helpers. A staged addition later deleted is not an obligation; untracked regular-file additions remain candidates. CLI repository identity comes from Git common directory, not a task-named linked-worktree basename. Historical whole-repository files are not scanned.

`missing_onboarding_for_source` is now a three-way router (260731-EFA-L2): `disabled` returns
`None`, sidecar storage delegates to `_missing_sidecar_onboarding(onboarding_root, source_file,
storage_mode)`, `inline` delegates to `_missing_inline_onboarding(code_repository_root,
source_file, storage_mode)`, and anything else falls through to the single `unsupported` row. The
two helpers own one storage mode each: the sidecar one reports the mirrored path when that file
does not exist; the inline one reports `unsupported` on a `UnicodeDecodeError` and `missing` when
no inline block is found. Every `MissingOnboarding` state, `expected_onboarding` value and note
string is byte-identical to the pre-split version.

`main()` passes `--topology` / `--coordination-root` / `--settings-path` / `--onboarding-root`
to `resolve_coordination_context` inside a `CoordinationHints(...)`, matching the resolver's
current signature.

**The tree it measures now comes from the caller, not from the resolver (260915-KS-L23, D-34).** The
check splits the two inputs the way the contract-scoped memory-quality route already does: the
**settings** come from the resolved context, while the **measured tree** comes from
`--onboarding-root` when the caller supplied one and from `context.onboarding_root` otherwise. Before
the change the resolver's own root was used unconditionally, so an explicitly requested tree could be
silently replaced by the official memory repo and the command would answer confidently about the
wrong root. The two coincide for an official memory repo and differ for a leaf enclosure's memory
worktree, whose settings live in the official repo the enclosure was cut from; `--onboarding-root`'s
help text states both supported shapes and the settings rule. An absent onboarding collection is
measured without creating it: uncovered added/copied/renamed sources retain storage-specific missing-onboarding findings,
while no eligible additions produce no missing-card rows. Disabled storage and valid inline blocks
retain their existing non-finding behavior.

Since 260731-EFA-L3 the module runs no git subprocess of its own. It imports `run_git` from
`agents_remember.kernel.git_command` and keeps one helper, `require_git`, which adds the module's
contract that any git failure is fatal and — unlike the `require_git` helpers elsewhere — returns
the `CompletedProcess` instead of stripped text, because `worktree_added_sources` and
`code_repository_name_from_git` read NUL-delimited (`-z`) output that a `.strip()` would corrupt:

```python
def require_git(repo_root: Path, args: list[str]) -> subprocess.CompletedProcess[str]:
    result = run_git(repo_root, args)
    if result.returncode != 0:
        raise RuntimeError(result.stderr.strip() or f"git {' '.join(args)} failed")
    return result
```

Raise-on-failure is unchanged behaviour: the deleted local copy already raised, it was just named
`run_git`. What the module gains is what its copy was missing — `env=git_environment()`, so an
ambient `GIT_DIR` cannot make `git diff --cached` / `git ls-files --others` answer out of a
different repository and report "no new files"; `timeout=GIT_LOCAL_TIMEOUT_SECONDS` (300s) instead
of no bound at all; and explicit `encoding="utf-8"` with `errors="surrogateescape"`, so a
non-UTF-8 filename in the `-z` listing decodes instead of raising.

### Conventions

The module measures current eligible worktree additions before code commit. Create any reported onboarding through the converted authoring route; this checker neither assigns legacy verification stamps nor refreshes them.

### Invariants And Boundaries

- Disabled path-rule matches are ignored.
- The measured tree is the caller's `--onboarding-root` when one was supplied, and the resolved
  context's root only when it was not; the **settings** always come from the resolved context. The
  command must not silently substitute the official memory root for a tree the caller named, and it
  must use the resolved settings authority rather than infer it from the measured worktree.
- Sidecar storage is detected by the boolean `is_sidecar_storage(storage_mode)`
  predicate (re-exported by the resolver), not by a truthy label string.
- Sidecar-managed files require `onboarding/<source-path>.md`.
- Inline-managed files require an inline onboarding block.
- Unsupported storage modes are reported instead of guessed.
- Candidate discovery uses `worktree_candidate_tree` with an isolated temporary index and never
  reads the real staged and unstaged layers as independent authorities.
- Git subprocesses use `stdin=subprocess.DEVNULL` and a scrubbed repository-selection environment.
  Both belong to `kernel.git_command.run_git`; this module must not grow a second runner.
- Linked-worktree basenames are not repository identifiers; the Git common
  directory is the repository identity source for CLI resolution.
- Sidecar existence and inline source reads use the shared filesystem helper so
  long Windows paths are checked consistently.

## Evidence

### Repo-Internal References

- Inline extraction is imported directly from inline.py; mirrored onboarding path construction is kernel-owned. [1]

- Resolver helpers provide storage/path-rule decisions. [2]

- The checker owns source/onboarding absence classification; deleted case inventories are not current coverage evidence. [3]

- The kernel filesystem helper handles long-path sidecar and source probes. [4]

- `worktree_added_sources` and `parse_raw_diff_tree` inspect `git diff-tree --raw` modes and keep only regular-file (`100644`/`100755`) additions, copies, and renames, excluding tracked symlinks and submodules. [6]


- `run_git` — the single runner `require_git` wraps — owns the selector scrubbing, the DEVNULL stdin and the timeout classes. [5]
