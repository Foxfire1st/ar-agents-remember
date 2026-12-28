# mcp/tests/test_fv3_r03_verification_bootstrap_and_cli.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Focused unit-regression suite testing `FV3-R03@v1` explicit `flock`-locked bootstrap, CLI `agents-remember verification` subcommands, the compact read-only `runtime_install` `verificationReady` hook, and offline readability of stored `PPK-`/`FCL-` records on non-`linux-x64` hosts.

## Code Commentary

Covers:
- End-to-end deterministic stubbed bootstrap: archive download and SHA verification, `.tar.gz`/`.tar.zst` extraction, Lean compilation of `bendtt.lean`, positive and false-control smoke verification, `.bootstrap.lock` locking, atomic `install-receipt.json` publication, and idempotent `already_ready` skip without re-downloading.
- Fail-closed bootstrap refusals (wrong archive SHA, bad smoke emitted SHA, false-control acceptance, unsupported platform) proving no receipt is published on failure.
- CLI round-trip for `agents-remember verification {manifest, readiness, check}` in human and `--json` formats including `--negative-control` and non-zero exit codes on `not_ready`/failure.
- Read-only `install_runtime_from_config` hook surfacing compact `verificationReady` (`{ready, status, resolutionId}`) without creating cache directories or downloading.
- Offline validation/readability of stored `PPK-` and `FCL-` records when host platform reports non-`linux-x64`.

## Relationships

- Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.
- Companion to `mcp/tests/test_fv3_r03_verification_runner.py`.

## Evidence

- Verifies flock-locked bootstrap digest checks, Lean compile, smoke verification, receipt write, and idempotent already_ready short-circuit. [1]
- Verifies bootstrap failures publish no install-receipt.json. [2]
- Verifies agents-remember verification manifest, readiness, and check CLI subcommands and exit codes. [3]
- Verifies runtime_install surfaces compact read-only verificationReady without downloads or cache writes. [4]
- Verifies stored PPK- and FCL- records stay readable and valid offline on non-linux-x64 hosts. [5]
