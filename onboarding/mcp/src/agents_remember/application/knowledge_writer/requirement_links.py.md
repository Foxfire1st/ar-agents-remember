# mcp/src/agents_remember/application/knowledge_writer/requirement_links.py

## Governing Overview

[application route overview](../overview.md)

## Purpose

**Requirement link resolution and changed-link admission for touched records.** `requirement_endpoints(state, records, coordination_root)` resolves each touched record's `links[]` requirement endpoints (deduplicated via `dict.fromkeys`), validates `RequirementReference` targets through `requirement_endpoint.resolve_requirement_endpoint`, and produces `EndpointOutcome` rows recording resolution state, `changed` identity, and `archived` status. `stored_links` snapshots previous complete links before authoring.

## Code Commentary

### Logic

- Only record `links[]` targets carrying a `task` key are resolved here (sidecar `references{}` are outside this pass); malformed requirement targets are left to rendered-record model validation.
- With a coordination root supplied, `requirement_link_problems` refuses newly introduced or changed unresolved requirement links before any knowledge file is published; unchanged inherited unresolved links and absent-root runs remain observations rather than refusals.
- This task-plane admission is separate from the standalone validator's optional observations, and the module writes no files.

## Evidence

- Each requirement link target of the run's records, with the owner's resolution. [1]
- The lifted-decision test first refuses the mismatched requirement endpoint without writes, reports the resolved and unresolved endpoints, then repairs that endpoint and checks a successful round-trip plus an unchanged rerun. Anchor: `test_a_lifted_decision_round_trips_and_its_requirement_endpoints_are_reported`. [2]
- Endpoint outcomes compare complete current links with their previous record links and retain archived state. [3]
- Only changed unresolved links with a supplied coordination root yield writer problems. [4]
