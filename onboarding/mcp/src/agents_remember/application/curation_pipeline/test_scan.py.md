# mcp/src/agents_remember/application/curation_pipeline/test_scan.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Discovers verified candidate test node IDs (`scan_test_files`) from changed Python and JavaScript/TypeScript test files.

## Code Commentary

`is_test_file` restricts scanning to actual test modules (preventing non-test source files from yielding bogus node IDs). `scan_python_tests` extracts top-level `def test_*` functions and `Class::test_*` methods via AST; `scan_ts_js_tests` extracts JS/TS `it`/`test` (and dotted modifier) case titles via `_TS_TEST` (not `describe`).

## Relationships

Called by `phases/phase0_prep.py` to populate `Phase0State.verified_test_nodeids`.

## Evidence

- `is_test_file`, `scan_python_tests`, `scan_ts_js_tests`, and `scan_test_files` discover candidate test node IDs while ignoring non-test files. [1]
