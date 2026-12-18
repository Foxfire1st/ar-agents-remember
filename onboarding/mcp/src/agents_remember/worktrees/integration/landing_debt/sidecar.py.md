# mcp/src/agents_remember/worktrees/integration/landing_debt/sidecar.py

## Governing Overview

[integration overview](../overview.md)

## Purpose

Owns durable atomic sidecar persistence under `<contract_dir>/.ar-sidecars/` (delegating storage, `os.lstat` ENOENT-only legacy fallback, write migration, and legacy-first clear to `kernel/coordination_context/contract_sidecars.py`) for post-landing knowledge debt (`post-landing-debt.json`), pre-PR attestation verification (`pre-pr-attestation.json`), standing-master partial-landing acknowledgements (`partial-landings.json`), and retirement debt survey reads.

## Code Commentary

- `debt_sidecar_path`, `partial_landings_path`, and `pre_pr_attestation_path` route all three files to `<contract_dir>/.ar-sidecars/<filename>` via `canonical_sidecar_path`.
- `stage_post_landing_debt` builds an `ar-post-landing-debt/v1` record keyed to `(codeCommit, memoryContentCommit, codeBase, memoryBase)` via `build_debt_record` and writes it via `write_contract_sidecar` (atomic fsynced canonical write followed by verified legacy unlink, preserving canonical bytes if legacy cleanup fails) **before** `record_landed_integration` marks a final master `completed`. `clear_post_landing_debt` delegates to `clear_contract_sidecar` to unlink verified `<contract_dir>` and `worktree_group` legacy copies **before** clearing `.ar-sidecars/post-landing-debt.json`, preventing mid-clear debt resurrection.
- `verify_pre_pr_attestation` checks `ar-pre-pr-attestation/v1` (`verdict == "pass"`) via `read_contract_sidecar` (canonical `.ar-sidecars/pre-pr-attestation.json` with `os.lstat` ENOENT-only legacy fallback, refusing symlinks/`ENOTDIR`/schema errors on both canonical and legacy paths) and via `read_single_sidecar_with_bytes` on `worktree_group/reports/pre-pr-attestation.json`, validating canonical 40-to-64 lowercase hex commit OIDs (`_HEX_OID_RE`, rejecting symbolic refs) against landed commits, trees, or merged branch parents (`parts[2:]`, excluding first-parent base `parts[1]`), and also checks verified outside-scratch `ar-master-full-check-attestation/v1` records (`iter_outside_scratch_attestations`, enforcing `releaseIntent == "final"`, `mode == "full"` when user-layer `masterFullCheck` is enabled, and retained certifying manifest integrity for `mode == "full"`), returning `"passed"` or `"bypassed"`.
- `post_landing_debt_for_retirement` reads a commit-matched `post-landing-debt.json` via `read_contract_sidecar_with_bytes` (including `worktree_group` as an `extra_legacy_paths` entry, ENOENT-only fallback) into `PostLandingDebt` alongside raw evidence bytes for `MasterRetirementProof`, falling back to `contract.stale_entries` only when non-empty and returning `(None, None)` on clean landings.
- `record_partial_landing` reads existing acknowledgements through `read_contract_sidecar` (seeding from legacy `<contract_dir>/partial-landings.json` only when canonical `.ar-sidecars/partial-landings.json` is genuinely absent with `ENOENT`), prunes entries superseded by ancestor tips (`_entry_superseded_by`), caps retained entries at `MAX_PARTIAL_LANDING_ACKS` (`32`), and writes/migrates atomically via `write_contract_sidecar`. `is_partial_landing_acknowledged` recognizes both ancestor-covered `checkpointed` contract commits (`_checkpoint_commit_covers_tips`) and recorded partial-landing entries.

## Relationships

Consumed by `worktrees/modules/record_landing.py`, `worktrees/integration/landing_debt/unrecorded.py`, and `worktrees/task_retirement.py`; delegates sidecar path, `os.lstat` fallback, write migration, and legacy-first clear mechanics to `kernel/coordination_context/contract_sidecars.py`. Avoids adding fields to `worktree_contract.py` while keeping `.ar-sidecars/post-landing-debt.json` inside the contract directory so it survives worktree cleanup and archives with `retire_master` without polluting `task_root/*.json`.

## Evidence

- `stage_post_landing_debt`, `clear_post_landing_debt`, and `matching_post_landing_debt` manage atomic fsynced `.ar-sidecars/post-landing-debt.json` sidecars with `os.lstat` ENOENT-only legacy fallback, write migration, and legacy-first clear. [1]
- `verify_pre_pr_attestation` validates `.ar-sidecars/pre-pr-attestation.json` (ENOENT-only legacy fallback, `lstat`-checked `reports/` route, canonical hex OIDs against landed commits/trees/merged parents `parts[2:]`) and verified outside-scratch `ar-master-full-check-attestation/v1` `final` records. [2]
- `post_landing_debt_for_retirement` uses `read_contract_sidecar_with_bytes` and requires commit-pair agreement before surfacing `PostLandingDebt` and evidence bytes to retirement readiness. [3]
- `record_partial_landing` and `is_partial_landing_acknowledged` maintain bounded ancestor-pruned `.ar-sidecars/partial-landings.json` acknowledgements (`MAX_PARTIAL_LANDING_ACKS = 32`, legacy seeding only on canonical `ENOENT`) alongside checkpointed ancestor coverage. [4]
