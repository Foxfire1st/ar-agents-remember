# mcp/src/agents_remember/application/curation_pipeline/stage1/targets.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Classifies Stage 1 onboarding targets before diff fitting, performs symlink-safe component-wise `os.lstat` confinement checks under `code_root` and `memory_root`, short-circuits deleted uncarded leaf targets with zero LLM calls, derives per-target `allowed_actions` via `models/curation_pipeline/records.py`, and emits canonical `onboarding:<representative>` `no_impact` rows with typed deterministic provenance after post-Stage-1 bundle rebuild.

## Code Commentary

`collect_stage1_targets` and `_collect_traces_and_refs` project open `onboarding_trace` worklist items, uncovered `unexplainedHunks` records admitting `"onboarding_trace"`, and `referenceAnchors.bySidecar` judgment entries (resolving exact nested `onboarding/onboarding/...` card keys via `bundle_gate.sidecar_entry_card_rel`). `inspect_confined_lstat` (re-exported from `bundle_gate.py`) walks every relative path component under a root with `os.lstat` without following symlinks, failing closed to `PathLstatState.UNCONFINED_OR_ERROR` or `NON_REGULAR` on symlinks, broken symlinks, directories, traversal segments, or `OSError`. `_git_tree_renames_and_non_deletions` captures the live code worktree read-only via `observed_code_tree` and runs `git diff-tree -r --find-renames --find-copies --name-status -z` against the base reference so staged, committed, and edited untracked-destination renames or copies fail closed (`rename_scan_unreadable=True` on capture or Git error).

`classify_stage1_targets` builds a `Stage1TargetObs` for each target from real emitted bundle fields (`unexplainedHunks`, `obligations.worklistItems` `onboarding_trace` flags `sidecarUnreadable`/`countedChange`, `referenceAnchors.bySidecar`, and `gitMeta` base memory paths) plus confined `lstat` checks, supporting `identicalGroupMembers` only when all grouped members are pure deletions with no card/sidecar artifacts on candidate or base memory and no rename or mixed-group signals. Targets passing `should_short_circuit_deleted_uncarded` are separated into `Stage1TargetPlan.short_circuited` with a canonical SHA-256 evidence digest and require zero LLM calls; remaining targets retain their `Stage1TargetObs` for `derive_allowed_actions`. `observe_scoped_card_target` builds `Stage1TargetObs` for scoped repair directives. `emit_deleted_uncarded_traces` re-runs `classify_stage1_targets` against the rebuilt post-Stage-1 bundle and emits an `onboarding:<representative>` `no_impact` history row with `DeterministicOrigin` (`rule="stage1_deleted_uncarded_no_impact.v1"`, `phase="stage1_deleted_uncarded"`) and a `deterministic_alignments` diagnostic only on exact subject reconfirmation (recording `stage1_deleted_uncarded_not_reconfirmed` and emitting no row otherwise). Module uses zero regexes and performs zero direct memory writes.

## Relationships

Re-exports finite policy types and predicates (`PathLstatState`, `CardPresence`, `ScopeActionKind`, `Stage1TargetObs`, `should_short_circuit_deleted_uncarded`, `derive_allowed_actions`) from `models/curation_pipeline/records.py`. Uses `application/knowledge_worklist/unexplained.py::answering_trace_subjects`, `application/worktree_code_state.py::observed_code_tree`, `kernel/git_command.py::run_git`, `memory_quality/converted_cards.py`, `worktrees/modules/onboarding_trace.py`, `draft.py`, and `stage1/renderer.py`. Consumed by `stage1/cards.py`.

## Evidence

- `inspect_confined_lstat` (defined in `bundle_gate.py` and re-exported by `stage1/targets.py`) walks every component under `root` via `os.lstat` without following symlinks and fails closed on symlinks, non-regular entries, escapes, or `OSError`. [1]

- `_git_tree_renames_and_non_deletions`, `_scan_bundle`, and `classify_stage1_targets` detect renames/copies across captured candidate trees (including untracked files), key `bySidecar` entries via `bundle_gate.sidecar_entry_card_rel`, and classify deleted uncarded Stage 1 targets before diff fitting. [2]
- `observe_scoped_card_target` and `emit_deleted_uncarded_traces` derive scoped-repair `Stage1TargetObs` and reconfirm short-circuited targets after post-Stage-1 bundle rebuild before emitting `onboarding:<rep>` `no_impact` rows with typed `DeterministicOrigin`. [3]
