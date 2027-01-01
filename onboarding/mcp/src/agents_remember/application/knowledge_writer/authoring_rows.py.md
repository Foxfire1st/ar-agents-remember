# mcp/src/agents_remember/application/knowledge_writer/authoring_rows.py

## Governing Overview

[mcp/src/agents_remember/application/overview.md](../overview.md)

## Purpose

Author judgment rows in the owner's writable history while preserving product-recorded revision evidence.

## Code Commentary

`_write_rows` reads the owner's writable attempt before building judgment rows and refuses a closed one. An authored judgment can place a record and add its stamped revision to that same attempt. The history writer reloads the in-memory attempt after building those judgments, then replaces its `rows` while keeping the produced `written` section and other product-owned fields.

It validates and writes eight judgment row kinds -- invariant, family, onboarding trace, unexplained change, planned, reconsideration, membership and record -- and fills each row's items, revisions, source bindings and anchors.

On consolidation tasks, `_write_rows` stamps sorted `consolidationSubjects` from the worklist's `consolidation_target` items onto the history document (`with_consolidation_subjects`), admits `stands` and `unresolved` dispositions with `testsRun`/`testsNotRun`/`noProofRecorded` on invariant and family rows, and enforces `missing_rule_tests_refusal` on rule rows of consolidation passes. Membership and decision/facet record judgments are separate kinds, not family rows.

`_onboarding_row` accepts `updated` or `no_impact` and rejects covers, effect, because, examined, considered and ref. It fills `sources` from the candidate code snapshot as `{path, blob}`, with `absent` for deletion. A card subject takes every source of the leaf's persisted worklist item of its subject -- a file card's identical-copy group as much as a route overview's governed files -- so the row binds a whole group of copies; a card no item names binds its own path, and an overview no item covers is refused. `_row_sources` owns that choice and `_onboarding_row` supplies it to the row. It preserves crossing marker text and rerun IDs. An `updated` row requires a real counted Markdown or reference change from the recorded memory base to the produced candidate. Realization-only, proof-only and mechanical reference changes do not count. The writer compares a readable recorded base in the candidate's format even when the persisted counted flag disagrees. If the recorded card comparison is unavailable, the writer uses a persisted flag for that subject when present, then compares with the operation base. Ordinary unchanged-card judgments use `no_impact`; this describes the writer, not a backfill instruction for the bounded L53 rollout.

`_membership_row` canonicalizes `membership:<INV>`, bare-invariant and resolvable `handoff:` no_family forms before stored-row lookup, preserving rerun identity. It stores the candidate invariant revision and validates each `considered` family; an invariant listed by any produced-tree family refuses. It rejects covers, effect, because, examined and ref.

`_record_row` handles decisions, facets, weaknesses, and dependents, resolving supported `handoff:` aliases before dispatch and stored-row lookup. It keeps rerun identity and stores the produced record revision. `changed` requires an authored effect; `retired` requires `retire`; `no_impact` carries no effect. For dependents, `apply_record_row_deferrals` enforces DPD-only deferral dispositions (`deferred`, `re_deferred`, `deferral_lifted`, with no `effect`), preserves prior `deferral_lifted` rows/IDs in the leaf, and fills `deferralIds`; non-dependent row builders refuse supplied `deferralIds`. Optional `because` is resolved; covers, examined, considered and ref refuse. `_foreign_carry` and `_reason_with_evidence` keep every previously appended foreign-owner evidence segment, including a bare trailing marker, without duplication on later updates or reason-only rewrites. Same-owner reasons remain authored; this preservation is not a cross-owner replacement grant.

A record row's subject kinds are one list, `RECORD_ROW_KINDS`: decisions, incidents, assumptions, limitations, failure modes, scenarios, diagnostics and terms, plus a weakness and a dependent. A literal ID and a `handoff:` alias resolve against that same list, so an alias reaches every kind its literal ID would (`_resolve_record_subject` also recognizes a same-write removed subject so rerun row ID lookup is preserved). In `_record_row_subject`, a same-write removed subject is admitted only when `request.disposition == "retired"`; an already-absent `DPD-*` subject from an earlier write in the same leaf is admitted only when `history_check.retired_dpd_revision` confirms `request.disposition == "retired"`, an existing open retired `DPD-*` row in immutable pre-write `state.files`, removal grounding, and a positive integer `revision >= 1`, preserving its existing `ROW-*` ID. Brand-new absent rows and all non-`retired` dispositions on absent `DPD-*` subjects are refused.

## The Family Row Constructor (MIK-R48)

`HistoryRowAuthoring._family_row` is the single constructor for family history rows: it delegates effect admission, `examined` resolution, family-revision recording and optional `effect` population to `family_rows.build_family_row` (which uses `family_effect_refusal` and `reached_family_members` from the persisted worklist), then validates the built row against `FamilyRow` before anything is written. Through `build_family_row`, it refuses unsupported effect input (missing or invalid effect, curator-supplied revision, member revision, effect on another disposition), admits an empty or omitted `examined` list only when both the persisted `reached_family` item and the produced family record have no members, and resolves a member absent from `K_C` to its persisted base revision (`>= 1`) while still refusing unknown or non-invariant members.

- One constructor delegates family-row population to `family_rows.build_family_row` and validates the resulting `FamilyRow`. [2]



### History cover destinations and planned-reference ownership

Invariant-row covers may name a destination source path on `moved`, `extended`, `changed` and `deleted` dispositions. `_invariant_row` passes this permission explicitly to `_covers`; the helper still refuses a path without that permission. Its refusal text still says "only on a moved row", which is narrower than the implemented disposition set and must not be read as the operative allowlist. A requested destination relocates the existing entry into that file's sidecar, keeps its identity and authored fields, and re-anchors it against C; `before` remains the base entry anchor. The destination is not merely a replacement string in the history row.

Planned-row authoring validates the row model and delegates reference resolution to `planned_references.unresolved_planned_ref`. The operation carries `coordination_root` for that resolver. The delegated resolver checks deferred requirement endpoints through their requirement owner as well as the existing decision, invariant and history-row references; source shape alone is not reference resolution.

A reconsideration `raise` checks the task-owner question port before changing the staged decision status or adding `(key, question)` to `raised`. `_raise` no longer adds the full question to `notes`; a staged question is not an append receipt. The later committing question append remains a separate operation from knowledge-file persistence.


## Evidence

### Repo-Internal References


- History-row assembly reloads the attempt after any row placements and preserves its produced written revisions. [10]

- The re-point revision's writer evidence survives beside its judgment row. [11]



- Source-inspected authoring: onboarding rows fill candidate source bindings and require counted change for `updated`; canonical membership and decision/facet constructors preserve rerun IDs and foreign evidence. This is static implementation evidence, not a fresh run or acceptance. [1]




- Onboarding rows bind source paths at the code candidate. The fresh card comparison uses the recorded memory base in the candidate format. When unavailable, the persisted subject count precedes the operation base. Membership, record and foreign-evidence row rules retain their owners. [3]



- Invariant covers admit destination paths on moved, extended, changed and deleted rows; the helper refusal wording is narrower than its caller allowlist. [4]
- Validated planned rows delegate reference resolution before returning an authored row. [5]
- A raise checks the question port, stages under_reconsideration and queues the question without appending a full-question note. [6]

- A card row's sources are the sources of the leaf's worklist item of its subject, so a file card whose item covers an identical-copy group binds every copy, its own path is the only fallback, and an overview no item covers is refused. [7]

- `_resolve_record_subject` preserves existing row ID lookup for same-write removed subjects, and `_record_row_subject` restricts absent-subject admission to `disposition == "retired"` using `retired_dpd_revision` for immutable pre-write `DPD-*` revision recovery. [12]
