# mcp/src/agents_remember/application/curation_pipeline/alignments.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements the deterministic AR closure alignments and handoff record/history sanitizers applied before and during Stage 3 commit without calling an LLM.

## Code Commentary

Delegates directly to AR's canonical rules (`KEEPABLE_FIELDS`, `WRITER_OWNED_FIELDS`, `route_covers`, `invariant_revision_violation`, `Because` TypeAdapter, `parse_patch_target`). Provides `validate_history_because`, `strip_writer_owned_fields` (top-level writer-owned stripping), `sanitize_keep_row`, `sanitize_record_for_store`, `sanitize_new_record_admission_criteria`, and `sanitize_dependent_record` (using `_strip_owned_patch` and `_strip_owned_patch_entry` to strip nested writer-owned keys including `update[].old`/`new` and `anchor["anchor"]`). Implements the closure alignments: `sync_attached_invariant_covers`, `align_kb_revision_kept_rows`, `sync_family_member_routes`, `align_unreanchored_moved_rows`, and `cleanup_superseded_same_file_hunks`. Every deterministic mutation is logged in `ProvenanceLedger.deterministic_alignments`, and `allow_disposition_flip` prevents Stage 3 post-patch alignments from silently bypassing the multi-round disposition-flip ban.

## Relationships

Uses `assembler.py`, `models.knowledge_files.{history,history_writer_checks}`, `application.knowledge_writer.{handoff,record_keep,stands_on_patch}`, and `memory_quality.knowledge_validator.family_routes`. Consumed by `stage2/{knowledge,knowledge_validation,relations,relations_validation}.py` and `stage3/{publish,mqc,rejudge}.py`.

## Evidence

- Deterministic closure alignments synchronize attached covers, `K_B` kept-revision rows, family member routes, unreanchored moved rows, dependent patches, and superseded same-file hunks while respecting flip-ban guards. [1]
