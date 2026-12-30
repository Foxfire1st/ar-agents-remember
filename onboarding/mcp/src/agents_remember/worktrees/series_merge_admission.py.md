# mcp/src/agents_remember/worktrees/series_merge_admission.py

## Governing Overview

[worktrees overview](overview.md)

## Purpose

Prove one step of a master's spine: the history the step adds may be only official positions, sync-produced heads, a landed leaf's own history, or a pull-request merge that published one recorded landing; anything else refuses as `atomic-series-leaf-chain-invalid`. For explicit `checkpoint=True` proofs, this module also verifies the paired upstream-verified contract base cutoff `B` without `git fetch` (`_verified_checkpoint_base_cutoff`) and validates the joint ordered prefix partition (`_partition_cutoff_prefix`). `series_closeout.py` walks the spine and calls these helpers.

## Code Commentary

`_merge_admission` accepts `Sequence[_ChainItem]` (`LandedLeafGeneration | WorktreeContract`, projecting each item's contract via `_item_contract` and human display label via `_item_label`) and collects, for one side, the sync-produced heads (`codeHeadTo`/`memoryHeadTo`; an entry without one sets `legacy`), each landed generation's (label, base, landing) range, the generations' publication authority ranges, the official positions, the landing workflow, and optional `cutoff_base: str = ""` when a checkpoint cutoff is active. `_landing_source_positions` takes the series' recorded base and, from the series contract and every ordered generation, each sync entry's `codeBaseTo`/`memoryBaseTo` and the `codeSourceCommit`/`memorySourceCommit` a repository-default sync recorded.

`_require_admitted_step` passes a step that `_publication_merge_admits` recognises. Otherwise the start must be an ancestor of the end; the step's non-merge commits are enumerated (memory excludes root `memory.md`) and each must be a recorded position or reached by a position inside the step; then `_require_admitted_merges` judges the merges. `_positions_inside_the_step` keeps the positions the step's end reaches and its start does not, so a line merged in from the side counts and a position descending from the step does not; `_reached_by_the_official_positions` walks their history in one rev-list.

`_require_admitted_merges` lists every merge in the step. When `admission.legacy` is set, `_filter_legacy_merges` keeps every merge above `admission.cutoff_base` (so legacy sync entries never excuse forged merges introduced after the cutoff) and every merge past recorded landings and positions. `_require_admitted_merges` computes `step_positions = _positions_inside_the_step(repository, earlier, later, set(admission.positions), step)` and judges each candidate through `_merge_is_admitted`: a merge passes as a recorded sync head, through the publication rule (`publication_admission.publication_merge_admitted`, which admits only under the `pull-request` workflow), as a published landing by shape (`_published_landing`), strictly inside a landed leaf's range (`merge != base` with `base <= merge <= integrated`), or as an ancestor of an official position inside the current step (`step_positions`, never a later descendant leaf's sync position). Foreign merges are named with the remedy.

`_published_landing` recognises a merge by its shape alone: exactly two parents, the second a landed leaf commit H, the first an ancestor of H, and the merge's tree equal to H's tree. `_publication_merge_admits` admits a step ending at such a merge when it starts at H, or at the merge's first parent when that is H's recorded base.

Every Git read goes through `_proof_read`, `_commit_tree` or `_chain_ancestry`, so a failed read refuses naming the side and never admits; `_landing_workflow` turns an unreadable or invalid landing setting into `atomic-series-landing-workflow-invalid`.

`_verified_checkpoint_base_cutoff` verifies paired contract base `B = (series.code_base_commit, series.memory_base_commit)` unconditionally on code and (when external) memory via `_verify_cutoff_side` with zero `git fetch`: `B` must be non-empty and readable (`require_readable_commit`), an ancestor of the landing tip, and an ancestor of the verified official ref returned by `_resolve_official_cutoff_ref`. `_resolve_official_cutoff_ref` normalizes `source_branch.strip().removeprefix("refs/heads/").strip()` and probes `branch.<source>.remote` and `branch.<source>.merge` via `_probe_tracking_config_key` (exit 1 with empty stdout and stderr is proven absence; any other nonzero exit raises a Git read error). Only proven absence falls back to local `refs/heads/<source>` via `_resolve_commit_ref_strict`; partial/empty config, local-repo self-tracking (`remote == "."`), or a non-`refs/remotes/` symbolic upstream in `_resolve_remote_tracking_ref` returns `None` (withholding the cutoff to run full proof). `_partition_cutoff_prefix` and `_leaf_covered_by_cutoff` split totally ordered nonempty generations (`Sequence[_ChainItem]`) into `historical` (covered wholly at or below `B` on both sides) and `pending` by delegating directly to `worktrees/series_chain/policy.py::partition_cutoff_prefix_indices`, returning `None` if covered generations do not form a contiguous prefix so uncertain order retains full proof.

## Relationships

`series_closeout.py` imports `_CutoffPartition`, `_leaf_points`, `_merge_admission`, `_MergeAdmission`, `_partition_cutoff_prefix`, `_require_admitted_step`, `_SpineStep`, `_sync_entry_pairs` and `_verified_checkpoint_base_cutoff`. `publication_admission.py` supplies `landing_workflow`, `publication_merge_admitted` and `publication_ranges`; refusals are `queue.closeout_queue.CloseoutQueueError`. The chain-proof tests (`test_atomic_series_chain_pair_order.py`, `test_master_chain_offenders.py`, `test_landing_unreadable_inputs.py`, `test_landing_workflow_setting.py`, `test_publication_merge_admission.py`, `test_publication_merge_shape.py`) import its private names.

## Evidence


- Merge admission collects heads, leaf ranges, authority ranges, positions, workflow and optional checkpoint `cutoff_base`. [1]



- Recorded bases and a default sync's source tips are official positions. [2]

- A step adds only recorded positions or history a position inside the step reaches. [3]
- Inside means reached by the step's end and not by its start. [4]
- A pull-request merge is recognised by its two parents and its tree. [5]

- Every merge in the step needs an admission through sync heads, publication shape, strict leaf range (`merge != base`), or step-scoped positions (`step_positions`), with legacy sync entries never excusing merges above `cutoff_base`; foreign merges are named. [6]

- A failed Git read refuses naming the side. [7]
- A sync entry names its from, to and source pairs. [8]


- Paired upstream-verified checkpoint cutoff `B` probes `branch.<source>.remote`/`.merge` with zero `git fetch`, rejects `remote="."` and non-`refs/remotes/` upstreams, and validates contiguous joint ordered prefix partitioning. [9]
