# mcp/src/agents_remember/application/knowledge_writer/handoff.py

## Governing Overview

[application route overview](../overview.md)

## Purpose

**The curator hand-off document the file writer reads (MIK-R12 rule 1).** It is JSON in one of two
spellings: a bare **list** (the producer's hand-off list exactly as today, read as `{"entries": <list>}`), or
an **object** with up to three sections, `entries`, `records` and `history`. Reading resolves nothing: it
checks the document's own shape and collects every problem, so one refusal names them all.

`RowRequest` accepts optional non-empty `deferralIds` (`DFR-` IDs) on history row requests for dependent deferral dispositions.

`RowRequest` also accepts consolidation-pass dispositions (`stands`, `unresolved`) and test-evidence fields (`testsRun`, `testsNotRun`, `noProofRecorded`) on invariant and family history row requests.

## Code Commentary

### Logic

- **Entries** keep producer-owned fields unchanged. Curator keys beside them decide what the entry
  becomes: `scope`, `admission` and `title` author a new invariant from the verbatim `statement`.
  The title is a one-line name of up to 80 characters. The invariant's `status` may be supplied to retire it. `invariant_id` updates a stored invariant and the title is optional on that update;
  `supersedes` takes `INV-…` IDs or entry IDs;
  `keep` lists allowlisted base fields on existing `invariant_id` updates (parsed alongside full or partial `scope` and `statement` by `record_keep.read_entry_keep_and_scope` into `EntryRequest.keep` and `EntryRequest.scope_updates`);
  `proofs: [{test, facet}]` records curator-confirmed proofs; every `target` becomes a realization entry.
  `replace_evidence` is an optional boolean curator input, defaulting to false; malformed types
  add a named problem, and only the literal boolean true enables the request flag. Reading the flag
  does not itself authorize replacement or write any evidence.
  Targets reuse `EntryRealization`/`realization_refusal` (the rationale and role rules) and scope reuses
  `read_curator_scope`.
- `ROLE_SPELLINGS` maps the template's `incidental` to the file format's `support` (the L21 review ruling).
- An entry with no target, no `invariant_id` and no `admission` is a **ruling**. `_require_attached_rulings`
  refuses a ruling that no `records[]` item names in `entry` ("attach it to a record, or keep it
  task-local") and refuses `proofs` on it (architect ruling F2): nothing of an entry is ever dropped
  silently.
- **Records** are `{key, kind, entry?, id?, slug?, fields, keep?, remove?}`; `kind` is one of the twelve record kinds of
  `RECORD_PREFIXES`; the writer owns `id`, `schema`, `origin`, `revision` and `writer` (`WRITER_OWNED_FIELDS`)
  and refuses them in `fields`. `_record` delegates `keep` and scope checks to `_check_record_fields` (`record_keep.read_record_keep_and_scope` and `stands_on_patch.stands_on_patch_problems`), carrying `keep` on `RecordRequest`. A new record needs a `slug`. A new invariant in `records` also needs a valid `fields.title`. `remove` is an optional boolean: it says the stored
  record leaves the tree, and the reader carries it to `RecordRequest.remove` without deciding whether that
  kind may go. Only a dependent record whose document the task deleted is removed here; a weakness is closed
  and every older kind is retired (MIK-R124 rule 5).
- **History rows** are `{subject, disposition, reason, items?, covers?, effect?, because?, examined?, considered?, ref?}`.
  `id`, `revision` and source snapshots (`sources`) are writer-owned; unknown keys (a misspelled `cover`), a non-list `because` and a
  non-object `ref` are refused. `ref` (MIK-R11) is carried to `RowRequest.ref` for a planned row; what it
  names is checked by the planned-row authoring path and its delegated resolver, not here. `considered` is an explicitly supplied list of
  nonblank family-ID strings: an intentional empty list is accepted, but a malformed list or member
  is a named refusal rather than silently erased. The writer fills candidate record revisions and
  onboarding source blobs rather than accepting them from this input. A cover is an entry ID, `{id, path?, locator?, remove?}` or
  `{handoff}`; `path` names a destination source file. The authoring layer permits it on
  `moved`, `extended`, `changed` and `deleted` invariant rows; this reader validates the path shape.
  History `items` uses `read_row_items`, not the permissive generic identifier reader: supplied
  string tokens are retained verbatim, blank or non-text members produce named problems, and
  digest-format enforcement belongs to the later history validation rather than this shape reader.
- `"handoff:<key>"` names the record the same document authors under that key wherever an ID is
  expected; `_require_distinct_handles` refuses two items sharing a handle.
- Python evidence names a test in the two MIK-R28 forms read by `tests_named_in`: a test ID
  `path::name` (`path::Class::method` is the symbol `Class.method`, `TEST_ID`), or a path plus symbol,
  the pytest selection `path -k name` (`_SELECTED_TEST`). A test module named with neither becomes a
  `TestFileMention`, which the writer reports `unresolvable` unless `entry.proofs` already wrote at
  least one case proof in that file (reconciled by `case_proof.cited_test`). `EntryRequest.cited_tests` delegates to
  `tests_named_in` for the report. Evidence also recognizes JavaScript/TypeScript
  `.test`/`.spec` paths followed by `::` and a JSON-double-quoted case title; the title is decoded,
  and invalid JSON matches are skipped. Non-Python titles keep their dots in `TestReference.spelling`.

### Conventions

- `read_handoff` collects shape problems into a shared `Problem(where, message)` list.
  String-refusal helpers such as `read_locator` rely on their callers to append problems;
  a section reader such as `_entry` can still return a request after recording problems.

### Invariants And Boundaries

- Entry `status` and record `fields.status` each refuse `proposed`, `accepted`, `reviewed` and `consolidated`. The product derives revision state from the chosen memory tree. Each record kind keeps its own lifecycle vocabulary.

- The producer/curator split of the hand-off list is preserved: nothing here rewrites a producer field.
- **A malformed cover path is refused as a named problem, never an uncaught error** (L06 review F1). Candidate
  invariant; realized by `_cover_path` (`require_repository_path` inside a `try`); proved by the refusal cases
  of `test_a_moved_row_whose_after_names_another_path_relocates_the_entry`.
- A new invariant must carry `admission`; its meaning is MIK-R27's. A family row's `examined` is never
  defaulted.

### Todos

None recorded.

## 260928-MIK-L28 Evidence Names A Test In Two Forms (MIK-R28 Rule 2)

`tests_named_in(evidence)` is the one parser of the tests a hand-off entry's evidence names. It collects
Python `path::name`, Python `path -k name`, and recognized JavaScript/TypeScript
`path::"case title"` evidence across all strings first, then adds a
`TestFileMention` for each test module mentioned bare, skipping a path some string already names a test
in. The result is in order of appearance, once each. Reading resolves nothing: whether a named test exists
at C is the writer's to establish (`authoring._cited_test`).

- **The `path -k name` spelling (architect ruling, 2026-09-29).** The packet's "path plus symbol" is read
  as the pytest selection `path -k name` where the `-k` expression is exactly one identifier, optionally
  quoted, and the path is a `.py` file. An expression such as `a and not b` names no single test and is
  not read as one. The name may end at whitespace, `,;:.)]`, a backtick or a quote, so a Markdown-quoted
  selection is read. The structured `{path, symbol}` form of `proofs[].test` is unchanged.
- **Only test modules are reported bare.** A bare mention needs a `test_*.py` or `*_test.py` basename;
  `conftest.py`, `*_test_support.py` and other helpers are never reported.
- The two original evidence forms remain Python-only; they are no longer the entire evidence
  parser. JavaScript/TypeScript `.test`/`.spec` paths can name a JSON-double-quoted case title in
  evidence. Explicit `proofs[].test` additionally accepts those paths with a nonempty single-line
  title after `::`, as well as the existing structured `{path, symbol}` form. Evidence extraction
  still does not establish that any named case resolves at C or was executed.


- Both forms, the bare file, and expressions that are not read as one test. [1]


- A file named with a test anywhere in the evidence is not also reported bare. [2]


## 260928-MIK-L06 A Cover May Name The Path Its Entry Moves To (MIK-R06, Ruling Q6)

A directory move needs `moved` invariant rows whose `after` anchor names the new file (MIK-R07 rule 4,
MIK-R12 rule 2). The architect ruled the writer's inability to move an entry to another file a conformance
gap of landed L12 and had L06 close it minimally (ruling Q6, 2026-09-29T21:49:19+02:00). This module's part
is the hand-off shape:

- `CoverRequest.path` carries the source path the entry moves to; `_cover` reads it through two helpers,
  `_cover_locator` (the locator, split out so the function stays within ruff's return-count limit) and
  `_cover_path`. A bad locator and a bad path on one cover are now both reported.
- `_cover_path` refuses, as named problems (ruling 2026-09-29T22:40:22+02:00):
  - a path that is not a repository path: empty, absolute, `..`, `.`, an empty segment or not a string
    ("a cover's path is not a repository path: …", review F1), checked with
    `models/knowledge_files/shapes.require_repository_path`;
  - a cover carrying both `remove` and `path` ("a cover either removes its entry or moves it to a path",
    review N7).
- Which dispositions may carry a path is the invariant-row authoring layer's decision, not this
  module's: it permits `moved`, `extended`, `changed` and `deleted`. The older moved-only account
  and request docstring describe the original relocation route, not the current allowlist.


- The module docstring: a moved row's cover may name another source path, and a cover may carry a rationale that replaces the entry's in place. [3]

- The cover request, its `path` and its `rationale`. [4]

- A cover read: its ID, locator, path and rationale, with every problem reported. [5]

- The path check: remove plus path, and a path that is not a repository path, are named problems. [6]

Retained authoring-row wording:

Finding: The four refusals and the relocation, end to end.

Anchor:

Source: mcp/tests/test_knowledge_writer.py


## 260928-MIK-L37 A Cover May Carry A Rationale

`CoverRequest.rationale` carries a realization entry's revised rationale; the entry keeps its ID. `_cover` reads it
through `_cover_rationale`, beside the locator and the path. A blank rationale ("a cover's rationale is a non-empty
text") and a rationale on a cover that removes its entry ("a cover either removes its entry or revises its
rationale") are named problems. A cover is an entry ID, `{id, path?, locator?, rationale?, remove?}` or `{handoff}`.

- The cover request and its rationale. [23]
- A cover's rationale: non-empty, and never beside remove. [24]

## The Effect Input Gate (MIK-R48)

`family_effect.py` owns `family_effect_refusal`, which the family history-row author invokes. A changed
family row without a valid authored effect is refused, an effect on a rerouted,
assigned, no_impact or retired row is refused naming the row, the field and the
disposition, and the gate never derives a label from wording, reason,
disposition, counts, members or a member's effect.

- The gate requires the effect on changed rows and refuses it elsewhere. [25]

### Case references and explicit input validation

The reader adds three distinct inputs without resolving their authority. Case evidence is matched only on supported `.test`/`.spec` filename spellings and requires a JSON-double-quoted title; explicit case proof strings instead use the remaining nonempty single-line title as the reference name. Python references retain their dotted-symbol/`::` conversion, while non-Python case titles are not dot-normalized. Appearance ordering and deduplication are shared with the existing Python evidence parser.

`replace_evidence` is type-checked independently of whether the entry is a ruling; `_entry` records a problem for non-booleans before returning a request. `EntryRequest.replace_evidence` defaults to false, and the downstream writer is responsible for deciding where replacement is permitted.

`_row` forwards `items` to `read_row_items` and attaches every refusal to the row position and subject. It no longer silently filters malformed tokens through `_identifiers`. This shape-reading boundary preserves string spelling for downstream item-format checks; it is not a worklist lookup and does not claim to authenticate an item ID.


## Current source contract

read_handoff_shapes uses the same entry, record and history decoders as full writer intake, but reads entries through read_producer_entry and skips attached-ruling enforcement. It therefore checks producer shapes without inventing Curator scope/admission decisions. read_handoff still takes the full path: _entry requires the applicable scope and new-invariant admission and title, and _read_document enforces ruling attachment. Both paths retain distinct-handle and shared field checks.

- Shared producer shape decoding is separated from full Curator intake, without weakening full-writer scope/admission checks.

## Evidence

- Entry status refuses typed revision state through the shared input guard. [35]

- Record fields refuse supplied identity, revision, writer metadata and typed revision state before authoring. [36]

- The four state words receive a refusal that identifies the product's ownership of derived state. [37]

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The design authority is the requirement packet `MIK-R12@v2` of task
`260928_maintained-invariant-knowledge` (with its architect rulings in the task's leaf document
`12_category-authoring-through-the-curator-workflow.json`) and the coordination-root note Doc14
(`notes/ar-intent-reviewer-and-beyond/Doc14-text-canonical-knowledge-layout.md`); they live outside the
code and memory repositories, so they are named here and not cited as rows.

No configured live documentation source was available for this pass.

### Repo-Internal References

The document's sections and their readers.

- The template's `incidental` is written as `support`. [8]
- One refusal reason: where, and what. [9]

Retained authoring-row wording:

Finding: An entry and its curator keys; a ruling authors no invariant; the tests its evidence cites come from `tests_named_in`.

Anchor:

Source: mcp/src/agents_remember/application/knowledge_writer/handoff.py


Retained authoring-row wording:

Finding: The two test forms and the bare test module, read in order and once each.

Anchor:

Source: mcp/src/agents_remember/application/knowledge_writer/handoff.py

Retained authoring-row wording:

Finding: Read the three sections, collecting every problem.

Anchor:

Source: mcp/src/agents_remember/application/knowledge_writer/handoff.py:268-281; mcp/src/agents_remember/application/knowledge_writer/handoff.py:284-321
- A ruling no record names is refused, and so are proofs on it. [13]
- Locators in the file form: symbol, line range, whole file. [14]
- Targets through the shipped realization rules. [15]
- Proofs carry the curator's facet. [16]

Retained authoring-row wording:

Finding: An entry: new invariant needs scope, admission and a statement.

Anchor:

Source: mcp/src/agents_remember/application/knowledge_writer/handoff.py


Retained authoring-row wording:

Finding: A record: kind, fields, and the writer-owned fields refused.

Anchor:

Source: mcp/src/agents_remember/application/knowledge_writer/handoff.py



Retained authoring-row wording:

Finding: History input refuses caller-owned id/revision/sources and malformed considered examinations; the empty list remains intentional.

Anchor:

Source: mcp/src/agents_remember/application/knowledge_writer/handoff.py



Retained authoring-row wording:

Finding: The row keys and the request field a planned row's `ref` travels in.

Anchor:

Source: mcp/src/agents_remember/application/knowledge_writer/handoff.py

- Four problems refused in one operation, each named. [21]
- An entry that names no record is refused. [22]


- Case evidence decodes JSON-quoted JavaScript/TypeScript test titles, merges them with Python references in appearance order and deduplicates them. [26]

Retained authoring-row wording:

Finding: The entry reader validates replace_evidence as a boolean before constructing the request, and only literal true sets its flag.

Anchor:

Source: mcp/src/agents_remember/application/knowledge_writer/handoff.py:590-624



- History item parsing uses read_row_items and attaches its refusals to the specific row and subject. [28]




### Cross-Repo References

No cross-repo boundary is crossed: the writer reads the paired code worktree and writes the paired memory
worktree of one repository.

No cross-repo boundary is crossed by this file.

## Current account — the range test reference and the repoint row key

A proof's `test` may now be `{path, locator: {kind: "line_range", start, end}}`, read into `TestRangeReference`; any other locator kind is refused with the form to write. String test references retain strict `TEST_ID` matching in `_written_test_reference`, delegating invalid spellings to `handoff_test_names.not_a_test_reference` (which explains the `<path>::<Class>::<method>` spelling). A row may carry `repoint`, read into `RepointRequest` items: the 0-based linked position, the path and the locator, with a duplicate link refused as a shape problem. Both are shape only: the writer decides whether the range is one case and whether the re-point is admitted.

- A test reference may name a case by its lines, and only a line-range locator says where a case sits. [29]

Retained authoring-row wording:

Finding: A `repoint` row item names one fired link's position, the path and the locator, and is refused if it renames a link.

Anchor:

Source: mcp/src/agents_remember/application/knowledge_writer/handoff.py

- The four refusals and the relocation, end to end. [7]
- Read the three sections, collecting every problem. [12]
- The entry reader validates replace_evidence as a boolean before constructing the request, and only literal true sets its flag.

- An entry and its curator keys; a ruling authors no invariant; the tests its evidence cites come from tests_named_in. [10]

- The two test forms and the bare test module, read in order and once each. [11]

- Full writer intake requires scope, admission, a verbatim statement and a title for a new invariant. [17]

- Record intake checks the kind and fields, refuses writer-owned fields and validates the invariant title. [18]




- History input refuses caller-owned id/revision/sources and malformed considered examinations; the empty list remains intentional. [19]





- The row keys and the request field a planned row's `ref` travels in. [20]



- A `repoint` row item names one fired link's position, the path and the locator, and is refused if it renames a link. [30]

- The entry reader validates replace_evidence as a boolean before constructing the request, and only literal true sets its flag. [27]
- The shared producer entry decoder serves producer shape checks. Full writer entry intake applies scope, admission, title and ruling-attachment checks. [31]
