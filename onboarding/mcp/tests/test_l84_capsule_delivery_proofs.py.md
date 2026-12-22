# mcp/tests/test_l84_capsule_delivery_proofs.py

## Governing Overview

[overview](overview.md)

## Purpose

Proves, on the shipped lifecycle corpus with no corpus or compiler patch, that the shared every-role digest and the knowledge, advice, reporting and measurement rules reach exactly the compiled role audiences they are written for, and that a Manager can start the Curator for prerequisite-sync memory reconciliation on a real conflicted enclosure.

## Code Commentary

`_compiled_outcome` and `_compiled` compile one shipped role/operation pair and are imported by other test modules (`test_agent_eval_text_delivery.py`, `test_curator_instruction_wording.py`, `test_l84_unique_detail_pointers.py`). `_linked_instruction_source` follows one emitted action link to its packaged owner file and section, and `_emitted_instruction_detail` reads an emitted detail and checks its step, size, revision and links against the native launch record.

- **Digest.** A native first message for a task-bound Worker and a taskless Architect or Bootstrap carries the role-filtered, link-compacted shipped `core/every-role.md` digest exactly once under the shared heading, immediately before the role's own text.
- **Audiences.** Over every declared role/operation pair, the knowledge-use detail (`reference/knowledge/use.md`) is delivered with its action pointers to the Architect, Investigator, Worker, Reviewer and Curator and to no other role; the advice rule reaches only the Architect and the evidence-reporting rule only the Investigator; the measurement handover pointer reaches every Worker operation and no other role, and every Worker operation also receives the sandbox-actors detail with its two pinned clauses (the case checks no other role for that detail; every role file points to it).
- **Knowledge read.** The action-pointer cases match the current whole-record retrieval clauses for the Investigator, Worker, Reviewer and Curator. The views and request keywords the knowledge-use detail prescribes are the registered `knowledge_read` tool's own (schema properties and advertised views): `_assert_curation_bundle_refusals` checks `("refused", "invalid-input")` for missing or absent `contractPath` on `curation_bundle` while other views return `("refused", "selected_input_unavailable")` with zero coordination writes, `_knowledge_read_instruction_arguments` excludes only documented contextual non-argument occurrences in `reference/knowledge/use.md`, and unknown or misspelled request keywords (including bare `report`) fail.
- **Digest homes.** The manifest declares the digest and the digest map with all roles as audience; the map is neither injected nor a step detail and declares no step.
- **Prerequisite curation.** The Manager's coordination and curation compiles carry the rule that a prerequisite sync reaching Curator-owned memory reconciliation starts the Curator while ordinary curation still follows code `PASS`; `PrerequisiteSyncCuratorTests` then starts that Curator through `start_role` on a conflicted fixture enclosure and leaves the conflicted lines unchanged. The host and the handover compiler are fixture doubles.

## Evidence

- One shipped role/operation pair is compiled without patches. [1]
- An emitted detail is checked against the native launch record. [2]

- The knowledge detail reaches its step in every consuming role/operation and nowhere else. [4]



- The knowledge detail's views and keywords match the registered tool, asserting contract-scoped invalid-input refusals for `curation_bundle` and excluding only documented contextual non-argument occurrences. [5]



- The advice and reporting rules reach only their role audience. [6]

- Measurement checkpoint steps reach every Worker operation. [7]


- The Manager starts the Curator for prerequisite memory reconciliation without healing the conflict. [9]


- Native first messages carry the real digest once. [3]

- Digest homes declare audiences without injecting the map. [8]


- The current pointer fixtures bind the six consuming roles' knowledge index triggers to `reference/knowledge/use.md` (named fragments for Architect/Investigator and whole-detail `use` pointers for Worker/Reviewer/Curator/Consolidator). [10]
