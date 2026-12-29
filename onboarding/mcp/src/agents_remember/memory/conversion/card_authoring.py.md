# mcp/src/agents_remember/memory/conversion/card_authoring.py

## Governing Overview

[memory route overview](../overview.md)

## Purpose

**Authoring a converted card's references: citation rows in, resolved sidecar references out (L37).**
A converted card's evidence is `- <finding> [n]` lines whose `[n]` names a reference in the card's sidecar, each
target an anchor (blob, content hash and locator). A curator never writes that JSON by hand. They write the evidence
as a citation table (`| Finding | Anchor | Source |`), and the fixer (`citation_fix`, or `memory-citations --fix`,
on a converted tree) calls `author_card_references` to turn it into references.

## Code Commentary

### Logic

- `author_card_references(memory_root, code_root, *, only=None, dry_run=False)` refuses an unconverted memory root.
  It authors every card in memory first (`_author_card`), collects the refused ones by name, and only then writes
  the cards that passed: the Markdown, and the sidecar in canonical formatting. The report holds `authoredReferences`,
  `reauthoredReferences`, `removedReferences`, `authoredCards`, `createdSidecars`, `unresolvedTargets` and `refused`.
- `_load`: a card is taken up when it holds a citation table, or when it is the one named with `only`. A named card with no citation table and no prior sidecar returns `None` and creates no sidecar; a card with a citation table and no sidecar gets one from `_new_sidecar`: `ar-onboarding-file/v1` with `path` the card's source and `realizes: []`, or for an `overview.md` `ar-onboarding-route/v1` with `path` the route (`.` for the root). Malformed input (an unparseable sidecar, merged tables, or conflicting `[n]` reuse) raises `_Refused` for that card without writing it, while a bulk run can still write other passing cards consecutively.
- `_author_card` enforces `_new_file_sidecar_source_problem` when creating a new file sidecar (refusing missing or symlink source paths in the paired code tree before authoring), removes each citation table's header and separator lines and authors every row (`_author_row`):
  - a placeholder row (anchor and source both empty or a no-citation marker) keeps its finding as prose;
  - otherwise the row becomes `- <finding> [n]`, and `references[n]` is `citations.row_reference(...)` resolved
    against the **code working tree**, captured once per run in `_Code`. The cached context holds code
    objects, the blob map and symlink paths derived from that same tree's modes. `_context` passes those
    paths to `RowContext`, so symbol anchors on symlinks are refused instead of parsing target bytes as
    source. The other conversion rules remain: a symbol uniquely bound by the extractor, a
    `path:start-end` range, a whole file or a URL; otherwise an `unresolved` target is reported;
  - `n` is the next free number after the sidecar's highest (`_Card.number_for`), unless the finding ends in an
    existing `[n]`: then reference `n` is re-authored in place (its targets resolved again, its note replaced).
- With `only`, `_remove_unused` drops the references the card's Markdown no longer cites. A tree-wide run never
  removes a reference.

### Conventions

- `_cards` lists Markdown files under `onboarding/`, including files in dot directories. Bulk selection applies the shared knowledge exclusion predicate to memory-root-relative paths. An explicit `only` selects one existing Markdown card.
- The authored finding's markers are escaped (`escape_markers`) so a literal `[n]` in the finding is not read as a
  reference.

### Invariants And Boundaries

- **Refusals are by name, and nothing of a refused card is written**:
  - a sidecar that is not valid JSON or does not parse as a sidecar, before (`_existing_sidecar`) or after the
    authoring;
  - a row that re-authors `[n]` while another evidence line still cites `[n]` (`_leftover`), which would silently
    re-point that line;
  - two rows that re-author the same existing `[n]` in one run (`_Card.number_for`): the refusal names both
    lines and says to keep one row or give the other no number so it becomes a new reference;
  - two tables with no blank line between them, when either holds citations (`_merged_tables`, called in `_load`).
    The table reader ends a table only at a blank line, so the second table's header and delimiter rows would be
    authored as findings, or a citation table below another table would be skipped. A delimiter row inside a table
    is the sign (`_is_delimiter`: every cell three dashes or more, with optional alignment colons; a body cell of
    one dash is a placeholder, not a delimiter). The reason names the line and says to put a blank line above the
    second header. A card whose tables hold no citations is never refused on merged-table checks (though `_author_card`, via `_load` and `_existing_sidecar`, still parses an existing sidecar for a named card even without a citation table, so malformed sidecar JSON can still refuse).
- **Every card is prepared before the write loop starts**, and nothing of a refused card is written; in a bulk run, passing cards are written consecutively (`write_text` for Markdown then sidecar), distinct from structured authoring's per-card atomic pair rollback.
- Cards without a citation table are never touched in bulk runs; for an explicitly named card (`only`), a card with an existing sidecar still runs unused-reference pruning, while a named card with no citation table and no prior sidecar is left untouched without creating a sidecar.
- The module authors `references` only. `realizes` and `proves` entries are the writer's (`knowledge-ingest`).
- Known limits: a removed highest number is reused by a later run; a second table whose delimiter cells have
  fewer than three dashes is not refused by name.

### Todos

- None recorded.


### `author_structured_references`, Monotone-Cursor Marker Scanning, and Atomic Pair Rollback

`author_structured_references` authors typed `StructuredCitation` items directly into converted card Markdown and JSON sidecars with `_new_file_sidecar_source_problem` missing/symlink source refusal on new file sidecars, row-resolution, placeholder-only fresh-card sidecar, and unfenced-rendering parity to `author_card_references`, returning `WriteManifest`. A `ContextVar`-backed `protected_note_refs(refs)` context manager shields pending `revise_reference_note` reference numbers inside `_StructuredAuthor` (skipping protected numbers during new-number allocation and raising `CardAuthoringError` if `add_citations` attempts to re-author a protected number) and exempts `protected_keys` from uncited-reference pruning in `author_structured_references`. An empty `citations=[]` list short-circuits early only when no prior sidecar exists; when an existing sidecar is present, even `citations=[]` traverses sidecar validation (and prunes uncited non-protected references when `dry_run=False`, whereas `dry_run=True` returns an empty `WriteManifest` without writing after validation). `_scan_markers` walks paragraph offsets with a monotone forward cursor and zero reverse line scans (while `_index_card_layout` uses `unfenced_lines` for layout) and delegates inline-code splitting to `_prose_spans` (`memory_quality/knowledge_validator/markers.py`), which still searches `runs[index+1:]` and calls `runs.index(closing)` per inline-code pair (so total work is not unconditionally linear for paragraphs with repeated inline-code spans). `_write_card_pair_atomically` restores prior bytes or absence on either first-write flush or second-write failure for structured authoring (distinct from interactive `author_card_references`, which prepares and collects refusals for every card before writing passing cards via consecutive `write_text` calls and emits `writeManifest`), and `revise_reference_note` skips writing when the note is unchanged and emits `writeManifest`.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The design authority is the L37 decisions of 2026-10-01T10:06:02, 11:12:11 and 14:05:36 in `37_cutover-to-text-storage.json`, with `MIK-R21@v1` rule 1; that task file lives outside the code and memory
repositories, so it is named here and not cited as a row. The curator's procedure for citation tables and the fixer is `skills/l-01-agent-lifecycles/reference/curator/card-formats-and-citations.md` ("Prepare citation input", "Refresh or remove a reference").

No configured live documentation source was available for this pass.

### Repo-Internal References


- The module docstring: the grammar, re-authoring by number, sidecar creation, and the refusals, two touching tables among them. [1]



- The entry: author in memory first, then write the cards that passed. [2]

- One card: new file sidecars refuse missing or symlink sources, tables are removed, rows authored, a leftover line refused, unused references removed for the named card. [3]
- A re-authoring is refused while another evidence line still cites its number. [5]
- The sidecar a card without one gets. [6]


- Converted citation fixing authors the references of the selected card via `converted_citation_fix` (delegated from `_converted_citation_fix`). A document list applies that operation to each named card, and a call naming no document authors every converted card of the selected memory tree. [7]



- Bulk enumeration visits Markdown under onboarding, including dot directories, and applies the shared predicate to memory-root-relative paths. An explicitly named Markdown card follows its own selection path. [11]

- Two tables with no blank line between them are refused when either holds citations. [8]
- A delimiter row: every cell three dashes or more. [9]

- Merged tables are refused by name and nothing is written; a single-dash row is a placeholder. [10]


### Cross-Repo References

No meaningful cross-repo references found: the module reads one code working tree and writes one memory tree.

No cross-repo boundary is crossed by this file.

- One row: a placeholder stays prose; otherwise a numbered line and a reference resolved through the once-captured blob/symlink context. Symbol targets do not parse symlink target bytes. [4]
- Current source delta inspected statically: Explain cached symlink paths and RowContext forwarding; retain citation numbering, re-authoring and refusal boundaries. [12]

- `protected_note_refs`, `author_structured_references`, `_scan_markers`, and `_write_card_pair_atomically` provide structured citation authoring (refusing missing/symlink sources on new file sidecars, shielding pending note-revised refs from re-authoring/collision/pruning, empty-input no-op only with no prior sidecar, pruning non-protected uncited refs on existing sidecars unless `dry_run=True`), monotone forward-cursor marker scanning without reverse line scans, atomic pair rollback, and `WriteManifest` reporting. [13]

- `revise_reference_note` avoids rewriting unchanged sidecars and emits `writeManifest`. [14]
