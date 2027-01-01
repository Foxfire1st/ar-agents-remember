# mcp/tests/curation_pipeline_hardened_e2e_support.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Shared isolated temporary Git worktree, external-memory repository, coordination enclosure, and replay-backend builders used by the seven hardened `L116`–`L123` curation-pipeline end-to-end integration tests.

## Code Commentary

Declared as a permanent `shared-support` artifact in `mcp/tests/evidence-lifecycle.toml` (introduced by `261112-BUG-L123`) with exact consumer `mcp/tests/test_curation_pipeline_hardened_e2e_integration.py`. Defines `HardenedWorld` and `FpReplayBackend` (carrying a synthetic secret in `extra_body` to verify fingerprint redaction), anchor/record/history helpers (`anc`, `rlz`, `cards`, `inv_doc`, `fam_doc`, `dep_doc`, `hrow`), isolated Git+external-memory seeding (`seed_world`, `seed_s2_world`, `seed_s5_world`, `seed_s6_world`, `seed_s7_world`, `write_s7_verdict`), pipeline config construction (`make_cfg`), and prompt-inspection/reply helpers (`pjson`, `pinputs`, `s1_reply`, `no_inv`, `forbid_llm`, `rec_json`).

## Relationships

Consumed by `mcp/tests/test_curation_pipeline_hardened_e2e_integration.py`. Exercises real `application/curation_pipeline` configuration, Git worktrees, and external memory layouts in disposable temp directories.

## Evidence

- `HardenedWorld`, `FpReplayBackend`, `seed_world`, `make_cfg`, and the scenario world builders (`seed_s2_world`, `seed_s5_world`, `seed_s6_world`, `seed_s7_world`, `write_s7_verdict`) construct isolated temporary Git, external-memory, and coordination environments for the hardened L116-L123 E2E suite. [1]
