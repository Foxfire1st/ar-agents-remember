# mcp/tests/test_repository_certification_profiles.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Exercises portable repository-owned Gate 1–4 profiles using distinct fixture languages and adapters. It checks digest invalidation, preservation of earlier gate identities after a later edit, explicit not-applicable gates, confined selector/decoder outputs, refusal of unreasoned targeted expansion and invalid-graph rejection before compilation. It also checks that the shipped profile's selector configuration digest equals its ownership authority's and that the targeted selection omits full-tree layering while the full selection keeps it. The predecessor teardown-prerequisite case was removed with the old orchestration; it is not part of this module's retained test population.

> Retained earlier card wording; superseded by the current account above:
> refusal of unreasoned targeted expansion, passing teardown prerequisites and invalid-graph rejection before compilation.
 These are fixture protocol checks, not installed-vendor smoke evidence.

## Code Commentary

### Logic

The current evidence boundary is the source-listed behavior below. Earlier coverage claims in
history describe prior populations and must not be used to recreate removed tests or claim they
still run. The retained behavior and its fixture limits, described above, govern this card.

### Conventions

The table lists retained test definitions, not collected parametrized or subtest counts.
Inspect the cited setup and collaborators before treating a focused result as end-to-end evidence.

### Invariants And Boundaries

Preserve exact refusal, identity, and cleanup assertions rather than adding overlapping helper
cases. Coverage percentages are diagnostic and production CRAP 20 prompts review; neither implies
an obligation to restore removed cases. Full suites and whole-candidate review remain master-end
work. This source inspection does not claim a newly executed test or acceptance result.

### Todos

No additional implementation scope is opened by this memory reconciliation.

## Evidence

### Docs References

The repository has no configured Domain Documentation source. These claims concern its own test
fixtures and assertions, so the exact retained source is the direct evidence.

No external domain claim is required.

### Repo-Internal References

Each current definition below can be inspected in the exact source file. Historical references
to removed methods are superseded by this current inventory.

- Two language distinct repositories compile the same four gate protocol [1]
- Profile edit changes profile and plan identity [2]
- Later gate edit retains earlier gate plan identities [3]
- Explicit not applicable gate remains typed and visible [4]
- Distinct fixture adapters and decoders complete the declared protocol [5]
- Result decoder refuses a symlink escape [6]
- Repository profile selector refuses an unadmitted absolute output [7]
- Selector result refuses unreasoned output and targeted full expansion [8]
- Invalid graphs refuse before plan compilation [10]

- The shipped profile's selector configuration digest equals the ownership authority's computed digest. [13]
- The targeted selection omits full-tree layering while the full selection keeps it in Gate 1. [14]


### Cross-Repo References

This card establishes test behavior, not a separate cross-repository protocol or live installation.

No external evidence is needed for these assertions.
