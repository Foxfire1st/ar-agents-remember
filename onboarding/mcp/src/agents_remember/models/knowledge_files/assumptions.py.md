# mcp/src/agents_remember/models/knowledge_files/assumptions.py

## Governing Overview

[models route overview](../overview.md)

## Purpose

Defines rank-2 attributable assumption models, the single shared durable-reference guard, canonical assertion-digest helpers, and typed producer assumption handoff shapes (`ProducerAssumptionAccount`, `ProducerAssumptionEntry`) shared across knowledge records, task documents, review rounds, knowledge writing, and curation intake without duplicating validators or importing higher layers.

## Code Commentary

- `validate_durable_ref` rejects blank paths, whitespace/NUL characters, absolute POSIX or Windows drive paths, `file://` URLs, backslashes, `.`/`..`/empty segments, ephemeral or scratch path segments (`.agents-remember`, `role-executions`, `scratch`, `tmp`, `var/tmp`, `temp/curation-tx`), and credential or secret filenames/tokens (`.env`, `.ssh`, `id_rsa`, `id_ed25519`, `.pem`, `.key`, `secret`, `credential`, `token`, `password`). `DurableRef` applies `validate_durable_ref` via `DurablePath` and omits `None` fields on serialization.
- `validate_assumption_target` admits trimmed record IDs (`RECORD_ID_PATTERN`), `route:<path>`, and repository-relative paths while rejecting ephemeral segments.
- `compute_assertion_digest` computes a deterministic `sha256:` digest over canonicalized trimmed `proposition`, trimmed `basis`, and sorted deduplicated `targets`. `assertion_targets_from_links` extracts canonical target strings from a stored `AssumptionRecord`'s outgoing `Link` entries so stored records use the same digest calculation.
- `AssumptionAttribution` (`role` in `worker | reviewer | curator | developer`, `task`, `summary`, `assertionDigest`, optional `candidateRef`, `ref`, display-only `actor`) and `AssumptionAssessment` (`role` in `reviewer | curator | developer`, `task`, `stance` in `accepted | disputed | superseded | withdrawn`, `reason`, `assessedAssertionDigest`, optional `round >= 1`, `ref`) extend `FileModel` and reject explicit `null` keys inside nested `ref`.
- `current_assessment_for` scans assessments in reverse order and returns the latest entry matching `assertion_digest` verbatim (and optional `role`), ensuring a revised assertion digest never inherits an earlier acceptance.
- `ProducerAssumptionEntry` requires unique `targets` and a non-blank `reason` whenever `stance` is set, and computes `assertion_digest()`. `ProducerAssumptionAccount` requires unique entry `key` values and classifies non-empty entries as `"present"` and empty entries as `"none-declared"`; `assumption_account_state` maps `None` to `"absent"` for exact 3-state gap semantics.

## Relationships

- Imported by `models/knowledge_files/records.py` (`AssumptionRecord`), `tasks/document.py` (`TaskDocument.workerAssumptions`), `tasks/route_review.py` (`ReviewRound.assumptions`), `tasks/document_field_effects.py`, `tasks/render.py`, `worktrees/review_history.py`, `mcp/registration/tasks.py`, `application/knowledge_writer/record_keep.py`, `application/knowledge_writer/assumption_materialization.py`, and `cli/pipeline/intake.py`.
- Verified by `mcp/tests/test_fv3_r01_assumptions_and_handoff.py`, `mcp/tests/test_fv3_r01_task_doc_handoff.py`, and `mcp/tests/test_fv3_r01_assumption_materialization.py`.

## Evidence

- `validate_durable_ref` and `DurableRef` enforce the single shared refusal guard against host, scratch/ephemeral, and secret/credential paths. [1]
- `compute_assertion_digest`, `assertion_targets_from_links`, and `current_assessment_for` bind assessments to exact canonical assertion digests so revised assertions never inherit prior acceptance. [2]
- `AssumptionAttribution` and `AssumptionAssessment` define the typed append-only provenance models while rejecting explicit nulls inside nested `ref`. [3]
- `ProducerAssumptionEntry`, `ProducerAssumptionAccount`, and `assumption_account_state` define typed producer assumption handoff with exact 3-state gap semantics (`absent`, `none-declared`, `present`). [4]
