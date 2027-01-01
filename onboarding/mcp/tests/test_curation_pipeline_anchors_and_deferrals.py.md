# mcp/tests/test_curation_pipeline_anchors_and_deferrals.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit and real-writer E2E test suite proving prior-pass `added`/`retired`/`reanchored` anchor projection parity with `knowledge_gate.predicates.required_covers`, duplicate `stale_invariant` + `touched_invariant` row merging, and Stage 2B blocking due-task `DFR-*` deferral joining, validation, `redefer`, and `lift`.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, `fixtures/repository_profiles/node/package-lock.json`, and `writer_worklist_test_support.py` in `mcp/tests/evidence-lifecycle.toml`. Verifies `builder.py::_project_knowledge_change_anchors` + `bundle_gate.py::required_cover_ids_from_anchors` + `stage2/candidate_briefs.py::merge_invariant_source_rows` + `stage3/rejudge_context.py::extract_bundle_cover_maps` 1:1 parity with `knowledge_gate.predicates.required_covers`; and verifies blocking due deferrals on unchanged fresh-link documents (distinct from non-blocking warnings), refusal of silent skip/unedited confirm/confirmation keys on `redefer`/wrong `targetId`, omission of `document`/`confirmed`/`stands_on_patch` on deferral-only writes, and end-to-end real `write_knowledge` + `deferral_gate_findings` closure.

## Relationships

Tests `application/knowledge_curation_bundle/{builder,render_md}.py`, `application/curation_pipeline/{bundle_gate,prompts}.py`, `stage2/{candidate_briefs,closure,dependent_evidence,dependent_removal,dtos,knowledge,relations}.py`, and `stage3/{rejudge,rejudge_context}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Anchor-projection and deferral tests prove 1:1 prior-pass `added`/`retired`/`reanchored` ownership and required-cover parity (including merged duplicate `stale_invariant` + `touched_invariant` rows) alongside end-to-end Stage 2B blocking `DFR-*` `redefer`/`lift` and target/confirmation-field guards. [1]
