# mcp/src/agents_remember/application/knowledge_writer/record_keep.py

## Governing Overview

[application route overview](../overview.md)

## Purpose

Implements parse-time validation and canonical authoring expansion for explicit additive `"keep": [...]` on updates of existing `invariant` and `family` records across both `records[]` and `entries[]` while keeping identity, lifecycle `status`, writer-owned fields, and semantic scope completeness strictly fail-closed, and enforces append-only preservation with exact-entry retry deduplication for `AssumptionRecord.attributions` and `AssumptionRecord.assessments`.

## Code Commentary

### Logic

- Declares closed allowlists `KEEPABLE_FIELDS` (`invariant`: `title`, `statement`, `applicability`, `conditions`, `exclusions`, `supersedes`, `admission`; `family`: `title`, `guarantee`, `members`, `routes`, `admission`) and `UNKEEPABLE_FIELDS` (`id`, `kind`, `revision`, `status`, `owner`, `history`, `schema`, `origin`, `writer`), plus `SCOPE_FIELDS` (`applicability`, `conditions`, `exclusions`) and `RecordKeepInput`.
- Parse-time checks (`read_record_keep`, `record_scope_problems`, `read_record_keep_and_scope`, `read_entry_keep`, `read_entry_scope`, `read_entry_keep_and_scope`) refuse `keep` on new records, `handoff:` handles, `remove: true`, unsupported kinds, misplaced `fields.keep`, empty/duplicate/whitespace/unkeepable/unknown names, overlaps between `keep` and explicit fields (including `scope` keys or `statement`), and incomplete invariant scope (`[unfilled_curation_scope]`).
- `assemble_record_document` assembles updated `records[]` documents: without `keep`, it copies the base document, applies explicit `fields`, and for `request.kind == "assumption"` invokes `_merge_assumption_append_only` to enforce append-only prefix preservation of prior `attributions` and `assessments` with exact-entry canonical JSON retry deduplication (aborting atomically before file writes on any deletion, mutation, or reordering). With `keep`, it assembles from a fresh `{schema, id}` skeleton, refuses missing base records and retired base records (`before["status"] == "retired"`) lacking an explicit `status` in `fields`, copies kept base fields via `_copy_kept_fields` (refusing absent/`None` stored fields), and runs `_account_for_base_fields` to refuse silently dropping any non-`None` keepable base field (preserving empty invariant `supersedes: []`).
- `apply_entry_fields` applies `keep`, explicit `statement`, optional `title`/`admission`/`status`, full or partial `scope`, and resolved `supersedes` onto `entries[]` invariant documents without silent inheritance.

## Relationships

Invoked at parse time by `application/knowledge_writer/handoff.py` (`_entry`, `_check_record_fields`) and at authoring time by `application/knowledge_writer/authoring.py` (`_invariant_document`, `_write_record`). Verified by `mcp/tests/test_l2_it2_writer_shorthand.py` and `mcp/tests/test_l2_it3_authoring_fixes.py`.


### Structured Field/Kind Problem Propagation

Delegated `keep` validation emits structured field, expected-kind, and observed-kind details for `handoff.py`'s `ValidationProblem` projection while keeping 2-tuple entry helper compatibility.

## Evidence

- Closed `KEEPABLE_FIELDS`/`UNKEEPABLE_FIELDS` allowlists and parse-time `keep` plus scope completeness validators for `records[]` and `entries[]`. [1]

- `apply_entry_fields` applies explicit entry fields and `keep` onto invariant updates without silent inheritance. [3]

- `assemble_record_document`, `_merge_assumption_append_only`, and `_account_for_base_fields` enforce append-only `AssumptionRecord` attributions/assessments with retry dedup alongside fail-closed `keep` expansion. [2]
- `record_keep` propagates structured field and kind diagnostics alongside existing refusal messages. [4]
