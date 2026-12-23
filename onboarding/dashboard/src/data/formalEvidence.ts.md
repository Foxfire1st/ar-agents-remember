# dashboard/src/data/formalEvidence.ts

## Governing Overview

[dashboard/src/data overview](overview.md)

## Purpose

Declares the TypeScript wire interfaces mirroring `models/verification/evidence.py` and provides O(1) lookup (`formalEvidenceForSubject`) and memory-path detection (`isMemoryChangePath`) with zero client-side status or impact recomputation.

## Code Commentary

Mirrors `FormalEvidenceStatus`, `FormalScopeState`, `FormalTargetKind`, `FormalImpactTrigger`, `GuaranteeFormalEvidence`, `ReviewSideFormalEvidence`, and `ReviewFormalEvidence` verbatim as served on `ReviewTreesResult.formal_evidence`. `formalEvidenceForSubject(leafTrees, subjectId)` resolves either a UUID selector (via `side.selector_map[subjectId]`) or a canonical text ID into a `SubjectFormalEvidencePair` carrying before/after evidence and availability state, returning `null` when `leafTrees` is not in the `'trees'` phase or carries no formal evidence for that subject. `isMemoryChangePath(path)` classifies `knowledge/` and `onboarding/` paths so `onOpenFromCenter` routes durable proof-source links to the memory pane of `ChangeSetViewer`.

## Relationships

- Imported by `dashboard/src/data/reviewTrees.ts`, `dashboard/src/panels/review/GuaranteeEvidence.tsx`, `FamilyGuarantees.tsx`, `SubjectReview.tsx`, `FamilyReviewCenter.tsx`, and `ReviewWorkspace.tsx`.
- Tested in `dashboard/src/panels/review/GuaranteeEvidence.test.tsx`.

## Evidence

- Declares TypeScript wire mirrors for the six-state `GuaranteeFormalEvidence`, `ReviewSideFormalEvidence`, and `ReviewFormalEvidence` shapes. [1]
- `formalEvidenceForSubject` performs pure lookup via `selector_map` or canonical ID without recomputing formal status or triggers in TypeScript. [2]
- `isMemoryChangePath` detects `knowledge/` and `onboarding/` paths for memory-pane navigation in `ChangeSetViewer`. [3]
