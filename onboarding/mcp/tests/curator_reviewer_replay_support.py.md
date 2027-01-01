# mcp/tests/curator_reviewer_replay_support.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Shared test support providing real-Git leaf worktrees, canonical `task_doc` review transitions, hosted/detached seat receipts, and deterministic `_RoutingReplayBackend` fixtures for Curator-Reviewer multi-round replay integration tests.

## Code Commentary

Extracted from `mcp/tests/test_curator_reviewer_replay_integration.py` to keep both modules well below the 1,200-line file-size hard limit and registered as a permanent `shared-support` artifact in `mcp/tests/evidence-lifecycle.toml`. `_build_replay_world` seeds code and external memory repositories, card sidecars (`_seed_owners_and_note_cards`), task topology documents (`_seed_topology_docs`), and role-launch receipts (`_seed_seat_receipts`), while `_run_round1_real_gates`, `_record_memory_review`, `_wake_curator_from_reviewer`, and `_coherence_reply_for_prompt` drive multi-round Curator-Reviewer handoffs against real MQC, coherence, and scoped-repair boundaries.

## Relationships

Consumed exclusively by `mcp/tests/test_curator_reviewer_replay_integration.py` (declared in `mcp/tests/evidence-lifecycle.toml`); drives `application/curation_pipeline/*` and `cli/pipeline/*`.

## Evidence

- `_RoutingReplayBackend`, `_ReplayWorld`, `_build_replay_world`, `_run_round1_real_gates`, `_record_memory_review`, and `_wake_curator_from_reviewer` provide deterministic multi-round replay fixtures over real Git worktrees and canonical review transitions. [1]
