# mcp/tests/test_curator_coherence_measured_quality.py

## Governing Overview

[Tests](overview.md)

## Purpose

Checks measured quality binding across coherence publication and a later full quality check.

## Code Commentary

Integration cases run quality, publish coherence and run quality again on the unchanged candidate, both with and without a published assessment. Assessment listing alone preserves freshness. Changes to candidate identity, measured report content, findings or other attestation facts make the binding stale.

The suite also checks dependency reconstruction, old generations without measured fields, and complete-file integrity. Historical readability does not make an old record current. An end-to-end Workflow B regression case (`test_workflow_b_review_start_preserves_coherence_and_real_addition_stales`, with helper `_run_reviewer_start_actions`) verifies that Reviewer start writing Git-ignored `briefs/_task/review-start.md` plus `begin_review` and `read_ar_files` keeps `measuredReportSha256`, `measuredAttestationSha256`, `coherenceStatus == "current"`, and `closeoutReady is True` unchanged across Reviewer full `memory_quality_check`, while adding a real non-ignored file still reports in `addedFiles`, changes `measuredReportSha256`, and marks coherence `curator-coherence-stale`.

## Relationships

The tests use shared lifecycle fixture support and the production quality/coherence paths. Their assertions describe the regression contract; this card does not claim an additional execution of the suite.

## Evidence

- Publication remains current after the next unchanged quality check. [1]
- Assessment listing is excluded from measured identity. [2]
- Complete stored bytes retain independent integrity checks. [3]

- Workflow B Reviewer start writing Git-ignored `briefs/_task/review-start.md` preserves measured quality hashes and current coherence across Reviewer full `memory_quality_check`, while a real non-ignored addition reports in `addedFiles` and stales coherence. [4]
