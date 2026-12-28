# mcp/src/agents_remember/application/knowledge_currentness/state.py

## Governing Overview

[application route overview](../overview.md)

## Current source contract evidence


- Current candidate source supports the operative account; historical sections grant no current tool or execution acceptance. [12]


## Purpose

**The one state function of (code tree, memory tree) (MIK-R03 rules 2 to 4).** `invariant_currentness`
takes the code tree the caller resolved (or `None`) and the memory tree as its derived MIK-R23 index, which
every read is served from. `knowledge_read` and the published-intent block call it today; the reviewer
(MIK-R25) will call it once per side, and the path-based reader (MIK-R29) at its selected commit.

## Code Commentary

### Logic

- **Rule 2, the invariant state.** `invariant_state` applies the first rule that holds:
  1. `stale` if any entry, realization or proof, is stale;
  2. otherwise `unverifiable` if any entry is unverifiable;
  3. otherwise `unrealized` if no entry is a realization (proofs do not count here);
  4. otherwise `current`.
- **Stale proofs (carried L28 ruling 1a).** Proofs are observed exactly like realizations
  (`knowledge.proofs` beside `knowledge.realizations`), so a proof whose test changed or disappeared makes
  its invariant `stale`, even when the realization is current, and a proof-only invariant with a stale
  proof is `stale`, not `unrealized`.
- `invariant_currentness(code_tree, index, invariants, families)` accepts a `CodeTree`, an already-opened `OpenedCodeTree` (reusing the caller's single open per read), or `None`, expands each
  named family to its members (a family header counts its stale members, so every member is evaluated
  whether or not the read named it), and observes every entry of every wanted invariant. An ID the index
  does not hold as a record of the right kind is left out rather than guessed at (`_is_record`).
- **Rule 3, the wire shape.** `Currentness.to_document` gives `codeTree`, `counts` by state
  (`INVARIANT_STATES` order), `invariants[]` each `{id, state, entries[]}` listing every observed entry, including
  current ones; `InvariantCurrentness.differing` separately selects the non-current action subset, `families[]` each `{id, members, staleMembers, stale[]}`, and
  `unverifiableReason` when the whole read cannot be observed.
- **Compact entries (review N4, 19:13:41).** When a read-wide `unverifiableReason` is set (for example no
  tree), each observed entry is rendered as `{id, kind, path, state}` only, because the one reason already
  explains all of them.

### Conventions

- "Differing" entries include `unverifiable` ones: the block lists every entry that is not current, each
  with its state and reason.

### Invariants And Boundaries

- **Stale takes precedence over every other state**, and a stale invariant is never presented as current.
- **Internal visibility is preserved (D9).** This state module never edits the rich internal read
  payload. The mounted `knowledge_read` projects records to text ID, kind, computed state and location;
  statements and relationship prose are opened from files, not carried in the tool answer.
- **Reads only.** Nothing is written or re-anchored.

### Todos

- None recorded.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The design authority is the requirement packet `MIK-R03@v2` of task
`260928_maintained-invariant-knowledge` (with the architect rulings in the task's leaf document
`03_stale-invariants-flagged-at-read-time.json`) and the coordination-root note Doc14
(`notes/ar-intent-reviewer-and-beyond/Doc14-text-canonical-knowledge-layout.md`); they live outside the
code and memory repositories, so they are named here and not cited as rows.

No configured live documentation source was available for this pass.

### Repo-Internal References

- The one function, its consumers, the rule-2 order and the visibility rule. [1]
- The state vocabulary in count order. [2]
- Rule 2: stale, then unverifiable, then unrealized (proofs do not count), then current. [3]


- One invariant's complete observed entry list, compact when a read-wide reason explains it; `differing` remains the non-current subset. [4]


- The family header with its stale members. [5]
- The block, its counts and the read-wide reason. [6]
- The function: family members expanded, realizations and proofs observed alike. 
- Unknown IDs are left out. 
- Precedence cases. [9]



- The stale-proof cases. [10]



- The per-side computation. [11]

### Cross-Repo References

No meaningful cross-repo references found: the function reads one memory tree's index and one code tree,
both named by its caller.

No cross-repo boundary is crossed by this file.

- Retired at the fifth freeze d59c3493: mcp/src/agents_remember/application/knowledge_currentness/state.py::invariant_currentness - the bytes it recorded now occur 3 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/application/knowledge_currentness/state.py::_is_record - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 719acba61e491d0b7f1ee82dbeea5314ecec5083. Retired means the anchor no longer stands, not that the cited subject was deleted.
