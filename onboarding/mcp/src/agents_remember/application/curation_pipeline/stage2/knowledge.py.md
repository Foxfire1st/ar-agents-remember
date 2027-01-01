# mcp/src/agents_remember/application/curation_pipeline/stage2/knowledge.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Entry point for Stage 2 (`run_stage2`), running dual-bound Stage 2A triage of touched/stale invariants, same-file live invariant candidates, and unexplained hunks/files with inline typed AR validation (`validate_invariant_reply`, `_validate_unexplained`) and opaque handle binding (`LocalHandleAllocator`), then delegating to Stage 2B (`stage2/relations.run_stage2b`).

## Code Commentary

`run_stage2` takes `Stage2Inputs` and runs `_run_invariants` (merging duplicate `stale_invariant` + `touched_invariant` rows per `INV-*` via `candidate_briefs.merge_invariant_source_rows`, resolving clamped hunk diffs via `bundle_gate.resolve_invariant_hunk_diffs`, and recording `owned_entry_ids_by_inv` and `required_cover_ids_by_inv` on `Stage2Result` in 1:1 parity with `knowledge_gate.predicates.required_covers`), `_run_same_file` (loading same-file live invariants via `candidate_briefs.load_same_file_live_invariants` and merging `owned_map` into `Stage2Result.owned_entry_ids_by_inv`), and `_run_unexplained` (routing diff resolution through `bundle_gate.resolve_stage2_hunk_diff` and stripping clamped `diffText` from prompt `facts` so quote verification stays hunk-scoped on full `stage0.file_diffs`) via shared `exec_stage2_batch` (`batching.execute_batched_items`, enforcing exact `client.max_items_per_batch` without multiplier inflation and recording rendered candidate brief telemetry via `candidate_briefs.record_brief_telemetry`), binding opaque local handles through `LocalHandleAllocator` in `_emit2a` before invoking `run_stage2b`. `validate_invariant_reply` validates non-`None` `covers` and `withdraw_entry_ids` via typed shape checks, rejects model-supplied `remove` keys via `dependent_removal.check_forbidden_record_removes`, and enforces `check_non_changed_invariant_edits` and `check_required_covers`. Quote grounding via `batching.validate_quote_grounding` (per-file hunk-bounded normalized diff lines for `diff_quote` and token-bounded whitespace-normalized single-line phrases or consecutive lines for `record_quote`) applies to `changed`/`extended` touched-invariant (`prepare_invariant_payload` via `_grounded`) and same-file (`validate_invariant_reply(..., check_quotes=True)`) claims, and `_attach_entries_grounded` checks every target path against the hunk path plus per-invariant quote grounding (reading `_raw_diff` when present) for unexplained `attach` decisions inside `_run_unexplained`, downgrading ungrounded claims while incrementing `quote_downgrades` and `unexplained_attach_downgrades`. `_validate_unexplained` rejects `entries`/`records` on `no_invariant` (`stray_payload_on_no_invariant`) and forbids `remove` keys on records via `check_forbidden_record_removes`, while `_run_unexplained` downgrades ungrounded `attach` replies to `no_invariant` across grouped `identicalGroupId` subjects (`_group_row_subjects`), resolves canonical `hunk:`/`file:` subjects (`_canonical_unexp_row_subject`), drops stray self-subject history rows on `attach`, and normalizes unchanged `keep` fields via `_norm_keep`.

## Relationships

Uses `stage2/dtos.py`, `stage2/closure.py`, `stage2/candidate_briefs.py`, `stage2/relations.py`, `draft.py`, `batching.py`, `prompts.py`, `config.py`, and `stage0/prep.py`. Consumed by `orchestrator.py`, `post_mqc_checkpoint.py`, `stage2/relations.py`, and `stage3/rejudge.py`.

## Evidence

- `Stage2Result`, `Stage2Inputs`, `prepare_invariant_payload`, `validate_invariant_reply`, `_run_invariants`, `_run_same_file`, and `run_stage2` merge duplicate `stale_invariant` + `touched_invariant` rows (`merge_invariant_source_rows`), resolve clamped invariant diffs via `bundle_gate.resolve_invariant_hunk_diffs`, run typed quote-grounded Stage 2A triage (persisting `owned_entry_ids_by_inv` and `required_cover_ids_by_inv` on `Stage2Result`), and hand off to `run_stage2b`. [1]

- `_validate_unexplained`, `_attach_entries_grounded`, and `_run_unexplained` (using `candidate_briefs.load_same_file_live_invariants` and `bundle_gate.resolve_stage2_hunk_diff`) strip clamped `diffText` from prompt facts, verify per-target path and hunk-scoped full-diff quote grounding on `attach`, downgrade ungrounded attaches across grouped subjects, and handle `file:`/`hunk:` subjects canonically. [2]
