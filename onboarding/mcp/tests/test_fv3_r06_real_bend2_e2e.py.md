# mcp/tests/test_fv3_r06_real_bend2_e2e.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Integration E2E suite executing all five formal-verification scenarios against the real installed Bend2 v2.0.41 and Lean v4.34.0 `bendtt` toolchain.

## Code Commentary

The `real_bend2_runner` fixture skips cleanly with an explicit reason on non-`linux-x64` hosts or when offline download fails (`"failed to download"`), reuses a ready host verification cache read-only (`~/.cache/agents-remember/verification`) or bootstraps into a temporary cache, and hard-fails (`pytest.fail`) on integrity, compilation, or smoke-check regressions. Invokes the same five shared scenario assertions in `fv3_r06_e2e_support.py` as the offline suite.

## Relationships

- Consumes `mcp/tests/fv3_r06_e2e_support.py` and `mcp/tests/fv3_r06_e2e_fixture.py`; registered in `mcp/tests/test-evidence-lanes.toml` (`integration`) and `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- Executes all five formal-verification scenarios against real Bend2 v2.0.41 + Lean v4.34.0 `bendtt` with clean non-`linux-x64`/offline skipping and hard failure on integrity or compile regressions. [1]
