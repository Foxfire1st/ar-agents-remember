# mcp/tests/curation_pipeline_repair_fixtures.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Provides shared hermetic temp-world, Git worktree, checkpoint, canonical `memoryReviewState`, scripted backend, and isolated Paseo impact fixtures for the L5 review-repair and scoped-repair test suites.

## Code Commentary

Registered as a permanent `internal-canonical` `shared-support` artifact in `mcp/tests/evidence-lifecycle.toml` with exact consumers `test_curation_pipeline_review_repair.py` and `test_curation_pipeline_scoped_repair.py`. Exposes `init_git_repo`, `ScriptedBackend`, `build_leaf_world`, `sample_checkpoint`, `make_review_state`, `write_mem_state`, `setup_block_auth_world`, `build_paseo_impact_fixture`, `write_repair_verdict_fixture`, `build_full_repair_backend`, and `make_repair_receipt_fixture`.

## Relationships

Shared test fixture helper imported by `test_curation_pipeline_review_repair.py` and `test_curation_pipeline_scoped_repair.py`.

## Evidence


- `build_leaf_world`, `sample_checkpoint`, `setup_block_auth_world`, `build_paseo_impact_fixture`, and `make_repair_receipt_fixture` supply hermetic fixtures for review-repair, scoped-repair, and isolated Paseo impact tests. [1]
