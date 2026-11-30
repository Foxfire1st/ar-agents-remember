# mcp/src/agents_remember/memory/reviewed_content.py

## Governing Overview

[Governing overview](overview.md)

## Purpose

Matches a retained record revision to an immutable reviewed tree by stable record ID and semantic content. A build that knows the proofs it will need names them up front; one `ReviewedContent` lists each reviewed tree once and reads every named proof blob in one `git cat-file --batch` exchange instead of one process per proof.

## Code Commentary

`ReviewedContent` verifies each named tree with one `cat-file --batch-check`, lists its canonical record locations with one `ls-tree`, and restores each named blob's record identity, revision and content digest. `prefetch` fills its cache from the caller's `(tree, record)` requests; a proof the caller did not name still resolves through the single-blob read, so an answer never depends on the hint.

The answers are the single-blob reader's answers. A blob the repository no longer holds is no proof, a blob that does not parse as a record of its directory is no proof, and a record whose ID differs is skipped; the observed `(revision, digest)` set must equal exactly the requested pair. A batch failure falls back to the lazy single-blob reads.

## Evidence

- The matcher resolves an exact record revision and content digest independently of its filename. [1]
