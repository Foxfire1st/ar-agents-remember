# mcp/tests/test_knowledge_index_parse_cache.py

## Governing Overview

[Governing overview](overview.md)

## Purpose

Pins the parse store's reuse, invalidation, fallback and bound, and the batched review-proof reader's equality with the per-proof reads. Ten test functions collect twelve cases: `test_a_corrupt_or_foreign_entry_is_ignored_and_the_document_reparsed` is parameterized over a corrupt payload, a foreign field set and a foreign digest. The store is one `<cache>/parses.store` file with its own `.lock`.

## Code Commentary

- `test_a_one_document_diff_parses_only_the_document_that_changed` builds two trees that differ by one document with one warm store and asserts one hit for the unchanged documents and one miss for the changed one.
- `test_a_changed_blob_and_a_moved_path_both_reparse` covers invalidation by blob and by path.
- `test_a_parser_version_bump_invalidates_every_entry` moves the record-model revision and asserts every document is a miss.
- `test_a_corrupt_or_foreign_entry_is_ignored_and_the_document_reparsed` writes a payload no model class admits and a row of another shape, and asserts both are misses.
- `test_a_store_that_cannot_open_falls_back_to_parsing` makes the store path unusable and asserts the build still answers.
- `test_the_store_evicts_down_to_its_bound` fills a small store and asserts the least recently used entries are gone and the retained bytes are within the bound.
- `test_the_batched_proof_reads_answer_exactly_as_the_per_proof_reads` compares `ReviewedContent.prefetch` and the single-blob reader over the same pairs, including a pair the hint omits.
- `test_an_unknown_record_id_is_no_proof_in_either_reader` and `test_a_missing_blob_is_no_proof_in_either_reader` compare the two readers' refusals.
- `test_the_hint_names_every_proof_the_deriver_asks_for` compares `RevisionStates.review_content_requests` with the pairs the deriver later asks for over a fixture world.

## Relationships

The module is declared in `unit-regression` and in the evidence lifecycle catalog as an exact consumer of the shared settings-guard, Node-lockfile, knowledge-index, review-fact and knowledge-row support rows.

## Boundaries

These are fixture-world assertions. They establish the store's and the batched reader's behavior in those worlds, not a live host run or a production performance measurement.
