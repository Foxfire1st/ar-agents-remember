# dashboard/src/panels/review/GuaranteeEvidence.tsx

## Governing Overview

[review route overview](overview.md)

## Purpose

Renders server-computed six-state formal verification evidence (`GuaranteeFormalEvidence`) inside Intent Reviewer strictly distinct from test checks (`PRF-*`).

## Code Commentary

Renders a `<section data-review-content="formal-evidence">` titled **Formal proofs** (`separate from test checks`) using Panda design tokens only (`mint` for `verified`, `amber` for `stale`/`partial`, `alarm` for `failed`/`incomplete`/`unknown`, `cyan` for `exception`, and `muted`/`grid` for `unverified`) so developer exceptions never resemble verified proofs. Non-verified statuses, `partial`/`unknown` scope badges, before-to-after transitions, triggers, staleness/failure reasons, uncovered clauses, disputed assumptions, developer exceptions, claim chains, incomplete diagnostics (`role="alert"`), and clickable durable proof-source links (`knowledge/formal-sources/**`) all render outside closed disclosures (`INV-P4Z520`). Raw hashes, declaration digests, run IDs, and package/claim IDs are grouped inside at most one `<details data-disclosure="identifiers">` per subject (zero disclosures when unverified with no claims, `INV-S545PW`). Uses fit layout with zero nested scroll containers (`INV-811GC5`), maps internal `snake_case` trigger and diagnostic tokens to readable English in visible prose, and opens durable proof sources via `onOpenFromCenter` (`INV-DYDMDD`).

## Relationships

- Mounted inside `FamilyGuarantees.tsx::GuaranteeComparisonBlock`, `SubjectReview.tsx::SelectedStatement`, and `ReviewWorkspace.tsx::FamilyState`, consuming `SubjectFormalEvidencePair` from `dashboard/src/data/formalEvidence.ts`.
- Covered by `dashboard/src/panels/review/GuaranteeEvidence.test.tsx`.

## Evidence

- Styles all six `FormalEvidenceStatus` badges with distinct Panda tokens (`mint` for `verified`, `cyan` for `exception`, `amber` for `stale`, `alarm` for `failed`/`incomplete`). [1]
- Renders triggers, reasons, uncovered clauses, disputed assumptions, exceptions, claim chains, incomplete diagnostics, and proof-source links outside disclosures. [2]
- Groups all claim, package, run, declaration, and hash identifiers inside at most one `<details data-disclosure="identifiers">` per subject. [3]
- `GuaranteeEvidence` mounts `<section data-review-content="formal-evidence">` with fit layout and zero nested scroll boxes. [4]
