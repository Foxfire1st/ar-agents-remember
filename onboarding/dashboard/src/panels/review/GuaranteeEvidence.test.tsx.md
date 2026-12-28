# dashboard/src/panels/review/GuaranteeEvidence.test.tsx

## Governing Overview

[review route overview](overview.md)

## Purpose

Vitest and Testing Library suite verifying `GuaranteeEvidence.tsx`, `formalEvidence.ts`, and their Intent Reviewer mounts (`FamilyGuarantees` and `SubjectReview`).

## Code Commentary

Exercises all six `FormalEvidenceStatus` states distinctly from test checks, asserts `exception` styling differs from `verified`, verifies `INV-P4Z520` (stale/failed/incomplete, partial/unknown scope, uncovered clauses, disputed assumptions, chains, and transitions outside closed `<details>` plus zero raw `snake_case` prose leakage), `INV-S545PW` (at most one grouped `<details data-disclosure="identifiers">` even with 12 claims, and zero when unverified), `INV-811GC5` (no inline scroll or `maxHeight` containers), `INV-DYDMDD` (clickable durable proof-source links calling `onOpenFromCenter` and `isMemoryChangePath` routing), and UUID `selector_map` resolution inside mounted `GuaranteeComparisonBlock` and `SelectedStatement`.

## Relationships

- Tests `dashboard/src/panels/review/GuaranteeEvidence.tsx`, `dashboard/src/data/formalEvidence.ts`, `FamilyGuarantees.tsx`, and `SubjectReview.tsx`.

## Evidence

- Tests all six explicit statuses, distinct `exception` vs `verified` styling, `INV-P4Z520`, `INV-S545PW`, `INV-811GC5`, `INV-DYDMDD`, and mounted `FamilyGuarantees`/`SubjectReview` integration. [1]
