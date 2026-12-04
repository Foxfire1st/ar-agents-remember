# mcp/src/agents_remember/memory_quality/knowledge_validator/rules_census.py

## Governing Overview

[memory_quality route overview](../overview.md)

## Purpose

**MIK-R20's nine census rules in the validator's one registry (MIK-R22 rule 9).** Importing the module
registers one `ValidationRule` per entry of `knowledge_census.checks.CENSUS_RULES`, all refusing; `validator.py`
imports it next to the other rule modules, so every place the validator runs (`validate_tree`,
`require_valid_commit`, the managed sync, `knowledge-validate`) runs the census rules too.

## Code Commentary

### Logic

- Upfront single-pass census evaluation runs once per validation inside `context_builder.py::_census_findings_by_rule` and stores grouped findings on `context.artifacts.census_findings_by_rule`.
- Each registered rule (`_rule_check`) reads `context.artifacts.census_findings_by_rule.get(rule_id, ())` when `context.artifacts` is populated, falling back to `check_censuses` only when `context.artifacts is None` (bare `ValidationContext` construction). No module-level `_FINDINGS` weakref cache exists.

### Conventions

- No rule is report-only and none is writer-reported; `parsed.py` is not forked.

### Invariants And Boundaries

- Census findings live strictly on the per-call frozen `ValidationContext.artifacts` with zero module-global or cross-call mutable state.

### Todos

None recorded.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The census design authority is the coordination-root notes Doc12 (the
migration census and its measures) and Doc14 (`notes/ar-intent-reviewer-and-beyond/Doc14-text-canonical-knowledge-layout.md`)
and the requirement packet `MIK-R20@v2` of task `260928_maintained-invariant-knowledge`; they live outside
the code and memory repositories, so they are named here and not cited as rows.

No configured live documentation source was available for this pass.

### Repo-Internal References

The upfront census artifacts and registration.

- Upfront single-pass census evaluation runs once per validation in `_census_findings_by_rule` and stores grouped findings on `context.artifacts.census_findings_by_rule`; no module-level `_FINDINGS` cache exists. [1]
- `_rule_check` reads `context.artifacts.census_findings_by_rule` (falling back to `check_censuses` when `artifacts is None`) and yields only its own rule's findings. [2]

- The registration, one rule per census rule. [3]

- The census rules are registered and refusing. [4]

- `test_knowledge_census_files.py` verifies that no module-level `_FINDINGS` cache exists on `rules_census` and that census findings come from per-call `ValidationArtifacts`. [5]


### Cross-Repo References

No meaningful cross-repo references found: the rules read the validation context's memory trees only.

No cross-repo boundary is crossed by this file.
