# mcp/tests/test_curation_pipeline_stage0_sidecar_and_family.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit and real-writer E2E test suite proving Stage 0 symlink confinement and Git `-z`/`--literal-pathspecs` path safety, nested `onboarding/onboarding/...` card/sidecar keying, Stage 2/3 confined strict onboarding sidecar JSON loading, and `familyCatalog` `baseMembers` exactness with `A -> AB -> A` and `∅ -> B -> ∅` family replacement cycles.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, `fixtures/repository_profiles/node/package-lock.json`, and `writer_worklist_test_support.py` in `mcp/tests/evidence-lifecycle.toml`. Verifies untracked symlink confinement, Git-quoted/glob pathspecs, and staged `git rm` + recreated-file diffs; nested `onboarding/onboarding/...` sidecar/Pass-2 bad-card keying with symlink-safe `inspect_confined_lstat` and newly planned cards; Stage 2 and Stage 3 sidecar confinement, whitespace-aliasing rejection ahead of `onboarding/` lookup, and malformed/non-object/bad-UTF-8 JSON aborts; and `set(base_members) != set(record.members)` `baseMembers` emission, `extra_family_examined` rejection on replacement `fields.members`, and end-to-end `write_knowledge` + `evaluate_leaf_gate` `∅ -> B -> ∅` and non-empty `A -> AB -> A` transient cycles plus `_base_family_is_empty` delimiter prefix isolation.

## Relationships

Tests `application/curation_pipeline/{bundle_gate,prompts}.py`, `stage0/prep.py`, `stage1/{cards,renderer,targets}.py`, `stage2/{candidate_briefs,family_history,relations}.py`, `stage3/{publish,rejudge,rejudge_context}.py`, `application/knowledge_curation_bundle/builder.py`, and `application/knowledge_writer/family_rows.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 0, sidecar, and family tests prove symlink-confined Git `-z`/`--literal-pathspecs` diffing and recreated-file overlap, nested `onboarding/onboarding/...` keying, Stage 2/3 confined strict sidecar JSON loading, and exact `baseMembers`/replacement-membership/`∅ -> B -> ∅`/`A -> AB -> A` family writer-gate parity and delimiter prefix isolation. [1]
