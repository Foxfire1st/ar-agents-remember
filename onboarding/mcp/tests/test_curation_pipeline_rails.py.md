# mcp/tests/test_curation_pipeline_rails.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Architecture-fitness test module enforcing ratcheted AST regex-call ceilings, prohibited regex-use and domain checks, banned slop symbol and think-tag substring denylists, per-file size caps, deleted legacy-module and docstring-only `__init__.py` rules, and zero direct stage filesystem writes over `application/curation_pipeline/` and `cli/role_pipeline*` / `cli/pipeline/`.

## Code Commentary

- `check_regex_ceilings` walks Python ASTs (tracking `re` aliases and direct `from re import ...` bindings via `_count_regex_calls`) and enforces `BACKENDS_REGEX_CEILING = 0`, `REPAIR_REGEX_CEILING = 0`, `STAGE1_REGEX_CEILING = 0`, `CURATION_PIPELINE_TOTAL_CEILING = 12` aggregate across `application/curation_pipeline/` (independent of compile/inline composition), and `CLI_ROLE_PIPELINE_TOTAL_CEILING = 9` across `cli/role_pipeline*.py` and `cli/pipeline/**/*.py`. `check_prohibited_regex_uses` additionally forbids any regex call inside `PROHIBITED_REGEX_SUBPACKAGES` / `PROHIBITED_REGEX_MODULES` or over any input matching the 24 `FORBIDDEN_REGEX_DOMAIN_TOKENS` even below the numeric ceiling.
- `check_banned_slop_symbols` scans every Python file under `mcp/src/agents_remember/` with no exemptions and forbids `BANNED_SLOP_SYMBOLS` (`_PROSE_ARROW_LINE_RE`, `_UNQUOTED_KEY_LINE_RE`, `_INLINE_THINK_OPEN`, `_INLINE_THINK_CLOSED`, `capture_memory_bytes_snapshot`, `restore_memory_bytes_snapshot`, `POST_WRITE_COHERENCE_STATUSES`, `observe_brief_writes`) from being defined, imported, or referenced, as well as case-insensitive occurrences of `BANNED_SLOP_SUBSTRINGS` (`"<think"`, `"</think"`).
- `check_new_file_size_ceilings` enforces `JSON_EXTRACT_MAX_LOC = 55` on `application/curation_pipeline/backends/json_extract.py`, `SCOPED_REPAIR_MAX_LOC = 450` on `application/curation_pipeline/repair/scoped_repair.py`, and `NEW_FILE_MAX_LOC = 650` on every non-exempt module under `application/curation_pipeline/` (exempting only `EXEMPT_OVER_650_CURATION_FILES`: `batching.py` and `backends/host_seat.py`) and all modules under `cli/pipeline/`, with no hard package-total LOC ceiling.
- `check_deleted_legacy_and_shims` ensures the eight `DELETED_LEGACY_MODULES` remain absent and the five `DOCSTRING_ONLY_INITS` (`stage0`..`stage3`, `repair`, checked when present; `backends/__init__.py` exports public backend names) contain only module docstrings; `check_no_direct_stage_writes` rejects direct `write_text`/`write_bytes`/`unlink`, `FORBIDDEN_STAGE_WRITE_CALLS`, and built-in `open` / `Path.open` write modes across `stage0/`–`stage3/`.
- `CurationPipelineRailsTests.test_curation_pipeline_rails_and_synthetic_violations` verifies the live repository and exercises synthetic violations for all six rails (including boundary composition independence for the aggregate 12-regex ceiling and `_check_synthetic_legacy_shim_and_stage_write_rails`) using `self.subTest(...)`.

## Relationships

Registered in the `architecture-fitness` lane of `mcp/tests/test-evidence-lanes.toml` and as an exact consumer of `_user_settings_guard.py` and `fixtures/repository_profiles/node/package-lock.json` in `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- AST regex ceiling and prohibited-use checks enforce `0` calls in `backends/`, `repair/`, and `stage1/`, `12` aggregate across `application/curation_pipeline/`, `9` across `cli/role_pipeline*` + `cli/pipeline/`, and forbid regexes in prohibited modules or over the 24 forbidden domain tokens below the ceiling. [1]
- `check_banned_slop_symbols`, `check_new_file_size_ceilings`, `check_deleted_legacy_and_shims`, `check_no_direct_stage_writes`, and `check_all_rails` enforce banned symbols/substrings across Python files under `mcp/src/agents_remember/`, `<= 55`/`<= 450`/`<= 650` LOC caps across existing and new modules in `application/curation_pipeline/` and `cli/pipeline/` (exempting only `EXEMPT_OVER_650_CURATION_FILES`), permanent deletion of the eight legacy modules plus the five `DOCSTRING_ONLY_INITS` (`stage0`–`stage3`, `repair`, when present; `backends/__init__.py` exports public names), and zero direct stage filesystem writes. [2]
- `CurationPipelineRailsTests` proves live repository compliance and synthetic violation detection for every rail inside one collected test method using `subTest`. [3]
