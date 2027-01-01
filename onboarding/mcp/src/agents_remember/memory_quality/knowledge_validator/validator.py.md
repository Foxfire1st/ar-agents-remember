# mcp/src/agents_remember/memory_quality/knowledge_validator/validator.py

## Governing Overview

[memory_quality route overview](../overview.md)

## Purpose

**Runs every registered rule over one candidate tree.** `validate_tree` is the validator itself; `validation_applies` is rule 8's applicability; `require_valid_commit` is what a commit route calls before it commits memory.

## Code Commentary

### Logic

- `validate_tree(candidate, *, bases=(), code=None, conversion=False, conversion_debt=False, leaf_publication=False, shared_parses=None, exempt_open_crossing=None)` builds `ValidationContext` through `context_builder.py::build_validation_context` (sharing strict/lenient parses and verified cross-`CodeTree` reference-anchor observations through an optional per-call `CallParsePool` and upfront `ValidationArtifacts`, and forwarding `exempt_open_crossing`) and collects every finding from every registered check (copying `subject=finding.subject` onto each emitted `Violation`). `_reports_at_route` stamps each `Violation.report_only` from its own route and finding, not the registration's legacy flag. `merge_reports` uses sync-merge or standalone-conversion context and, when `merge_requires_carried` is set, also requires the finding to be carried; `migration_debt` uses `Finding.carried` and migration completeness (standalone conversion reports debt it authors). At ordinary routes new debt refuses immediately; complete migration makes all debt refuse. Other rules refuse. `_inherited_open_history(context)` also collects sorted base-unchanged `closed: false` history paths matching `bases[0]` byte-identically into `ValidationReport.inherited_open_history`. The result is a sorted `ValidationReport`. `code` is required unless this is standalone conversion, which checks no anchor for path existence.
- `validation_applies(candidate, bases)` is true when the candidate or any base holds the layout marker.
- **`leaf_publication` (MIK-R09, leaf 260928-MIK-L09).** `validate_tree` and `require_valid_commit` gained a defaulted `leaf_publication` keyword that they pass into the `ValidationContext`: a commit that publishes a leaf (closeout, direct landing, a leaf's recorded landing) then has MIK-R09's history-row rule read every history file not closed in a base, whatever its own `closed` flag (review R1 F1). Every other caller is unchanged.
- `require_valid_commit(candidate, *, bases, code)` returns `None` when validation does not apply, the report when the candidate passes (report-only findings included), and raises `KnowledgeValidationError` naming every refusing violation otherwise.
- **`LeafCommit` (L37).** `leaf_publication` is `False`, `True` or a `LeafCommit(frozen)`. A `LeafCommit` marks a
  leaf publication and also hands in the history files of the commit(s) the candidate sits on when they are not
  bases; `validate_tree` puts them into `ValidationContext.frozen`. A history file closed there is frozen like
  one closed in a base.

### Conventions

- The module imports `rules_history` (MIK-R09, since leaf 260928-MIK-L09: `R09-history-rows` and the bounded `merge_reports` rule `R09-history-rows-merged`), `rules_admission` (MIK-R27, since leaf 260928-MIK-L27), `rules_decisions` (MIK-R13, since leaf 260928-MIK-L13), `rules_formal` (`FV2.1`–`FV2.5` for proof packages and formal claims), `rules_reconsideration` (MIK-R14, since leaf 260928-MIK-L14), `rules_census` (MIK-R20, since leaf 260928-MIK-L20), `rules_references`, `rules_routes` (MIK-R04, since leaf 260928-MIK-L04) and `rules_structure` for their registration side effect, so MIK-R27's registered admission rules, MIK-R13's decision content rules, `rules_formal`'s formal proof-package/claim rules, MIK-R20's nine census rules and MIK-R04's registered family route rules, including nested-routes, run wherever the validator runs. Because admission rules register here, the fixture's exported Doc14 family also produces `R27.4-legacy-unassessed` debt. Reporting depends on an explicit comparison base carrying that state and incomplete migration, or on standalone conversion; this is not an unconditional report-only count at every validation.
- With no bases every anchor is checked for path existence (a writer's or a curator's run).
- `rules_overviews` is also imported for registration. Its registered refusing R80 checks use the same context but return outside leaf publication or during conversion: at publication they enforce fixed purpose heading first, no leaf/date-named sections, and a terminal contiguous citation region. The detailed syntax and standalone-conversion exemption belong to [the overview-rule card](rules_overviews.py.md); neither syntax validation nor a current anchor judges whether the prose is true.

### Invariants And Boundaries

- `require_valid_commit` has no parameter that skips a rule.
- `conversion=True` is explicit standalone-conversion API context, not a CLI skip flag. It may not be combined with comparison `bases`, a paired `code` tree, or a truthy `leaf_publication` (including `LeafCommit`); the validator rejects such combinations with `ValueError` before running checks. Every registered check still runs on a valid standalone conversion.
- Commit applicability is conditional on the candidate and comparison bases, not on an assumed deployment date: validation is skipped only when neither side is converted. A converted candidate or any converted base activates the registered rules.

### Todos

Commit callers must supply the comparison bases and paired code tree. Standalone conversion uses only its explicit API context, without bases, paired code or leaf publication. This boundary does not authorize a CLI skip flag, a report-only commit route or a production guard bypass.

The registration imports include the separate `rules_link_targets` owner. A rule with `merge_requires_carried` reports at its merge/conversion route only when the finding is actually carried; other new failures remain refusing. All rules receive the same newly created frozen `ValidationContext`, whose upfront `ValidationArtifacts` (built once by `context_builder.py::build_validation_context`) owns the once-per-validation family-state, base-anchor, migration-state, census-finding, and history-mismatch reuse without any process-global cache.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The validator's design authority is the coordination-root note
Doc14 (`notes/ar-intent-reviewer-and-beyond/Doc14-text-canonical-knowledge-layout.md`) and the
requirement packet `MIK-R22@v1` of task `260928_maintained-invariant-knowledge`; both live outside
the code and memory repositories, so they are named here and not cited as rows.

No configured live documentation source was available for this pass.

### Repo-Internal References

The three entry points.

- Rule 8's applicability: the marker on any side. [2]

- The commit route's call: nothing, the report, or the refusal. [3]

- Commit routes validate only when a side has the marker. [4]
- The registering import of MIK-R09's history-row rules. [6]

- A leaf publication, and the frozen history files of a `LeafCommit`, reach the context (MIK-R09). [7]

- The registering import of MIK-R14's link guard. [8]
- The registering import of MIK-R13's decision content rules. [9]

- A commit that publishes a leaf, with the history files of the commit it sits on. [10]

- The frozen trees reach the validation context. [11]

- The overview-order module is imported for registration and participates in the same every-rule traversal. [12]

### Cross-Repo References

No meaningful cross-repo references found: the validator reads one memory tree and one paired code tree, both addressed explicitly by the caller.

No cross-repo boundary is crossed by this file.

- Overview-order rules activate at leaf publication, not conversion or ordinary adoption/census/writer validation. [13]

- The validator runs every registered check, copies `subject=finding.subject` onto emitted `Violation`s, and computes each violation's report/refuse through `_reports_at_route`, using route and carried-debt context. [1]
- An unconverted base is refused; standalone conversion checks no anchor path and cannot combine with comparison bases, paired code or leaf publication. [5]
- Current source delta inspected statically: Compute per-finding route reporting, reject mixed conversion contexts and qualify fixture debt; retain applicability and LeafCommit scope. [14]
- Carried-only reporting does not waive new targets and one validation context serves all registered checks. [15]
