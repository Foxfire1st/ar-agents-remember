# mcp/tests/test_sprint_archive_phases.py

## Governing Overview

[mcp/tests/overview.md](overview.md)

## Purpose

Sprint archive phases: first-phase rollback, hook-failure retry, repeat rules.

## Code Commentary

MIK-R82 rule 1: a failure before the moves end restores every folder and removes the record; a hook failure after the moves keeps the archive with per-folder deleted and failed lists; repeating the same request retries only the remaining cleanup, and a changed request is refused.


Refusal cases assert the typed task-document refusal through `task_doc_refusal_test_support.refused` and `refusal_message` (code `task-doc-refused`), following DEP-L5's answered-refusal boundary.

## Evidence


- Phase rollback, hook-failure retention with retry, and repeat comparison are pinned. [1]
