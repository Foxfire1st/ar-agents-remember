# mcp/tests/curation_pipeline_repair_fixtures.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Provides shared hermetic temp-world, Git worktree, checkpoint, canonical `memoryReviewState`, scripted backend, isolated candidate-transaction, and isolated Paseo impact fixtures for the review-repair, scoped-repair, publication-atomicity, checkpoint/outcome, and curator-pipeline integration test suites.

## Code Commentary

Registered as a permanent `internal-canonical` `shared-support` artifact in `mcp/tests/evidence-lifecycle.toml` with exact consumers `test_curation_pipeline_checkpoint_and_outcome.py`, `test_curation_pipeline_paseo_revisit.py`, `test_curation_pipeline_publication_atomicity.py`, `test_curation_pipeline_review_repair.py`, `test_curation_pipeline_scoped_repair.py`, `test_curation_pipeline_tx_gates_and_confinement.py`, `test_curation_pipeline_tx_promotion.py`, `test_curator_pipeline_observer_integration.py`, `test_curator_pipeline_r100_edge_integration.py`, and `test_curator_pipeline_r100_integration.py`. Exposes `init_git_repo`, `ScriptedBackend`, `SingleBatchBackend`, `build_leaf_world`, `sample_checkpoint`, `make_review_state` and `write_repair_verdict_fixture` (embedding typed `RepairDirective`s alongside strict `leafId`, `contractPath`, `receiptRequestId`, and `receiptAgentId` identity bindings), `write_mem_state`, `setup_block_auth_world`, `build_paseo_impact_fixture`, `build_full_repair_backend`, `make_repair_receipt_fixture`, and isolated transaction/publication helpers (`TxWorld`, `build_tx_world`, `live_surface`, `make_briefs_hook`, `make_leaf_cfg`, `kic_ok`, `coh_seq`, `patch_bridge`, `entities_doc`, `make_r1_fake_stages_body`, `make_route_index_world`, `run_tx_probe`).

## Relationships

Shared test fixture helper imported by `test_curation_pipeline_{checkpoint_and_outcome,paseo_revisit,publication_atomicity,review_repair,scoped_repair,tx_gates_and_confinement,tx_promotion}.py` and the `test_curator_pipeline_*_integration.py` suites.

## Evidence

- `build_leaf_world`, `sample_checkpoint`, `write_repair_verdict_fixture`, `setup_block_auth_world`, `build_paseo_impact_fixture`, `make_repair_receipt_fixture`, `TxWorld`, `build_tx_world`, `SingleBatchBackend`, `patch_bridge`, and `run_tx_probe` supply hermetic fixtures (including strict verdict/checkpoint identity fields) for review-repair, scoped-repair, publication-atomicity, checkpoint/outcome, isolated transaction/publisher, and Paseo impact tests. [1]
