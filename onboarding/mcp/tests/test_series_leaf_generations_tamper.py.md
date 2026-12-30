# mcp/tests/test_series_leaf_generations_tamper.py

## Governing Overview

[mcp/tests overview](overview.md)

## Purpose

Tamper and security regression suite verifying that every corrupted, mismatched, cyclic, or confinement-escaping predecessor archive, receipt, manifest, or live locator fails closed.

## Code Commentary

### Logic

- `ArchiveChainTamperTests` exercises archive digest mismatches, missing/unreadable archive and receipt files, symlink escapes, per-hop leaf/task/parent/kind identity mismatches, embedded manifest binding mismatches, receipt confinement escapes, duplicate `publicationRequestId` cycles, and unreadable or wrong-identity live locators.

## Evidence

- Archive tamper tests verify fail-closed refusal on digest, missing/unreadable, symlink, identity, manifest-binding, cycle, and live-locator faults. [1]
