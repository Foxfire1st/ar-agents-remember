# mcp/src/agents_remember/application/verification_impact/_triggers.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Per-claim trigger evaluators covering formal staleness triggers 1–4 and 6 (`code_or_anchor_changed`, `guarantee_revised`, `assumption_changed`, `formal_source_changed`, and `toolchain_changed`).

## Code Commentary

Defines `ClaimEval`, `ImpactInputs`, `CodeBlobLookupError`, and four evaluator functions shared by both graph adapters:
- `eval_code_and_anchors`: detects changed files matching `codeScope` or guarantee realization/proof anchors as well as removed `codeScope` or anchor edges between base and candidate.
- `eval_guarantee`: emits `incomplete` for missing target guarantees, flags retired targets, target-revision mismatches, or base-to-candidate guarantee content/requirement changes.
- `eval_assumptions`: detects retired/withdrawn/superseded assumption statuses, disputed/withdrawn/superseded current assessment stances, revised or removed assumptions, and changed linked code paths or linked records — firing even when `.bend` still checks.
- `eval_package_sources_and_toolchain`: verifies raw `knowledge/formal-sources/**` digests, computed `formal_source_closure_sha256` against `latestRun.sourceClosureSha256`, `latestRun.outcome`/`negativeControlPassed`, `checkedDeclarations` digest agreement, and packaged manifest `resolutionId`.

## Relationships

- Orchestrated by `application/verification_impact/engine.py::analyze_formal_impact` alongside upstream BFS propagation (trigger 5) and `_exceptions.py`.

## Evidence

- Evaluates changed codeScope/anchor files and removed base-to-candidate code or anchor edges. [1]
- Evaluates missing, retired, revision-mismatched, or revised covered guarantees. [2]
- Evaluates assumption status, current stance, revision deltas, removals, and linked code/record changes even when .bend still checks. [3]
- Verifies formal source bytes, sourceClosureSha256, latestRun outcome/negativeControlPassed, declarationDigest, and toolchain resolutionId. [4]
