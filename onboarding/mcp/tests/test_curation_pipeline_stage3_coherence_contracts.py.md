# mcp/tests/test_curation_pipeline_stage3_coherence_contracts.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Unit-regression suite split from `test_curation_pipeline_stage3_mqc_coherence.py` proving Stage 3 coherence 1-based index repair contracts, patch handle ownership guards, coherence `evidenceRef` validation and re-ask hints, entity row deletion fallback, and line-bounded diff excerpts.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Extracted from `test_curation_pipeline_stage3_mqc_coherence.py` to keep every changed test module beneath the 1,200-line hard limit and 80-line function budget. Holds `Stage3CoherenceContractsTests` with `test_one_based_index_coherence_repair_and_patch_ownership` (1-based `judgments[1]`/`judgments[2]` publish refusal targeting, coherence truth repair, and patch handle ownership checks) and `test_coherence_evidence_refs_and_entity_diff_grounding` (`_validate_coherence_evidence_ref` re-ask hints, deleted-card fallback refs, entity row backing-source truth, and diff excerpts).

## Relationships

Tests `application/curation_pipeline/{stage3/coherence,stage3/coherence_truth,stage3/mqc,stage2/closure,stage2/dtos}.py` using `curation_pipeline_test_support.py`.

## Evidence

- `Stage3CoherenceContractsTests` proves 1-based coherence index repair, patch handle ownership guards, coherence `evidenceRef` validation and re-ask hints, and entity/diff grounding. [1]
