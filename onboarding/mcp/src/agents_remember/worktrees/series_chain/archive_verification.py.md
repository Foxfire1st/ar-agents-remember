# mcp/src/agents_remember/worktrees/series_chain/archive_verification.py

## Governing Overview

[Nearest governing route overview](../overview.md)

## Purpose

Verify canonical external path confinement, regular-file reads, SHA-256 archive digests, Pydantic terminal archive and receipt models, embedded manifest binding digests, archived leaf contract identity, and archived `integrate-operation.json` authority ranges for every predecessor hop.

## Code Commentary

### Logic

- `load_and_verify_predecessor_hop` checks confined external archive and receipt addresses outside `worktreeGroup` before reading via symlink-refusing `location_path_presence` / `read_location_bytes`, asserts `sha256(archive_bytes) == link.terminalArchiveSha256`, validates `TerminalEnclosureArchive` and `TerminalEnclosureReceipt`, verifies full field-for-field identity across link, receipt, archive, locator, and leaf, calls `verify_archive_manifest_entry` to recompute `bindingFingerprint` and `publicationRequestId` from embedded `enclosure-manifest.json`, and asserts `verify_archived_leaf_identity` (`kind == "leaf"`, exact `contractPath`, `leaf_id`, `task_id`, `parentContractPath`, and `contractPath != series.contract_path`) across every hop including `worktree_abandon`.
- `extract_archive_authority_ranges` extracts per-side `(B, H)` exclusively from the archive's own `integrate-operation.json` entry, returning `(None, None)` when absent and raising `CloseoutQueueError` on duplicate or corrupt entries.
- `GenerationKey`, `ExpansionTips`, and `LeafWalkContext` carry typed full-hex generation identity and walk context (shortening 64-hex IDs only in `GenerationKey.display()`).

### Invariants And Boundaries

- Predecessor archives under `controlplane/` are SHA-256 hash-chained and tamper-evident under tool-written authority rather than asymmetrically signed.
- Does not require `.cleanup-complete.json` and validates prior links even behind abandoned or excluded hops.

## Evidence

- Per-hop confinement, SHA-256 digest, receipt/manifest binding, leaf identity, and archive-only authority extraction enforce fail-closed archive verification. [1]
