# mcp/tests/test_series_leaf_generations.py

## Governing Overview

[mcp/tests overview](overview.md)

## Purpose

End-to-end real-Git and real-archive regression tests for multi-generation leaf chain reconstruction across `checkpoint=False`, `checkpoint=True` with straddling memory cutoff, 3-generation sync logs, interleaved leaves, `> 64` hops, intermediate `worktree_abandon` traversal, State A/B/C/missing locators, off-tip/split-brain/missing-OID handling, and pull-request `ArchiveOnly` isolation.

## Code Commentary

### Logic

- `MultiGenerationLeafChainTests` builds real Git repositories and SHA-256 terminal archives through `series_leaf_generations_test_support.py` to test two-leaf reopen (`checkpoint=False`) with foreign-commit refusal, single-leaf reopen (`checkpoint=True`) with straddling memory cutoff, three-generation sync logs, interleaved leaves and `> 64` predecessor hops, `Landed -> Abandoned -> Landed` traversal vs abandoned master rows, locator States A/B/C/missing, off-tip rewound exclusion vs split-brain/missing-OID refusal, and `pull-request` `ArchiveOnly` isolation with missing/corrupt archive journal handling.

## Evidence

- Multi-generation leaf chain tests verify real-Git reconstruction, checkpoint cutoffs, over-64-hop chains, off-tip/split-brain/missing-OID rules, and pull-request ArchiveOnly isolation. [1]
