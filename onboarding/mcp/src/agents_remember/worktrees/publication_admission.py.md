# mcp/src/agents_remember/worktrees/publication_admission.py

## Governing Overview

[Nearest governing route overview](overview.md)

## Purpose

Decide whether one Git merge *is* the publication of a leaf's landing, and hand out the pair that
decision is made against: the recorded position `B` and the integrated landing commit `H`, read from
the authority the integration itself recorded.

## Code Commentary

### The merge rule

`publication_merge_is_admitted` is the whole rule in one place. A merge is admitted when the
repository lands by pull request, when it has exactly two parents, when the second parent is the
integrated landing commit `H` of a leaf this proof already admits on this side, and when the merge's
own tree equals `H`'s tree. The first parent is then `B` by construction rather than by inspection:
the pair test `base == first and integrated == second` is what refuses a merge of the wrong pair, and
it is why a contract whose base cell differs from the recorded authority cannot be used to admit its
own merge. Anything else - a contributor's merge, a squash, a rebase-merge, a merge carrying content
of its own - returns False and falls through to the refusal the proof has always made. [1]

`publication_merge_admitted` reads the merge before judging it: `rev-list --parents` for the parents
and `rev-parse <commit>^{tree}` for both trees. A merge whose parents or trees cannot be read raises
`PublicationMergeUnreadable` rather than returning False, because a merge that could not be read is
refused as an input - it is never admitted, and never condemned either. [2]

### Where `B` and `H` come from

`leaf_authority_range` accepts either a `LandedLeafGeneration` (dispatched via `_generation_authority_range` using `worktrees/series_chain/policy.py::select_authority_source(is_live=...)`) or a live `WorktreeContract`. For a non-live archived generation (`not generation.is_live`), `AuthoritySource.ARCHIVE_ONLY` enforces strict archive-only isolation: authority is read exclusively from that generation's own verified archive (`generation.authority_range(side)`) and never consults the live operation store or live locator; missing `integrate-operation.json` yields `None` (preserving the independent exact-shape pull-request merge rule), while an archived generation lacking verified archive authority raises `CorruptArchiveAuthorityError`. For a live leaf, authority is read from the live journal through the canonical locator, falling through to `_archived_authority_range` when the live enclosure has already been archived; `_archived_authority_range` raises `CorruptArchiveAuthorityError` on unreadable terminal locators or corrupt terminal archives instead of silently returning `None`. [1]

### What a missing authority means

`publication_ranges` collects the pairs of the generations or leaves the proof already admits. `CloseoutQueueError` and `CorruptArchiveAuthorityError` are re-raised before the catch-all loop so corrupt archive linkage always fails closed. For non-corrupt missing authority, a leaf contributes nothing, which is the difference between "no authority" and "a merge no admission explains": the first grants no new admission, the second is the caller's refusal to make. No pair is invented to fill the gap and no second route re-reads the record.

### The workflow gate

`landing_workflow` reads the one value that governs the repository's code and memory pair from that
pair's memory settings. A contract that has a memory worktree reads `system/settings.json` there
(`parse_landing_settings`). A series contract has no memory worktree of its own, so
`_branch_landing_workflow` reads the same file as a Git object at the tip of the series' memory work
branch, with no checkout. A series whose memory repository or work branch is unknown or does not
resolve, whose settings file is absent at that tip, or that is still on markdown settings lands
locally: a missing key means `local`, and this proof never invents a workflow. An unresolved branch
is left to the chain proof to refuse in its own words. A settings file that is present but is not
valid JSON, or that names a workflow this product does not implement, is refused at the parse
exactly as the worktree read refuses it, and never reads as `local`.

The gate above belongs to the rule in this file only. The chain proof separately admits a published
pull-request merge by its exact shape (`_published_landing` in `series_merge_admission.py`), with no
workflow and no authority record, so under `local` this rule admits nothing while that shape check
still recognises a merge that published one recorded landing.

## Evidence

- The two-parent, tree-equal-`H` admission rule and the pair it is judged against. [1]
