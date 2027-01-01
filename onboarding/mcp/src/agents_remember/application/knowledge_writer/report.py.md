# mcp/src/agents_remember/application/knowledge_writer/report.py

## Governing Overview

[application route overview](../overview.md)

## Purpose

**What one writer operation reports.** `WriteReport` records every record, entry, carried entry, history row, requirement endpoint, evidence outcome, and validator finding for one `write_knowledge` run (`to_document` renders the `--json` payload with `"operation": "knowledge-write"` and camelCase keys; `render` renders the text form).

## Code Commentary

### Logic

- `Action` is `created`, `updated`, `unchanged`, or `removed`; `WriteState` is `written`, `planned`, or `refused`; `EvidenceState` is `proof_written`, `needs_facet`, or `unresolvable`.
- `EvidenceOutcome.stored_in` names the records whose `origin.handoff` holds the evidence, or `knowledge/history/<owner>.json#<record ID>` for evidence stored in a history row (empty `stored_in` renders `"nothing: the entry authored no record"`).
- `carried` lists entries re-recorded at C (`carry.carry_entries`) because their anchored content stayed identical while the file blob moved, and `carried_history_subjects` (`carriedHistorySubjects` in JSON) lists the open history subjects updated by carry-forward.
- `EndpointOutcome` records each touched record's requirement link (`record`, `field`, `relation`, `endpoint`, `state`, `code`, `detail`, plus `changed` and `archived` in JSON), rendered via `_endpoint_line`. Unchanged inherited unresolved endpoints are reported without refusal; newly introduced or changed unresolved endpoints with a coordination root supplied refuse the write before memory publication.
- **Refused reports and durable external questions (`report.py:124-140, 201-202`).** A refused report records `plannedBeforeRefusal`, clears committed-looking record, entry, row, carry, `carried_history_subjects`, evidence, ruling, and `questions_staged` collections, and states that those outcomes were planned before refusal and no memory file was written. Already-published task questions remain durable external effects on `questionsPublished` and `writeManifest.external_written` even when a subsequent memory write is refused, while scratch-buffered questions appear separately on `questionsStaged`.
- **Uniform `write_manifest` and `validation_problems`.** `WriteReport` exposes `write_manifest` (combining written/removed memory and brief paths plus external published task questions across both success and refusal) and `validation_problems` (projecting handoff `Problem` items and validator `Violation` items into `ValidationProblem`, with `_violation_problem` mapping `target_id` to `v.subject or v.path or None`) in `to_document()` while preserving legacy refusal wording and collections.

## Evidence

- Refused reports clear action/evidence/staged collections and expose the planned count and durable question identities. [9]

- Serialized requirement outcomes include `changed` and `archived` metadata. [10]
- The outcome of one evidence-bearing entry. [1]

- The report and its refused flag. [2]
- The JSON form (including `carriedHistorySubjects` and `questionsStaged`). [3]
- The text form. [4]

- The carried entries in the report, JSON, and text. [5]

- One requirement endpoint a record links and the owner's answer, `resolved` or `unresolved`: an unchanged unresolved link is reported, while a changed one with a coordination root refuses the write naming the endpoint and its code. [6]

- The report's requirement endpoints and their JSON key. [7]
- The text line per endpoint comes from `_endpoint_line`, keeping `render` compact. [8]

- `WriteReport.write_manifest`, `validation_problems`, `_violation_problem` (propagating `v.subject or v.path or None` into `target_id`), and `to_document` surface uniform manifests, `carriedHistorySubjects`, `questionsStaged`, and structured problems alongside existing refusal fields. [11]
