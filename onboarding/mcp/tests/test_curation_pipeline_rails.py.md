# mcp/tests/test_curation_pipeline_rails.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Architecture-fitness test module enforcing ratcheting AST regex-call ceilings, banned prose-scraping symbol denylists, and new-file size caps over `application/curation_pipeline/` and `cli/role_pipeline*` / `cli/pipeline/`.

## Code Commentary

- `check_regex_ceilings` walks Python ASTs (tracking `re` aliases and direct `from re import ...` bindings) and enforces independent ceilings `CURATION_PIPELINE_COMPILE_CEILING = 51` and `CURATION_PIPELINE_INLINE_CEILING = 3` across `application/curation_pipeline/`, plus `CLI_ROLE_PIPELINE_TOTAL_CEILING = 9` across `cli/role_pipeline*.py` and `cli/pipeline/**/*.py`.
- `check_banned_slop_symbols` scans every Python file under `mcp/src/agents_remember/` and forbids `_PROSE_ARROW_LINE_RE`, `_UNQUOTED_KEY_LINE_RE`, `_INLINE_THINK_OPEN`, and `_INLINE_THINK_CLOSED` from being defined, imported, or referenced.
- `check_new_file_size_ceilings` enforces `NEW_FILE_MAX_LOC = 650` strictly on new modules under `application/curation_pipeline/` (exempting the 34 baseline modules in `EXISTING_CURATION_PIPELINE_FILES`) and all modules under `cli/pipeline/`.
- `CurationPipelineRailsTests.test_curation_pipeline_rails_and_synthetic_violations` verifies the live repository and exercises synthetic violations for every rail using `self.subTest(...)` (preserving the 10,500 collected unit-case budget).

## Relationships

Registered in the `architecture-fitness` lane of `mcp/tests/test-evidence-lanes.toml` and as an exact consumer of `_user_settings_guard.py` and `fixtures/repository_profiles/node/package-lock.json` in `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- AST regex ceiling checks enforce independent `51` compile and `3` inline limits on `application/curation_pipeline/` and `9` total across `cli/role_pipeline*` plus `cli/pipeline/`. [1]
- `check_banned_slop_symbols` scans every Python file under `mcp/src/agents_remember/` with no baseline exemptions, while `check_new_file_size_ceilings` enforces the `650`-LOC guard on new pipeline modules in both roots and exempts only the 34 baseline `application/curation_pipeline/` modules (`:216-236`). [2]
- `CurationPipelineRailsTests` proves live repository compliance and synthetic violation detection for every rail inside one collected test method using `subTest`. [3]
