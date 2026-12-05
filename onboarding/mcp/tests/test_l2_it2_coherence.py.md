# mcp/tests/test_l2_it2_coherence.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Verifies live `closeoutReady: true` emission on validated `curator_coherence` responses and three-way `expected_prepared_binding_digest` verification across prepare, publish, validate, and closeout-gate checks.

## Code Commentary

Exercises the `MQC #1 -> prepare -> publish -> validate` single-pass Curator flow without a second `memory_quality_check` call (`test_mqc_once_then_prepare_publish_validate_sets_closeout_ready_and_passes_closeout_gate`), confirms post-validate code or memory mutations fail closed on both `validate` and closeout gates (`test_post_validate_mutation_fails_both_validate_and_closeout_gate_closed`), and verifies non-valid states never emit `closeoutReady: true` (`test_non_valid_states_never_emit_closeout_ready_true`). Also proves digest-bound publish matches explicit six-header records on zero- and multi-candidate leaves, composes with `judgments_file`, preserves explicit six-header backward compatibility, refuses stale P1 digests after memory edits even when candidate sets are identical, refuses missing or corrupt prepared artifacts, and fails closed on live candidate-set drift, drift in any of the six `expected_*` bindings, or conflicts between the digest and explicit expected headers.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`integration`), `mcp/tests/evidence-lifecycle.toml`, and `mcp/test_support/agents_remember_test_support/code_quality/dependency_ownership.py` (`REPOSITORY_TEST_INPUT_CONSUMERS`). Targets `curator_coherence_prepared.py`, `curator_coherence_publication.py`, `models/lifecycles/curator_coherence.py`, and closeout gate checks.

## Evidence

- Proves `MQC #1 -> prepare -> publish -> validate` sets live `closeoutReady=True` and passes the closeout gate with zero second `memory_quality_check` calls. [1]
- Proves mutating code or memory after `validate` fails closed on both `validate` and the closeout gate. [2]
- Proves re-preparing after a memory edit with identical candidates refuses a stale P1 `expected_prepared_binding_digest` fail-closed. [3]
- Proves live drift in any of the six expected bindings or conflicts with explicit headers refuse fail-closed. [4]

## Citations

- Proves `MQC #1 -> prepare -> publish -> validate` sets live `closeoutReady=True` and passes the closeout gate with zero second `memory_quality_check` calls. \[1] [1]
- Proves mutating code or memory after `validate` fails closed on both `validate` and the closeout gate. \[2] [2]
- Proves re-preparing after a memory edit with identical candidates refuses a stale P1 `expected_prepared_binding_digest` fail-closed. \[3] [3]
- Proves live drift in any of the six expected bindings or conflicts with explicit headers refuse fail-closed. \[4] [4]
