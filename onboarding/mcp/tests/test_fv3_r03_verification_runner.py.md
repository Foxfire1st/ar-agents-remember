# mcp/tests/test_fv3_r03_verification_runner.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Focused unit-regression suite testing `FV3-R03@v1` offline manifest validation, cache-root and platform readiness, tamper detection, emitted `.bendtt` header scanning, read-only staging, 2-subprocess fail-closed checking, process-group timeout teardown, and targeted `--negative-control` rejection.

## Code Commentary

Uses deterministic executable stubs and temporary directories to test:
- Packaged `toolchain_manifest.json` pins (`resolutionId`, archive/binary/source/effs/smoke digests) and refusal of hardcoded `expectedKernelBinarySha256`.
- Read-only cache resolution (`AR_VERIFICATION_CACHE`, `XDG_CACHE_HOME`, default `~/.cache/agents-remember/verification`) and typed `unsupported_platform` off `linux-x64` without creating directories.
- Parametrized tamper detection across `install-receipt.json` and every cached artifact (`bend`, `base.bend`, `bendtt.lean`, `effs`, local `bendtt` kernel).
- `bendtt_name`/`decode_bendtt_name` injectivity and `scan_emitted_headers` strict `\n` splitting (including U+2028 preservation), proof-body digest stability vs signature-change sensitivity, and refusal of `opaque`, duplicate, malformed, and empty headers.
- `isolated_readonly_stage` (`0o444`/`0o555` + cleanup), ambient-secret stripping, `PPK-*.json` source SHA checks, fail-closed handling of `TODO`/`safe_emit` stderr warnings and missing `"ALL PROOFS CHECK"`, `os.killpg` grandchild teardown on timeout, and parametrized negative-control classification refusing I/O, missing-binary, TODO, out-of-scope, usage, and timeout exits.

## Relationships

- Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.
- Companion to `mcp/tests/test_fv3_r03_verification_bootstrap_and_cli.py`.

## Evidence

- Verifies packaged manifest pins and confirms ToolchainManifest rejects hardcoded expectedKernelBinarySha256. [1]
- Verifies read-only tamper detection across receipt, resolutionId, smoke flags, bend, base.bend, bendtt.lean, effs, and local kernel binary. [2]
- Verifies strict LF splitting, digest stability across proof-body edits, and refusal of opaque/duplicate/malformed/empty headers. [3]
- Verifies 2-subprocess fail-closed rejection of TODO/safe_emit warnings, opaque stubs, and missing ALL PROOFS CHECK. [4]

- Verifies targeted negative-control acceptance vs refusal of I/O, missing-binary, TODO, out-of-scope, usage, and timeout exits. [5]
