# mcp/src/agents_remember/worktrees/integration/landing_debt/sidecar.py

## Governing Overview

[integration overview](../overview.md)

## Purpose

Owns durable atomic sidecar persistence beside `series-contract.md` for post-landing knowledge debt (`post-landing-debt.json`), pre-PR attestation verification (`pre-pr-attestation.json`), standing-master partial-landing acknowledgements (`partial-landings.json`), and retirement debt survey reads.

## Code Commentary

- `stage_post_landing_debt` builds an `ar-post-landing-debt/v1` record keyed to `(codeCommit, memoryContentCommit, codeBase, memoryBase)` via `build_debt_record` and writes it with `_fsync_atomic_write_json` (temp file fsync, atomic `os.replace`, parent directory fsync) **before** `record_landed_integration` marks a final master `completed`. `clear_post_landing_debt` unlinks stale sidecars before clean final landings.
- `verify_pre_pr_attestation` checks `ar-pre-pr-attestation/v1` (`verdict == "pass"`) beside `series-contract.md` or under `worktree_group/reports/` using `_attested_side_matches`, which requires canonical 40-to-64 lowercase hex commit OIDs (`_HEX_OID_RE`, rejecting symbolic refs) and verifies the attested commit against the landed commit, its tree, or merged branch parents (`parts[2:]`, never the first-parent target base `parts[1]`), and also checks verified outside-scratch `ar-master-full-check-attestation/v1` records (`iter_outside_scratch_attestations`, enforcing `releaseIntent == "final"`, `mode == "full"` when user-layer `masterFullCheck` is enabled, and retained certifying manifest integrity for `mode == "full"`), returning `"passed"` or `"bypassed"`.
- `post_landing_debt_for_retirement` reads a commit-matched `post-landing-debt.json` (`_sidecar_matches_contract_landing`) into `PostLandingDebt` alongside raw evidence bytes for `MasterRetirementProof`, falling back to `contract.stale_entries` only when non-empty and returning `(None, None)` on clean landings.
- `record_partial_landing` writes `ar-partial-landings/v1` acknowledgements atomically, pruning entries superseded by ancestor tips (`_entry_superseded_by`) and capping retained entries at `MAX_PARTIAL_LANDING_ACKS` (`32`). `is_partial_landing_acknowledged` recognizes both ancestor-covered `checkpointed` contract commits (`_checkpoint_commit_covers_tips`) and recorded partial-landing entries.

## Relationships

Consumed by `worktrees/modules/record_landing.py`, `worktrees/integration/landing_debt/unrecorded.py`, and `worktrees/task_retirement.py`. Avoids adding fields to `worktree_contract.py` while keeping `post-landing-debt.json` inside the series enclosure so it survives worktree cleanup and archives with `retire_master`.

## Evidence

- `stage_post_landing_debt`, `clear_post_landing_debt`, and `matching_post_landing_debt` manage atomic fsynced `ar-post-landing-debt/v1` sidecars keyed to exact landed commits and base commits. [1]

- `verify_pre_pr_attestation` validates canonical hex commit OIDs against landed commits, trees, or merged PR parents (`parts[2:]`, excluding first-parent base and symbolic refs) and recognizes verified outside-scratch `ar-master-full-check-attestation/v1` `final` records (enforcing `mode == "full"` and retained manifest integrity when `masterFullCheck` is enabled). [2]

- `post_landing_debt_for_retirement` requires commit-pair agreement before surfacing `PostLandingDebt` and evidence bytes to retirement readiness, preventing phantom debt on clean landings. [3]
- `record_partial_landing` and `is_partial_landing_acknowledged` maintain bounded ancestor-pruned `ar-partial-landings/v1` acknowledgements (`MAX_PARTIAL_LANDING_ACKS = 32`) alongside checkpointed ancestor coverage. [4]
