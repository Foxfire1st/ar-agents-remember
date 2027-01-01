# mcp/tests/test_curation_pipeline_publication_atomicity.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Failure-injection unit regression suite verifying single-buffer scratch promotion, non-regular Git mode refusal, peer-preserving exchange reversal, `EIO` unresolved-path reporting, write-boundary quality-pair CAS rollback, `openQuestions` SIGTERM-shielded flush and CAS compensation, isolated rollback cascades, and atomic card-pair deletion rollback.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer in `mcp/tests/evidence-lifecycle.toml`. Exercises fresh-interpreter import cleanliness across the extracted helper modules, single-read promotion and symlink fallback, `EBADF`-free read failure and two-writer `peer2` exchange preservation, write-boundary `ChecklistWriteReceipt` CAS rollback including post-replace `_fsync_directory` `EIO` injection, leaf-symlink `O_NOFOLLOW` refusal in `write_curator_checklist`, and the KS-R16 two-file `reports/` directory invariant (asserting `quality_pair_lock` places its `.lock` sibling in the parent directory rather than inside `reports/`), `openQuestions` post-commit digest-capture `EIO` compensation, `pre_sha=None` fail-closed drift, uncertified-port `PartialExternalEffects` receipts, `errno.EIO` unresolved-path reporting in rollback and post-exchange verification, isolated rollback cascades with early route-index flagging, and `delete_card_pair` partial-unlink / SIGTERM rollback.

## Relationships

Tests `application/curation_pipeline/{apply,publication_fs,publication_gates,publisher,worktree_tx}.py`, `application/knowledge_writer/open_questions.py`, and `memory_quality/curator_checklist.py`.

## Evidence

- Publication atomicity tests verify single-buffer promotion, non-regular mode abort, drift rollback, `EBADF`-free read failure, `peer2`-preserving exchange reversal, isolated rollback cascades, and `EIO` unresolved-path reporting. [1]
- Quality-pair, `openQuestions`, and card-delete tests verify write-boundary CAS rollback (including post-replace fsync `EIO` and leaf-symlink refusal), SIGTERM-shielded `openQuestions` compensation and `PartialExternalEffects`, and atomic `delete_card_pair` rollback. [2]
