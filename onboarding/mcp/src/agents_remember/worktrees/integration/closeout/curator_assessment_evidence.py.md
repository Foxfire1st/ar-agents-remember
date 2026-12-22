# mcp/src/agents_remember/worktrees/integration/closeout/curator_assessment_evidence.py

## Governing Overview

[closeout overview](overview.md)

## Purpose

**The cited evidence bytes' named destination, and the read-back that proves they survived.** One
destination is fixed for an assessment's cited bytes:

```text
<task_root>/notes/reports/evidence/<assessment_id>/<filename>
```

Three properties make that the right home, and each is a measurement rather than a preference: it is
the shipped durable precedent for exactly this property (the curator-coherence authority's own route
onto the coordination task root), it is **outside** the worktree group that terminal cleanup removes,
and the terminal enclosure archive **cannot** hold it — that archive's scanner admits a fixed content
set and refuses an unclassifiable canonical-root file with `terminal-archive-unowned-artifact`.

## Code Commentary

### Logic

Historical reading follows the publisher-recorded evidence-bytes destination edges inside the assessment's own directory. It does not reconstruct a basename from the authored citation: an admitted confined alias can resolve to a different source basename. Hash/confinement checks remain strict. `read_retained_evidence_byte` reuses the path/SHA/size value for retained judgment evidence without adding another evidence store.

`evidence_directory_for` derives the destination from the contract and the assessment identity.
`publish_assessment_evidence_bytes` writes each cited byte there, then **reads every one back before
it returns**: it opens the file by the recorded task-root-relative path and compares the recorded
digest. A failed read-back is a **blocked** terminal state — `AssessmentEvidenceBlockedError` carries
the exact destination, the expected digest and the observed state — and is never repaired by writing a
second copy, never re-homed into the terminal archive, and never reported as published.

`read_back_published_bytes` is the same verification as a standalone read, so a later reader can
re-prove survival without republishing. `AssessmentEvidencePublication.published` holds one
`PublishedEvidenceByte` per citation (pairing the citation, recorded byte fact, and verified measurement), while `AssessmentEvidencePublication.bytes` projects `tuple[AssessmentEvidenceByte, ...]` in citation order so callers read recorded per-byte facts without zipping parallel sequences.

Source citations are resolved at publication time through `resolve_curator_evidence_ref` (`:176`), which confines each cited source to an admitted namespace root; recorded task-root-relative destinations are resolved separately at read-back through `_resolve_recorded` (`:275, 303-313`), which confines the destination under `contract.task_root.resolve()`.

### Conventions

- A published byte is recorded on the assessment as three facts — task-root-relative path, digest and
  size — so `_resolve_recorded` can open it later without guessing.
- `_task_relative` refuses a path that is not task-relative; a byte is never recorded by an absolute
  path or by a path relative to a worktree that cleanup removes.
- Writes go through `atomic_write_bytes`, and `EVIDENCE_DIRECTORY` spells the destination once.

### Invariants And Boundaries

- **The published byte is a copy of the cited bytes, deliberately.** A citation may name a `code:` or
  `memory:` file inside a worktree that terminal cleanup removes, so the only way "the evidence bytes
  survive cleanup" can hold for such a citation is for the surviving tree to hold the bytes. What ties
  the copy to the citation is content: the recorded digest is computed **from the source that was
  read** before the copy is written, so a mismatch is a blocked item rather than a silently different
  file.
- **Survival is proven by reading back, never asserted.** No code path reports a byte published
  without having opened it again by its recorded path.
- **The destination is not a new durable store.** No widened archive, no blob store, no second copy
  and no second authority: this is the same task-root publication the canonical record uses, under the
  same conditions.
- **The record's own digest is not the bytes' read-back.** The assessment's content digest says
  nothing about the cited files, and it is never substituted for reading them.

### Todos

None recorded.


### Newly Written Evidence Path Recording

`publish_assessment_evidence_bytes` tracks newly written assessment evidence files without double-counting unchanged replays.

## Evidence

### Docs References

No Domain Documentation source is configured. The custody and namespace contract is grounded in the repository owners below.

No configured domain source could be checked.

### Repo-Internal References

- The named destination constant (`EVIDENCE_DIRECTORY` at `:63`) and directory derivation (`evidence_directory_for` at `:129`). [1]
- Source citations are confined to admitted namespace roots by `resolve_curator_evidence_ref` at publication (`:176`), while recorded task-root destinations are confined under `contract.task_root` by `_resolve_recorded` at read-back (`:303-313`). [4]

- Publication with the mandatory read-back, and the blocked state a failed read-back produces. [2]

- The standalone read-back a later reader uses to re-prove survival. [3]
- The one terminal-archive admission rule the §6.6 destination is chosen against. [5]

### Cross-Repo References

No separate repository supplies this custody; all admitted namespaces are scoped by the leaf contract.

No cross-repository reference is required.

## KS-R15@v1 Evidence-Byte Destination

**The leaf that created this module.** `KS-R15@v1` §6.6 fixes the destination and the three recorded
facts; §6.7 requires the destination not to become a new durable store; §7.1–§7.3 require findings and
manifests to survive cleanup with survival **verified** rather than assumed; and §7.4 refuses a second
archive.

The two measurements the choice rests on, recorded so a later reader can re-take them rather than
trust them: terminal cleanup removes the entire `worktree_group` folder after move-out
(`worktrees/modules/terminal_group.py`, `remove_terminal_group`), so both destinations this leaf uses are
under `task_root` and outside that removed `worktree_group`; and the terminal archive's scanner admits a fixed
artifact set, so it could not hold these bytes even if they were offered to it.

The following declarations carry the changed boundary.

- Recorded publisher destinations, including admitted aliases, are validated directly. [6]
- The existing path, digest and size custody value is read back. [7]

- `publish_assessment_evidence_bytes` tracks newly published assessment evidence destinations for manifest accounting. [8]
