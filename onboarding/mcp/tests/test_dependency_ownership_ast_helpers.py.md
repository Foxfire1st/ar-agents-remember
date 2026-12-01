# mcp/tests/test_dependency_ownership_ast_helpers.py

## Governing Overview

[mcp/tests route overview](overview.md)

## Purpose

Current repository-input census and declaration guards, governed catalog closure/identity and malformed-catalog recovery checks. The removed production completion-chain proof ownership/lane guard is not current coverage.

## Code Commentary

The real graph treats the known Codex config as a verified input with no consumers, leaves an unknown input incomplete and resolves layers.toml to its declared test consumers without global invalidation. Two integration guards keep the repository-input declaration exact: `test_every_declared_test_consumer_exists_and_is_tracked` names the source/consumer pair of a declared test that is absent or untracked, and `test_the_certification_profile_selector_resolves_every_observed_consumer` renders every unresolved reason when the profile's declared set and observed set disagree. Governed paths equal cataloged paths; the real inventory validates and declared contract identities equal references. A malformed catalog asserts the shared merge-recovery sentence and exact path, preserving the existing typed recovery witness without claiming the removed completion proof is executed or owned. The separate admitted endpoint/catalog registrations retain their own current owner evidence.

## Evidence boundary

This account is current source interpretation only. It creates no executed test/host/bootstrap result and supplies no new CODE or MEMORY grade.

## Source-bound reference inputs

- [3]
- [4]
- [9]
- [10]
- [12]
- [14]
- [62]
- [63]
