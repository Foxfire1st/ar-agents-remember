# mcp/src/agents_remember/models/knowledge_files/record_state.py

## Governing Overview

[Governing overview](../overview.md)

## Purpose

Derives a revision's standing from eligible history and its retained content in the selected memory tree.

Standing derivation also folds qualifying closed consolidation passes into the revision standing (`consolidated`), keeping qualifying-keep (`stands` or entry-only) consolidation passes distinct from ordinary review confirmation while requiring exact content/revision alignment.

`RevisionStates.review_content_requests(records)` names every `(tree, record)` pair a standing resolution could consult, so a caller can read those proof blobs in one batch. The hint includes the writing owner's first attempt and each record's own writer; a pair it misses still resolves through the single-blob read, so a resolution's answer never depends on the hint.

## Evidence


- The resolver distinguishes confirmed standing, exact selected-side evidence and ambiguous legacy authorship. [1]
