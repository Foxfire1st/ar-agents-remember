# mcp/src/agents_remember/memory_quality/verification/runner.py

## Governing Overview

[memory_quality/overview.md](../overview.md)

## Purpose

Executes the isolated read-only 2-subprocess Bend2 + BendTT verification check and optional targeted `--negative-control` rejection check, emitting structured `FormalRunEvidence`.

## Code Commentary

- `run_verification_check()` gates execution on read-only `verify_installed_toolchain()` (returning `unsupported_platform` or `not_ready` without touching disk or running binaries), loads the package and optional negative-control closures via `load_package_spec()`, and calls `execute_binaries_check()`.
- `execute_binaries_check()` runs exactly two subprocesses inside `isolated_readonly_stage()`:
  1. `bend <staged_entry> -o <out.bendtt>`: requires exit 0, fails closed on any stderr line matching `_EMIT_WARNING_NEEDLES` (`todo found`, `todos found`, `bendtt: out of scope`, `safe_emit`), computes `emittedBendttSha256`, and extracts `checkedDeclarations` via `scan_emitted_headers()`.
  2. `bendtt <out.bendtt>`: requires exit 0, exact stdout line `"ALL PROOFS CHECK"`, and absence of `"SOME PROOFS FAIL"`.
- Optional `--negative-control` runs in its own read-only stage: `_classify_negative_control_bend()` accepts exit 1 only when `SOME PROOFS FAIL` and a proof/typecheck indicator appear without any `_INFRA_REJECTION_NEEDLES` (I/O, missing file, permission, TODO, out-of-scope, usage, exception); `_classify_negative_control_bendtt()` accepts exit 1 only when stdout starts with `SOME PROOFS FAIL` without infrastructure indicators and rejects exit 0 or `ALL PROOFS CHECK`. Launch errors, timeouts, empty emits, and warnings never pass as negative controls.

## Relationships

- Delegates staging/subprocess isolation to `staging.py`, header scanning to `headers.py`, and cache verification to `manifest.py`.
- Invoked by `application/verification.py::verification_check` and (for smoke verification) `bootstrap.py::_verify_smoke_suite`.

## Evidence

- Classifies Bend2 negative-control failures, requiring exit 1 with SOME PROOFS FAIL and proof/typecheck diagnostics while refusing I/O, TODO, out-of-scope, usage, timeout, and launch errors. [1]
- Classifies BendTT kernel negative-control failures, requiring exit 1 starting with SOME PROOFS FAIL without infrastructure needles. [2]
- Fails closed on bend launch errors, timeouts, non-zero exits, and TODO/safe_emit stderr omission warnings. [3]
- Executes the 2-subprocess bend emit and bendtt kernel check plus optional negative control, building FormalRunEvidence. [4]
- Gates read-only verification checks on verify_installed_toolchain before loading closures and invoking execute_binaries_check. [5]
