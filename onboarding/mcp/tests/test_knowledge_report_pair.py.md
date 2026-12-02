# mcp/tests/test_knowledge_report_pair.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Verifies the atomic, content-addressed two-file publication contract of `application/knowledge_reports.py::write_report_pair`.

## Code Commentary

Covers colon-free `<stem>-<16hex>.json/.md` naming and exact SHA-256 content-match reuse, atomic replacement of stale pairs, in-place rebuild at the 16-hex short name when either `.json` or `.md` is missing for the same digest, fallback to the full 64-hex digest on a genuine 16-hex collision with a distinct bundle digest, upfront combined-budget refusal (`report-unwritable`) before either file is created, and rollback cleanup leaving zero published or `.part` files when either JSON or Markdown publication fails.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml` (`stable-contract`). Complements `test_knowledge_curation_bundle.py`.

## Evidence

- Verifies colon-free naming, exact SHA-256 reuse, stale-pair replacement, and upfront combined-budget refusal before file creation. [1]
- Verifies partial-pair rebuild at the 16-hex short name for missing JSON or Markdown, 16-hex foreign-digest collision widening to 64-hex, and atomic rollback on injected JSON or Markdown publish failure. [2]
