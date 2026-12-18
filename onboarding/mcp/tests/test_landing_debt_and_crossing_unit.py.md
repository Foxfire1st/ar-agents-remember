# mcp/tests/test_landing_debt_and_crossing_unit.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Unit-regression test module (`unit-regression` lane, 4 `unittest.TestCase` methods using `subTest`) proving Day-0 unclosed crossing validation, non-silent rule-grouped refusal formatting and overflow delivery, typed verdict debt classification and `MasterRetirementProof.postLandingDebt` serialization, and atomic debt/partial-landing sidecars.

## Code Commentary

- `LandingDebtAndCrossingUnitTests.test_r1_unclosed_crossing_validator_rule` exercises `R93-crossing-closed` across no-base refusal, `bases[0]` byte-identical exemption, `bases[1]` incoming non-exemption, parked journal-owned exemption vs unrelated open crossings, closed `rows: []` acceptance, and `conversion=True` skip.
- `test_r3_rule_grouped_refusal_format_and_overflow_delivery` verifies the 31+1+1 rule-grouped refusal format, structural-first ordering, `ruleTotals`, shaped overflow delivery across `worktree_record_landing` / `worktree_integrate` / `worktree_checkpoint_landing`, 7-code `[code]`-first water-filled capping, and >8,192-char single-line `bound_unstructured_refusal` with durable `fullDetail` retention.
- `test_r4_typed_verdict_debt_classification_and_proof_schema` proves `LandingGateVerdict.is_debt_only` vs mixed/unverifiable/validator hard vetoes, `PostLandingDebt` / `MasterRetirementProof` `exclude_none=True` byte-identity, `document_field_effects` `AUDIT` entries, and `tool_answer_short_fields` (`staleDocuments.count`, `checkpointed`, `ruleTotals`).
- `test_r4_sidecar_staging_and_partial_landing_store` verifies `.ar-sidecars/` atomic `stage_post_landing_debt` / `matching_post_landing_debt` / legacy-first `clear_post_landing_debt`, `os.lstat` ENOENT-only fallback (refusing `ENOTDIR`, symlinks on canonical/legacy/`reports/` paths including `pre-pr-attestation.json`, and malformed canonical files), `record_partial_landing` deduplication, legacy seeding only on canonical absence, ancestor pruning, and `MAX_PARTIAL_LANDING_ACKS` cap.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`; complements the Git-backed integration proofs in `test_master_landing_retirement_r93_integration.py` and `test_master_landing_r93_repairs_integration.py`.

## Evidence


- `LandingDebtAndCrossingUnitTests` packages unit coverage for crossing validation, rule-grouped refusal formatting/overflow, typed debt classification/proof schema, and sidecar persistence in four `subTest`-based methods. [1]
