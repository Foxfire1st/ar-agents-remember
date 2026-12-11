# mcp/src/agents_remember/application/curation_pipeline/prompts.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Builds model-agnostic structured prompts for Phases 0–5 from AR's shipped curator skill texts (`PINNED_SKILL_FILES`) and computes `templateSha256`.

## Code Commentary

`resolve_pinned_skill_root` locates the shipped `l-01-agent-lifecycles` skill corpus (or caller-pinned override), `load_verbatim_skill_docs` reads the four pinned curator reference docs verbatim into `build_static_system_prompt`, and `compute_template_sha256` hashes the corpus for `run_provenance.json`. Phase prompt builders cover Phase 1 cards, Phase 2a unexplained hunks, Phase 2b same-file/invariant/hunk-map/proof-map/sidecar-map/synthesis prompts (wiring `realization_entries`, `verified_tests`, and `shared_has_verified_tests`), Phase 2c/2d/2e, Phase 3 dependents (requiring `fields.confirmed.task`), Phase 4/5 repair patches, and Phase 5 coherence judgments.

## Relationships

Uses `config.PINNED_SKILL_FILES` and `prompt_requests`. Called by `orchestrator.py` and `phases/*`.

## Evidence

- `build_static_system_prompt`, `resolve_pinned_skill_root`, and `compute_template_sha256` load and fingerprint the pinned curator skill corpus. [1]
- Structured phase prompt builders render diffs, verified tests, and AR schema rules for Phases 1–5 including Step 3C map-reduce prompts. [2]
