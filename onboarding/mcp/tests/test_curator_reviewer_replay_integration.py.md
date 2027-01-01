# mcp/tests/test_curator_reviewer_replay_integration.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

End-to-end integration replay suite exercising multi-round Curator-Reviewer workflows against real Git code and memory worktrees, canonical `task_doc` review transitions (`begin_task_review` / `record_task_review`), `cli/pipeline/{intake,repair,delivery_handoff,curate_outcome}`, `repair/scoped_repair.py::run_scoped_review_repair`, and live MCP `card_authoring`, `memory_quality_check`, `curator_coherence`, and `knowledge_integrity_check` gates.

## Code Commentary

Registered in `integration` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer on `_user_settings_guard.py`, `curation_pipeline_repair_fixtures.py`, `curator_reviewer_replay_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Shared replay fixtures and `_RoutingReplayBackend` live in `mcp/tests/curator_reviewer_replay_support.py` to keep both modules below the 1,200-line file-size hard limit. Covers four end-to-end multi-round replay scenarios:

- `test_replay_mixed_directive_multi_round_to_pass`: Replays Round-1 candidate publication followed by a canonical Round-1 `BLOCK` carrying mixed `edit_card` + `revise_note` directives (including high-numbered reference `[27]`), pure note-only revision, sibling card edit, and `ROW-*` history update; proves Round-2 restores `shared_prefix` (`sharedPrefixUsed: true`), avoids synthesizing `required_stale_refs` for `revise_note`, protects non-note fields on disk via `card_authoring.protected_note_refs` and `revise_reference_note`, publishes cleanly, and reaches Round-2 `PASS`.
- `test_replay_last_configured_round_block_not_refused_by_pipeline`: Replays a canonical Reviewer `BLOCK` on the last configured loop round (`round == limit`) and proves `cli/pipeline/repair.py::verify_memory_block_trigger` admits the repair without `review-budget-exhausted`, leaving round-budget authority to `worktrees/review_history.py`.
- `test_replay_single_card_failure_preserves_siblings_and_honest_handoff`: Replays single-card `card_authoring` refusal and malformed reply on a 3-card batch, proving at most 1 non-duplicate mechanical re-ask (zero bit-identical retries), surviving healthy sibling card edits, and honest Manager/Reviewer failure notices carrying concrete stage, item/MCP detail, `survivingWork`, execution round, and `reviewRound` without synthetic exhaustion prose.
- `test_replay_noop_directive_and_pure_note_only_immutability`: Replays an already-satisfied no-op directive without `REPAIR_NO_PROGRESS` abort and proves `card_authoring.revise_reference_note` enforces non-note immutability on disk.

## Relationships

Tests `application/curation_pipeline/{apply,config,draft,orchestrator,post_mqc_checkpoint,prompts,publisher,worktree_tx}.py`, `repair/scoped_repair.py`, `stage1/{cards,renderer}.py`, `stage3/{coherence,mqc,publish}.py`, `cli/pipeline/{curate_outcome,delivery_handoff,delivery_ledger,intake,repair}.py`, and `memory/conversion/card_authoring.py` using `curation_pipeline_repair_fixtures.py` and `curator_reviewer_replay_support.py`.

## Evidence

- Replays mixed `edit_card` + `revise_note` (including high-numbered ref 27), pure note-only revision, sibling card edit, `ROW-*` history update, Round-2 `shared_prefix` restoration, and Round-2 `PASS` acknowledgement on real Git worktrees and live MCP gates. [1]
- Proves `cli/pipeline/repair.py` admits a canonical Reviewer `BLOCK` on the last configured loop round without `review-budget-exhausted` while `review_history.py` retains round-budget authority. [2]
- Proves single-card `card_authoring` refusal / malformed reply triggers at most one non-duplicate mechanical re-ask, preserves healthy sibling cards, and emits honest Manager/Reviewer failure notices with concrete stage, MCP detail, `survivingWork`, and `reviewRound`. [3]
- Proves already-satisfied no-op directives complete without `REPAIR_NO_PROGRESS` abort and `card_authoring.revise_reference_note` enforces pure note-only non-note immutability on disk. [4]
