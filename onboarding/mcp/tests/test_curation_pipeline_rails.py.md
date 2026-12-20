# mcp/tests/test_curation_pipeline_rails.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Architecture-fitness test module enforcing ratcheting AST regex-call ceilings, banned slop symbol and think-tag substring denylists, and file-size caps over `application/curation_pipeline/` and `cli/role_pipeline*` / `cli/pipeline/`.

## Code Commentary

- `check_regex_ceilings` walks Python ASTs (tracking `re` aliases and direct `from re import ...` bindings via `_count_regex_calls`) and enforces combined compiled + inline ceilings `BACKENDS_REGEX_CEILING = 0` across `application/curation_pipeline/backends/`, `CURATION_PIPELINE_TOTAL_CEILING = 36` aggregate across `application/curation_pipeline/` (independent of compile/inline composition), and `CLI_ROLE_PIPELINE_TOTAL_CEILING = 9` across `cli/role_pipeline*.py` and `cli/pipeline/**/*.py`.
- `check_banned_slop_symbols` scans every Python file under `mcp/src/agents_remember/` with no exemptions and forbids `BANNED_SLOP_SYMBOLS` (`_PROSE_ARROW_LINE_RE`, `_UNQUOTED_KEY_LINE_RE`, `_INLINE_THINK_OPEN`, `_INLINE_THINK_CLOSED`, `capture_memory_bytes_snapshot`, `restore_memory_bytes_snapshot`, `POST_WRITE_COHERENCE_STATUSES`, `observe_brief_writes`) from being defined, imported, or referenced, as well as case-insensitive occurrences of `BANNED_SLOP_SUBSTRINGS` (`"<think"`, `"</think"`).
- `check_new_file_size_ceilings` enforces `JSON_EXTRACT_MAX_LOC = 55` on `application/curation_pipeline/backends/json_extract.py` and `NEW_FILE_MAX_LOC = 650` on new modules under `application/curation_pipeline/` (exempting the 34 baseline modules in `EXISTING_CURATION_PIPELINE_FILES`, using the `stage0/`–`stage3/` subpackage paths) and all modules under `cli/pipeline/`.
- `CurationPipelineRailsTests.test_curation_pipeline_rails_and_synthetic_violations` verifies the live repository and exercises synthetic violations for every rail (including boundary composition independence for the aggregate 36-regex ceiling) using `self.subTest(...)`.

## Relationships

Registered in the `architecture-fitness` lane of `mcp/tests/test-evidence-lanes.toml` and as an exact consumer of `_user_settings_guard.py` and `fixtures/repository_profiles/node/package-lock.json` in `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- AST regex ceiling checks enforce `0` total calls in `application/curation_pipeline/backends/`, `36` aggregate (compile + inline) across `application/curation_pipeline/`, and `9` total across `cli/role_pipeline*` plus `cli/pipeline/`. [1]
- `check_banned_slop_symbols` scans every Python file under `mcp/src/agents_remember/` for the eight `BANNED_SLOP_SYMBOLS` and case-insensitive `BANNED_SLOP_SUBSTRINGS` (`<think`, `</think`) with no exemptions, while `check_new_file_size_ceilings` enforces `<= 55` LOC on `backends/json_extract.py` and `<= 650` LOC on new `application/curation_pipeline/` modules (exempting the 34 baseline entries in `EXISTING_CURATION_PIPELINE_FILES`) and all `cli/pipeline/` modules. [2]
- `CurationPipelineRailsTests` proves live repository compliance and synthetic violation detection for every rail inside one collected test method using `subTest`. [3]
