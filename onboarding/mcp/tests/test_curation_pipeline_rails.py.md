# mcp/tests/test_curation_pipeline_rails.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Architecture-fitness test module enforcing ratcheted AST regex-call ceilings, prohibited regex-use and domain checks, banned slop symbol and think-tag substring denylists, per-file size caps, deleted legacy-module and docstring-only `__init__.py` rules, zero direct stage filesystem writes, and branch-aware single-writer guided receipt ownership over `application/curation_pipeline/`, `cli/pipeline/`, `cli/curate.py`, `cli/role_receipt_files.py`, and all six shared `cli/` receipt callers.

## Code Commentary

- `check_regex_ceilings` walks Python ASTs (tracking `re` aliases and direct `from re import ...` bindings via `_count_regex_calls`) and enforces `BACKENDS_REGEX_CEILING = 0`, `REPAIR_REGEX_CEILING = 0`, `STAGE1_REGEX_CEILING = 0`, `CURATION_PIPELINE_TOTAL_CEILING = 12` aggregate across `application/curation_pipeline/` (independent of compile/inline composition), `CLI_ROLE_PIPELINE_TOTAL_CEILING = 2` across `cli/role_pipeline*.py` and `cli/pipeline/**/*.py`, and zero regex calls plus no `re` import in `CLI_ZERO_REGEX_MODULES` (`cli/pipeline/intake.py`, `memory_pass.py`, `repair.py`). `check_prohibited_regex_uses` additionally forbids any regex call inside `PROHIBITED_REGEX_SUBPACKAGES`, `PROHIBITED_REGEX_MODULES`, or `PROHIBITED_CLI_REGEX_MODULES`, forbids `PROHIBITED_CLI_VERDICT_REGEX_SYMBOLS`, and rejects regex calls over any input matching the 24 `FORBIDDEN_REGEX_DOMAIN_TOKENS` even below the numeric ceiling.
- `check_banned_slop_symbols` scans every Python file under `mcp/src/agents_remember/` with no exemptions and forbids `BANNED_SLOP_SYMBOLS` (`_PROSE_ARROW_LINE_RE`, `_UNQUOTED_KEY_LINE_RE`, `_INLINE_THINK_OPEN`, `_INLINE_THINK_CLOSED`, `capture_memory_bytes_snapshot`, `restore_memory_bytes_snapshot`, `POST_WRITE_COHERENCE_STATUSES`, `observe_brief_writes`) from being defined, imported, or referenced, as well as case-insensitive occurrences of `BANNED_SLOP_SUBSTRINGS` (`"<think"`, `"</think"`).
- `check_new_file_size_ceilings` enforces `JSON_EXTRACT_MAX_LOC = 55` on `application/curation_pipeline/backends/json_extract.py`, `SCOPED_REPAIR_MAX_LOC = 450` on `application/curation_pipeline/repair/scoped_repair.py`, and `NEW_FILE_MAX_LOC = 650` on every non-exempt module under `application/curation_pipeline/` (exempting only `EXEMPT_OVER_650_CURATION_FILES`: `batching.py` and `backends/host_seat.py`) and all 18 modules under `cli/pipeline/`, with no hard package-total LOC ceiling.
- `check_deleted_legacy_and_shims` ensures the eight `DELETED_LEGACY_MODULES` and ten `DELETED_CLI_LEGACY_MODULES` (the ten deleted legacy CLI pipeline modules) remain absent and verifies initializer discipline: the five `DOCSTRING_ONLY_INITS` (`stage0`..`stage3`, `repair`, checked when present; `backends/__init__.py` exports public backend names) allow only module docstrings, whereas `CLI_PIPELINE_INIT` (`cli/pipeline/__init__.py`, currently a 1-line docstring) is checked with `allow_future_annotations=True` (`:254-280,296-301,902`), permitting an unaliased `from __future__ import annotations` if present; `check_no_direct_stage_writes` rejects direct `write_text`/`write_bytes`/`unlink`, `FORBIDDEN_STAGE_WRITE_CALLS`, and built-in `open` / `Path.open` write modes across `stage0/`–`stage3/`.
- `check_single_writer_receipt_ownership` enforces via branch-aware AST inspection that `cli/pipeline/seat_store.py` is the sole pipeline receipt writer (using canonical `_write_receipt`), `cli/role_receipt_files.py::_replace_receipt_bytes` delegates to `atomic_write_text`, and all six `CLI_SHARED_RECEIPT_CALLERS` (`paseo_role_tools.py`, `role_held_messages.py`, `role_retirement_receipt.py`, `role_held_store.py`, `role_launch_archive.py`, `role_held_reconcile.py`) perform zero direct receipt writes or locks inside guided branches.
- `CurationPipelineRailsTests.test_curation_pipeline_rails_and_synthetic_violations` verifies the live repository and exercises synthetic violations (including guided-branch negative controls) for all seven rails using `self.subTest(...)`.

## Relationships

Registered in the `architecture-fitness` lane of `mcp/tests/test-evidence-lanes.toml` and as an exact consumer of `_user_settings_guard.py` and `fixtures/repository_profiles/node/package-lock.json` in `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- AST regex ceiling and prohibited-use checks enforce `0` calls in `backends/`, `repair/`, and `stage1/`, `12` aggregate across `application/curation_pipeline/`, `2` across `cli/role_pipeline*` + `cli/pipeline/`, zero regex calls / no `re` import in `intake.py`/`memory_pass.py`/`repair.py`, and forbid regexes in prohibited modules, verdict-regex symbols, or over the 24 forbidden domain tokens below the ceiling. [1]

- `check_banned_slop_symbols`, `check_new_file_size_ceilings`, `check_deleted_legacy_and_shims`, `check_no_direct_stage_writes`, `check_single_writer_receipt_ownership`, and `check_all_rails` enforce banned symbols/substrings, `<= 55`/`<= 450`/`<= 650` LOC caps (exempting only `EXEMPT_OVER_650_CURATION_FILES`), permanent deletion of 8 curation and 10 CLI legacy modules plus docstring-only inits (`CLI_PIPELINE_INIT` additionally permitting unaliased `from __future__ import annotations`), zero direct stage writes, and branch-aware single-writer receipt ownership exclusively in `cli/pipeline/seat_store.py`. [2]

- `CurationPipelineRailsTests` proves live repository compliance and synthetic violation detection (including guided-branch negative controls) for every rail inside one collected test method using `subTest`. [3]
