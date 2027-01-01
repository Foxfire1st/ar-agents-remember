# mcp/tests/test_curation_pipeline_core.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit and integration regression suite proving the 4-stage context-aware guided curation core (`prompts`, `batching`, `draft`, `stage2/dtos`, `stage2/closure`, `stage2/candidate_briefs`, `ar_bridge`, `stage0/prep`, `orchestrator`) against scripted backends and real temporary AR git worktrees.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer on `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers AR-literal prompt vocabularies, cross-root byte-identical prompt determinism (preserving verbatim `diffs`/`source_diffs`), and KV-cache static prefix stability across batches (`_assert_kv_cache_static_prefixes`); dual-bound batch packing with output capping and omitted-ID single-item re-ask; hunk-bounded normalized diff-line and token-bounded record-phrase quote grounding; provider `reasoning`/`reasoning_content` telemetry-only isolation from handoff and checkpoint outputs (`_assert_provider_reasoning_telemetry_only`); `draft.HandoffDraft` + `stage2/dtos.LocalHandleAllocator` (`StoredId`, `ProposalRef`, `EvidenceRef`), bounded `<= 24k` `build_invariant_candidate_briefs`, and scoped `remove_history_subjects` authorization (`_assert_scoped_remove_history_authorization`); deterministic `stage2/closure` alignments (`keep`, covers, family routes, dependent sanitization, and superseded hunk cleanup); structured MQC extraction without Markdown table scraping; Stage 0 registry-kind verification, shared-prefix sizing, and Python/TS/JS test scanners; edge helpers including `merge_strip_roots`; end-to-end 4-stage orchestrator execution (with stubbed bridge, flushing `run_provenance.json` and `llm_calls.jsonl` on completion) and backend close plus `run_provenance.json` flushing on `HarnessAbort` (`unmapped_worklist_kind`; separate `write_strict_handoff` `OSError` call-log+provenance flush is tested in `test_curation_pipeline_scoped_repair.py`); monkeypatched `InProcessARBridge` write/coherence/`citation_fix` delegation; and direct `build_for_request` bundle parity with dry-run `converted_citation_fix`. Stage-specific suites live in sibling `test_curation_pipeline_{regressions,stage1_*,stage2*,stage3_*,writer_parity}.py` modules.

## Relationships

Tests `application/curation_pipeline/{prompts,batching,draft,ar_bridge,config,orchestrator}.py`, `stage0/prep.py`, `stage1/{cards,renderer}.py`, `stage2/{candidate_briefs,closure,dtos,knowledge,relations}.py`, and `stage3/mqc.py` using shared fixtures from `curation_pipeline_test_support.py`.

## Evidence

- End-to-end stubbed-bridge orchestrator, monkeypatched `InProcessARBridge` write/coherence/`citation_fix` delegation, and direct `build_for_request` bundle parity / dry-run `converted_citation_fix` tests prove 4-stage execution (with call-log and provenance flushing on completion), backend close plus `run_provenance.json` flushing on `HarnessAbort`, and Stage 0–2 collector parity on a temporary git fixture. [1]


- Core unit tests prove AR-literal prompt vocabularies, determinism and KV-cache static prefixes, dual-bound batch packing and omitted-id re-ask, quote grounding, provider reasoning telemetry-only isolation, `draft`/`LocalHandleAllocator` scoped `remove_history_subjects` authorization and `<= 24k` brief bounds, deterministic `stage2/closure` alignments, structured MQC extraction, and Stage 0 registry/shared-prefix/test scanners. [2]
