# mcp/src/agents_remember/application/curation_pipeline/stage3/coherence_truth.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Computes deterministic, read-only, zero-regex Git-diff ground-truth facts for Stage 3 coherence candidates and detects model rationale or `evidenceRef` contradictions against on-disk and Git-diff reality.

## Code Commentary

`collect_coherence_truth` inspects both `code_root` and `memory_root` via `_git_name_status` (`git diff --name-status -z --no-renames <ref>` plus `git ls-files --others --exclude-standard -z`, aborting fail-closed with `StopReason.SCHEMA_OR_REGISTRY_DRIFT` on any Git error) and builds a `(sourceFile, onboardingFile) -> CoherenceCandidateTruth` map carrying classification-aware entity backing-source truth via `parse_entity_census_rows` (`is_entity_row`, `entity_row_present`, `entity_backing_sources`, `existing_backing_sources`, `missing_backing_sources`, `changed_backing_sources`), exact route-overview `changed_route_sources` (`_route_changed_sources`), `fallback_evidence_changed` distinguishing card deletion from prose edits, and bare-hunk changed-lines-only line-bounded `source_diff_excerpt` (`_bare_hunk_header`, `_extract_changed_diff_lines`, `_bound_diff_excerpt`, `_fit_diff_stream`, 1,600-char cap). `_source_exists_and_status` resolves file, directory route, and repository-root `.` existence into `SourceStatus`. When both a source file and its onboarding card were deleted, `_candidate_fallback_ref` probes ancestor `overview.md`, `onboarding/overview.md`, the layout marker, and `task:<task_doc_rel>` through `resolve_curator_evidence_ref` to attach a valid `fallback_evidence_ref`. `detect_coherence_truth_contradictions` checks model rationales via `_first_unnegated_claim` (guarded by `_NEGATION_PREFIXES`) and emits typed `ValidationProblem`s for `coherence_sidecar_only_contradiction` (claiming sidecar-only or no prose change when Git diff proves `.md` changed), `coherence_deleted_card_contradiction`, and `coherence_deleted_evidence_ref` (citing a deleted source or card).

## Relationships

Consumed exclusively by `stage3/coherence.py`. Validates fallback evidence references through `worktrees/integration/closeout/curator_coherence_paths.py::resolve_curator_evidence_ref` and emits `models/curation_pipeline/contracts.py::ValidationProblem` instances. Performs zero disk writes and zero regex calls.

## Evidence

- `CoherenceTruthContext`, `CoherenceCandidateTruth`, and `collect_coherence_truth` compute Git diff and untracked status across code and memory roots, entity backing-source truth via `parse_entity_census_rows`, exact route `changed_route_sources`, `fallback_evidence_changed`, bare-hunk changed-lines-only line-bounded `source_diff_excerpt`, and `fallback_evidence_ref` when both source and card are deleted. [1]

- `_git_name_status` fails closed (`SCHEMA_OR_REGISTRY_DRIFT`) on Git diff or `ls-files` errors, and `_candidate_fallback_ref` probes canonical overview, layout-marker, and task refs via `resolve_curator_evidence_ref`. [2]

- `_first_unnegated_claim` and `detect_coherence_truth_contradictions` emit typed `ValidationProblem`s when rationale contradicts prose or card-existence facts or cites a deleted source or card as `evidenceRef`. [3]
