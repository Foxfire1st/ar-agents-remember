# mcp/src/agents_remember/worktrees/modules/quality/master_full_check_attestation.py

## Governing Overview

[Worktree modules overview](../overview.md)

## Purpose

Owns deterministic key derivation, symlink-refusing atomic storage, certifying artifact retention, and read-only verification for `ar-master-full-check-attestation/v1` records stored under `outside_scratch.root/master-full-check/`.

## Code Commentary

- `MasterPairIdentity` and `attestation_key` bind each attestation directory under `outside_scratch_base(contract)` (`outside_scratch.root/master-full-check/<key>/attestation.json`) to `(repository, releaseIntent, codeCommit, codeTree, memoryContentCommit, memoryTree, codeBase, memoryBase, diffBase)`.
- `require_no_symlink_below` rejects symlinks along every path segment under `outside_scratch.root`.
- `retain_certifying_artifacts` copies verified certifying manifest, result, and report files into the attestation directory with SHA-256 digests before temporary clone/report-root cleanup.
- `atomic_write_attestation` writes the canonical JSON attestation via temp file fsync, `os.replace`, and parent directory fsync.
- `verify_master_attestation` verifies exact pair identity, `releaseIntent` (`checkpoint` never satisfies `final`), `mode` (`"full"` required when `require_full=True`), `profileDigest`, `profileSelectionId`, `runtimeAuthorityDigest`, and retained manifest confinement and SHA-256.
- `_is_verified_outside_scratch_entry` and `iter_outside_scratch_attestations` expose verified outside-scratch attestations (enforcing retained manifest verification for `mode == "full"` and rejecting unknown modes) for `landing_debt/sidecar.py:verify_pre_pr_attestation`.

## Invariants And Boundaries

- Every read and write refuses symlinks under `outside_scratch.root`.
- Retained certifying manifests are verified for path confinement and SHA-256 digest whenever `mode == "full"`.

## Evidence

- `retain_certifying_artifacts` copies verified certifying manifest and report files under `outside_scratch.root/master-full-check/` with symlink guards before temp cleanup. [1]
- `verify_master_attestation` checks exact pair identity, `releaseIntent`, profile digests, and retained manifest SHA-256 read-only. [2]
- `_is_verified_outside_scratch_entry` and `iter_outside_scratch_attestations` enforce retained-manifest verification for `mode="full"` entries consumed by recorded landings. [3]
