# mcp/src/agents_remember/application/verification_impact/_exceptions.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Verifies `FormalException` scope, assumption-revision, and target-revision bindings against the candidate snapshot so drifted exceptions automatically revert to `stale`.

## Code Commentary

`eval_exception_binding()` inspects live candidate claims carrying a `FormalException` and checks three bindings in order: `_check_exception_target` (target exists, is live, and matches `boundTargetRevision`), `_check_exception_assumptions` (assumption key sets and revisions match `boundAssumptionRevisions`, emitting `incomplete` if an assumption is missing), and `_check_exception_code_blobs` (normalized `codeScope` paths and Git blobs match `boundCodeScopeBlobs`, emitting `incomplete` if no code tree was supplied or blob lookup raises `CodeBlobLookupError`). Valid bindings set `exception_valid = True` (surfacing as `"exception"`, never `"verified"`); any drift sets `exception_valid = False` with `exception_reason`.

## Relationships

- Called by `application/verification_impact/engine.py::analyze_formal_impact` before `_finalize_claim`.
- Works identically over both `TreeFormalGraphView` and `SqliteFormalGraphView`.

## Evidence

- Checks boundTargetRevision and live status of the covered guarantee against the candidate snapshot. [1]
- Checks boundAssumptionRevisions and emits explicit incomplete diagnostics when an assumption is missing. [2]
- Checks boundCodeScopeBlobs against candidate code blobs and marks drifted exceptions invalid via eval_exception_binding. [3]
