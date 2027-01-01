# mcp/src/agents_remember/application/knowledge_writer/authoring.py

## Governing Overview

[application route overview](../overview.md)

## Current source account — Authoring order, evidence and decision-link identity

Authoring remains an in-memory editor rather than the disk publisher. It allocates same-document handles through assign_entries, restores recorded refreshes, and processes authoring entries before attachments through ordered_entries. Origin evidence handling is delegated to record_origin, including explicit replacement for an owned record while foreign origin remains intact. Decision alternative edits without explicit links invoke remap_links, which preserves addressed option identity or refuses ambiguity. coordination_root is carried as a separate task-plane input.

This source-bound correction covers the described L54 seams and the current row-input binding. Authoring passes the recorded card-comparison base, worklist onboarding source/count facts, and persisted reached-family member facts (`reached_family_members`) to the history mixin. The mixin compares a readable recorded base in the candidate’s format, then uses the persisted subject count or operation base when unavailable. Unrelated inherited prose and references below are preserved, not recertified; no installed behavior, test execution, permission, landing or MEMORY acceptance is inferred.

### Record revisions and writer provenance

`_place_record` asks `revision_step` for the revision and the base writer. A changed meaning advances once from the owner's base. A new record starts at revision 1, and a record a merge left unmerged is resolved at one more than the higher side's revision. The meaning comparison excludes identity, origin, revision, admission, lifecycle status, writer metadata and the invariant title.

The placement stamps each new or advanced revision with the resolved caller. The owner's writable history names that revision, the same stamp and its meaning digest in `written`. An unchanged rerun by the same writer preserves the existing stamp. A base-number placement keeps the base stamp or its absence. A rewritten record drops legacy stored state words; a decision may default to its lifecycle word `active`.

An entry with a supplied title puts it in the invariant document. A title-only edit writes the supplied title at the same revision. An updated legacy invariant still lacking a title adds a note naming the rule and the title field. Entry updates delegate explicit additive `keep` and scope application to `record_keep.apply_entry_fields` (`_invariant_document`), record writes assemble documents via `record_keep.assemble_record_document` (`_write_record`), and `_cited_test` delegates to `case_proof.cited_test` (suppressing bare `TestFileMention` noise when proofs already cover that file).

### Weakness and dependent records (MIK-R118, MIK-R124)

`_write_record` authors a weakness and a dependent beside the older kinds. A weakness keeps its own `state` field. A dependent stores neither `state` nor `status`.

A weakness records the place its cause occurs. `_write_record` delegates its anchor and closure checks to `author_weakness` in `weakness_authoring.py`. The curator authors `anchor: {path, locator}`; the helper resolves it at C and stores the resolved `blob` and `content`. If resolution fails and the prior record has an anchor at the same path, that complete stored anchor is kept. Without that same-path stored anchor, the unresolved place is refused. This preservation does not rewrite `seen` to make the anchor resolve.

For a closed record, the helper checks a supplied commit against the code repository and requires its full commit identity. A newly authored closure without a commit names the running leaf, or the task of a non-leaf owner. An unchanged closure already stored on a closed record may remain when a later task edits other metadata. The `Closure` model separately requires a reason when the commit is absent.

Dependent writes expand optional `fields.stands_on_patch` via `stands_on_patch.expand_stands_on_patch` (passing both candidate and base dependent records for two-step rerun idempotency) before delegating to `author_dependent` in `deferrals.py`. A confirmation write checks that `document` is a tracked file at C and that no other dependent record names it, and that `stands_on` (or expanded `stands_on_patch`) holds at least one link. Each link's recorded value is read at the task's tip: an anchor's `blob` and `content` from C, a whole file's `blob` from C, and a record link's stored revision from the candidate; `_confirm_dependent` returns `False` when any link fails resolution so `_write_record` aborts placement and suppresses cascading `file.blob` schema errors. `confirmed` is completed with this task's `task`, `role` and one-sentence `statement`, plus the code state the values were read from: `commit`, `codeTree` and `uncommitted`. No attribution is taken from the record being updated, so a second task never refreshes a document under the previous task's name, and a confirmation without its judgment is refused. Confirming a dependent (existing or newly created) with open deferrals is refused unless the leaf edited `document` (compared via `base_code_blobs`), naming every open deferral; edited confirmations may resolve selected deferrals via `resolveDeferrals`. A deferral-only write (`defer`, `redefer`, or `lift` on an existing dependent without `confirmed`, `stands_on`, `stands_on_patch`, or `document`) updates `deferrals` and advances `revision` while leaving `stands_on` and `confirmed` untouched, and `verify_lifted_deferral_rows` refuses any write that lifted a deferral without a `deferral_lifted` history row.

The named commit is the snapshot's own commit when the snapshot was taken at a committed state. A worktree capture names the root's `HEAD` and reports `uncommitted` when C is not that commit's tree; it invents no hash for code that no commit names.

Dependents are written after every other record, so a link to a record this same hand-off authors reads the revision this write stored rather than the order the records were listed in.

A record request with `remove: true` removes the stored record file and its Markdown twin. Only a dependent leaves the tree this way, when the document it names was deleted; a weakness is closed and every older kind is retired, so a removal of another kind is a named problem. The removal is reported with the revision the record stood at.

## Current evidence

- Placement delegates revision calculation and records the writer before storing the record. [33]


- An unmerged record resolves above the higher side. Other records compare meaning with the applicable base. [44]
- A raised or new revision carries the resolved writer and its exact meaning digest in the open attempt. [67]
- Base-number placements retain the base stamp and unchanged same-writer placements retain the prior stamp. [68]

- Dependent confirmation writes confirm at the task's tip (refused without this task's attribution/judgment or on unedited deferred documents), while deferral-only writes update `deferrals` and `revision` without touching `stands_on` or `confirmed`.


- Origin/evidence and decision alternatives delegate to their explicit owners. [55]


- Decision updates remap links before anchored link resolution. [61]


## Inherited source-epoch account (non-operative)

The following complete predecessor retains useful explanations, old observations and provenance. Its superseded claims on the updated seams are historical, not a parallel current contract; its numbered groups keep their original meanings.

> ## Governing Overview
>
> [application route overview](../overview.md)
>
> ## Purpose
>
> **The edits: a read hand-off document applied to the memory tree with every mechanical field filled
> (MIK-R12 rules 1-3).** The curator authors meaning (statements, scope, admission, facets, links,
> dispositions, reasons); `Authoring` fills IDs, anchors, revisions, origin and history-row fields. Nothing
> here judges meaning, and nothing is written to disk. History-row mechanics are implemented by the inherited `HistoryRowAuthoring` in `authoring_rows.py`. `Authoring` now supplies `onboarding_sources`, `onboarding_counted` and `memory_base`: the paired base governs the counted-card comparison, a persisted flag is used only without that base, and own HEAD is the final fallback. These fields carry facts, not curator judgment.
>
> ## Code Commentary
>
> ### Logic
>
> - **IDs** (`_assign_ids`, `mint`): an entry with `invariant_id` updates that invariant; otherwise the ID
>   is the one this owner already wrote from the same hand-off entry (`record_by_origin`) or a freshly minted
>   one unique against `known_ids`. Records do the same by `(kind, handoff entry)`; two records of one kind
>   from one hand-off entry are refused.
> - **Revisions.** This predecessor compared meaning against the base and used the pre-operation file when there was no Git base. The current revision account above owns the writer and metadata fields.
> - **Origin and evidence** (`_origin`): a new record's origin names the task, the leaf or wave, the hand-off
>   path and entry, and the entry's evidence. A record this owner authored gains this run's evidence. A record
>   **another** leaf or wave authored keeps its origin exactly; the evidence is queued and must be stored in
>   this owner's history row about that record (`_reason_with_evidence` appends `Evidence (<entry>): …` to the
>   row's `reason`); without such a row the run is refused (ruling R2-1). Evidence is never only reported.
> - **Records of any kind** (`_write_record`): `fields` are merged over the stored record; `handoff:` handles
>   are resolved; a link whose target is `{path, locator}` gets its anchor resolved at C (`_link`).
> - **Entries** (`_upsert_entry`): a realization per target and a proof per curator `proofs[]` item go into
>   the source file's sidecar (`realizes` / `proves`), matched on invariant, owner, hand-off entry and
>   locator; entry origin is `{leaf, handoffEntry}`. `_remove_unnamed_entries` removes, and reports
>   `removed`, only this owner's earlier entries from the same hand-off entry that this run no longer names
>   (ruling F3); another leaf's entries never match.
> - **Cited tests** (`_cited_test`): each test the evidence names, as `path::name` or `path -k name`
>   (`handoff.tests_named_in`), is reported `proof_written`, `needs_facet` (it resolves at C; a draft facet
>   from the statement is offered) or `unresolvable`. A test module named without a test in it is reported
>   `unresolvable` with the remedy (write `path::<name>` or `path -k <name>`). Evidence never becomes a proof
>   without the curator's facet (ruling 4; MIK-R28 rule 2).
> - **History rows** (`_write_rows`, `_row`): one row per subject in `knowledge/history/<owner>.json`; the row
>   ID is reused by subject; a closed file is refused (MIK-R07 rule 7). Invariant rows get the invariant's
>   revision and `covers` with `before` (the base anchor, or `absent`) and `after`; re-anchoring writes the new
>   anchor into the entry in the same operation (MIK-R07 rule 4), and `{remove: true}` removes it with
>   `after: absent`. Since MIK-R06 (L06 ruling Q6) a `moved` row's cover may name another `path`: the entry
>   is relocated into that file's sidecar and re-anchored there (`_relocate`). Family rows need `examined` and record each member's revision.
>   `_row` uses four special `(row model, builder)` pairs: onboarding, planned, unexplained and
>   reconsideration. Onboarding rows admit `updated`/`no_impact` with writer-filled source blobs;
>   `updated` requires a counted card change. Membership dispatch is separate (`membership:<INV>`
>   or a resolved `no_family` request), recording the invariant revision and considered families;
>   decision/facet IDs dispatch separately to `record` rows with the candidate revision and
>   disposition-specific effect. Unknown subjects are refused; these additions do not create a
>   six-pair special-dispatch table.
>
> ### Conventions
>
> - Every problem is appended through `problem(where, message)`; the writer decides after the whole run.
>
> ### Invariants And Boundaries
>
> - A rerun of the same list writes the same files with the same IDs (idempotence).
> - An updating leaf never merges evidence into another leaf's origin (ruling F4 / R2-1).
> - No database writes; no automatic authoring of meaning (packet exclusions).
> - **Only a `moved` row may relocate an entry** (L06 ruling Q6). A cover naming a path on any other
>   disposition is refused; a rerun that finds the entry already at the path is a plain re-anchor.
> - **A record both sides of a merge changed is resolved at one more than the higher side's revision (L37, MIK-R24
>   rule 8 step 4).** In the predecessor, `_place_record` took the revision from its local `_revision` helper. The current implementation delegates this rule to `revision_step`. When `state.merged_sides_revision` finds
>   the record's path unmerged (a crossing sync leaves it so), the result is that maximum plus one; a
>   `MergeStageError` is a named problem and no revision is guessed. Every other record keeps the earlier rule: the
>   base's revision, plus one when the meaning changed, and 1 for a record new to the base. The rule keys on the
>   unmerged path, not on the owner kind.
> - **Rows go to the owner's writable history file (L37 reopen ruling).** `_write_rows` and the evidence note of
>   `_reason_with_evidence` take the path from `state.history_target(owner)`. A new attempt file carries `attempt: n`
>   (n >= 2); a first file carries no `attempt`, so existing files keep their bytes.
>
> ### Todos
>
> - The report `note` path of the first fix round is no longer used for foreign evidence; `notes` stays in
>   the report shape (`report.py`) and is currently never appended to by this module.
>
> ## 260928-MIK-L28 A Test File Named Without A Test Is Reported (MIK-R28 Rule 2)
>
> `_cited_test` now also takes a `TestFileMention`: evidence that names a test module but no test in it.
> It is reported `unresolvable` with the remedy text, never silently skipped, so rule 2's "evidence that
> names no resolvable test is reported" holds for the bare-file case too. The evidence text itself is still
> stored in `origin.handoff`, as the MIK-R12 writer already did. A proof is still written only from a `proofs[]` item that carries the
> curator's facet; the report offers the statement only as a draft.
>
> - Both forms become proofs once faceted; an absent test and a bare test file are reported. [1]
> - No sidecar until the facet is authored; a blank facet is refused and writes nothing. [2]
>
> ## 260928-MIK-L30 The Onboarding Row Through The Writer (MIK-R30)
>
> `_row` sends a subject matching `OnboardingTraceRow.subject_pattern` (`onboarding:<path>` or
> `onboarding:<route>/overview`, including `onboarding:overview`) to `_onboarding_row`:
>
> - it accepts `updated` or `no_impact` and refuses `covers`, `effect`, `because`, `examined`, `considered` and `ref`;
> - it reuses an existing row's ID for the same subject and keeps markers a crossing sync moved into it;
> - it fills `sources` from C as `{path, blob}` (`absent` for deletion). File paths come from the subject;
>   overview covered paths require the persisted worklist's `onboarding_sources`;
> - it validates as `OnboardingTraceRow` and refuses `updated` without a counted Markdown/reference
>   change. A known `memory_base` is compared with the produced candidate and is never overridden by
>   `onboarding_counted`; only without that base can the persisted flag replace the own-HEAD comparison.
>   Ordinary candidate doctrine requires the current source-bound row; card edits alone do not answer,
>   and realization/proof-only edits are not counted onboarding change.
>
> The file is outside MIK-R30's Scope list; the architect accepted it as necessary wiring (ruling
> 2026-09-29T18:49:50 (6)), since rows are authored only through the writer.
>
> - The historical moved-marker rewrite case retains its marker provenance; missing source binding is not a new open-row answer under R53. [5]
>
> ## 260928-MIK-L11 The Planned Row Through The Writer (MIK-R11 Rule 5)
>
> `_row` sends a subject matching `PlannedEffectRow.subject_pattern` (`planned:<declared subject>#<effect>`)
> to `_planned_row`, so the curator answers a `planned_untouched` worklist item through `knowledge-ingest`:
>
> - it refuses `covers`, `effect`, `because` and `examined`, and requires `ref`;
> - it reuses an existing row's ID for the same subject, and validates the row as `PlannedEffectRow`
>   (disposition `realized_elsewhere`, `deferred` or `dropped`, with the ref key that disposition takes);
> - `_unresolved_ref` then checks what the ref names: a `realized_elsewhere` `ref.invariant` must be a stored
>   invariant and a `ref.row` a known history-row ID; a `dropped` row's `ref.decision` (the `at` of a
>   decision entry) goes to `Authoring.decisions`, the injected `DecisionResolver`, and any answer but
>   "resolved" refuses the row; with no task owner (`decisions` is `None`, as in a wave) a `dropped` row is
>   refused. A `deferred` ref is shape-checked only (ruling Q5).
>
> The resolver is the task owner's (`tasks/leaf_decisions.leaf_decision_refusal`, bound by the CLI), which
> resolves through the strict leaf lookup: an unreadable or duplicated leaf document is a named refusal
> (ruling F1, 2026-09-29T22:35:34+02:00). The writer never imports the task plane.
>
> - **A `planned_untouched` item is answered only by a planned row that resolves its ref.** Candidate
>   invariant; realized by `_planned_row` and `_unresolved_ref` (with the worklist's `satisfiedBy`); proved by
>   `test_the_writer_writes_planned_rows_and_refuses_what_they_cannot_name`.
>
> - The task owner's answer about a decision, injected into the writer. [6]
> - The resolver field; `None` has no task owner. [7]
> - The writer's planned rows and every refusal. \[11]
>
> ## 260928-MIK-L06 A Moved Row Relocates Its Entry To Another File (MIK-R06, Ruling Q6)
>
> The real-data directory move of MIK-R06's expected evidence needs `moved` invariant rows whose `after` names
> the moved file. Before this change the writer could only re-anchor an entry at its own source path, so a
> moved file's entries had to be re-created and the row could only be `extended`. The architect ruled that a
> conformance gap of landed L12 against MIK-R12 rule 2 and MIK-R07 rule 4, to be fixed minimally here (ruling
> Q6, 2026-09-29T21:49:19+02:00):
>
> - `_invariant_row` passes `moving` (disposition `moved`) to `_covers`, which refuses a cover naming a `path`
>   on any other disposition: "a cover names another source path only on a moved row".
> - `_cover_after` calls `_relocate` when the cover's path differs from the entry's current file. `_relocate`
>   removes the entry from its sidecar and appends it, with its ID, invariant and authored fields, to the new
>   file's sidecar (created when needed); the entry is then re-anchored at the new path as before, so its
>   `blob` and `content` are C's.
> - The row's `before` keeps the base anchor at the old path and its `after` names the new path, which is
>   MIK-R07 rule 4 (`after` equals the entry's anchor in K_C). A rerun finds the entry already at the path.
> - **Known relocation limit:** the old file's sidecar stays with an empty `realizes`. Moving or removing the
>   onboarding cards and sidecars of moved files is c-05 onboarding work, not the writer's row path (review
>   N3). `R22.3-sidecar-without-markdown` is migration debt: newly introduced debt refuses immediately;
>   an actual base-carried finding reports only while migration is incomplete (or at standalone conversion).
> - The malformed-path and remove-plus-path refusals are the hand-off reader's (`handoff._cover_path`, review
>   F1 and N7).
>
> - A moved row relocates the entry; before and after name the old and new paths; a rerun is byte-identical.
>
> ## 260928-MIK-L10 The No-Invariant Row And The Retired-Attach Refusal (MIK-R10)
>
> - **Dispatch table.** `_row` tries four `(model, builder)` pairs: `OnboardingTraceRow`,
>   `PlannedEffectRow`, `UnexplainedChangeRow` and `ReconsiderationRow`. Membership and decision/facet
>   record dispatch are handled separately; the table still has four pairs. Onboarding semantics now
>   include the R53 source binding and counted-change checks, not the earlier no_impact-only contract.
> - **`_unexplained_row`.** A `no_invariant` row answers an unexplained change in a covered file (rule 3). It
>   refuses `covers`, `effect`, `because`, `examined` and `ref` ("a no_invariant row carries no [...]"), reuses
>   the row ID by subject, validates against `UnexplainedChangeRow` (only `no_invariant`; a blank `reason` is
>   refused by the model), and for a `file:<path>@<blob>` subject asks `CodeSnapshot.file_subject_mismatch`
>   whether the object names the path's tree entry at C (or `absent`): a row about another change of the path
>   answers no item and is refused. A `hunk:` row cannot be checked against item IDs without the worklist; a
>   row that answers no raised item is reported by the worklist as unnecessary (ruling Q4).
> - **Attach to a retired invariant is refused (`_attaches_to_retired`).** In `_write_entry`, an entry that
>   names an `invariant_id` and carries targets is refused when the stored invariant's status is `retired`,
>   naming the invariant and the two alternatives (author a new invariant, or record `no_invariant`). An
>   attach to an absent invariant hits the existing "no stored record" refusal. The guard is its own method
>   (the L06 sync); `_write_entry` rose from 8 to 9 (radon), within the standing bar of 10 (ruling 03:24:28 N1).
> - **Attach or author for a delete-only hunk is not refused here (ruling 01:56:39 Q1).** A hand-off entry names
>   no worklist item, and a new entry may legitimately cover other hunks. The refusal is structural: such an
>   entry cannot link a delete-only hunk, so the item stays open and the closeout gate refuses the leaf.
> - **Historical pre-MIK-R37 boundary:** the runtime then wrote no history files on unconverted memory.
>   The current writer refuses an unconverted tree; this history is not a preserved legacy-write branch.
>
> - The retired-attach guard, called before the record is placed. [17]
> - The refusal names the invariant and the alternatives.
> - The writer's refusals: absent and retired invariants, a blank reason, covers, another disposition. [21]
>
> ## 260928-MIK-L14 The Reconsideration Rows Through The Writer (MIK-R14 Rule 4)
>
> - **Dispatch.** `_row`'s `(model, builder)` table gains `(ReconsiderationRow, self._reconsideration_row)`, the
>   fourth special kind (L10's table form kept at the sync, review F9), so a `reconsider:<DEC-ID>#<i>` subject is
>   routed by the model's `subject_pattern`.
> - **The common row (`_common_row`).** A reconsideration row carries the common fields only: `covers`, `effect`,
>   `because`, `examined` and `ref` are refused ("a reconsideration row carries no [...]"); the row ID is reused by
>   subject or minted; the row is validated against `ReconsiderationRow` (only `still_rejected` and `raise`, a
>   non-blank `reason`).
> - **What the subject names (`_reconsideration_row`).** The decision is read from the memory tree
>   (`state.record`) and checked by `reconsidered_alternative`: a decision record, a `rejected` or `deferred`
>   alternative at the index, and a `reconsider_on` link to it; otherwise the row is refused with the reason.
> - **`raise` (`_raise`).** The question is composed by `raise_question` and checked through the `questions` port
>   (a dry run of the task-document edit); with no port the row is refused ("a raise appends a question to the leaf's
>   task document, and this write has no task owner"), and a check refusal refuses it too ("the raise is refused, so
>   the item stays open: …"). Otherwise the decision's `status` becomes `under_reconsideration` through `state.put`
>   (lifecycle status carries no revision meaning), the `(key, question)` pair is queued in `raised` for
>   `writer.py` to append before any file is written, and the note names the question. A `raise` leaves the links
>   as they are.
> - **`still_rejected` (`_refresh`, rulings 04:37:56 Q2/Q3, 05:31:11 F1–F4 and reviews R3–R5).** `_answered_item`
>   finds the leaf worklist's item for the subject (`reconsiderations`, filled from `WriteRequest.worklist`): with no
>   item the row is written and a note says no link was refreshed (review N3); a row whose `items` names another ID
>   is refused ("recompute the worklist and answer that item"). The `Answer` carries the item's `facts.changed`, the
>   decision as memory `HEAD` records it (`state.base_record`), the item ID and whether the row names it; `CodeAtC`
>   carries C's trees and blobs. `refreshed_links` returns the links and any problems: each problem refuses the row
>   ("the still_rejected refresh is refused: links.<i>: …"). Unchanged links write nothing; a newly judged link places
>   the decision through `_place_record`, so its revision goes up once in the leaf and it is reported in `records`
>   (F2: links are meaning); a link only carried to the current C is written with `state.put` and a note, with no
>   further bump (R4-1).
> - **Fields.** `questions` (the `OpenQuestions` port, `None` without a task owner), `raised` (the queued questions)
>   and `reconsiderations` (the worklist's reconsideration items by subject).
> - **Historical size and complexity snapshot (reviews R1–R6).** The former module was 1,094 lines,
>   under the then-stated 1,200 limit, with no new Radon C in those runs. Row mechanics now live in
>   `authoring_rows.py`; these figures are not a current size, complexity or test result.
>
> - The port, the queued questions and the worklist's items. [22]
> - The refusals of a wrong subject or an extra field. [27]
> - A `raise` refused without a task owner, on a check refusal and on an append refusal writes nothing. [28]
>
> ## 260928-MIK-L37 The Writer Fills A Row's Items, And A Cover Revises A Rationale In Place
>
> - **`items` (MIK-R07 rule 1).** `_write_rows` collects the rows it wrote and calls `_fill_items`. A row whose
>   hand-off names no item gets the IDs of the worklist items it answers: `_answered_items` asks each item kind's own
>   satisfying-row rule (`registry.satisfying_row`) over the file as written, for every `(kind, subject, id)` in
>   `Authoring.worklist_items`. Items the hand-off names are kept. Without a worklist, or with a file that does not
>   parse as a history file, nothing is filled in and nothing is refused: the field is informational, and the gate
>   matches rows by subject.
> - **A cover's `rationale`.** `_cover` calls `_revise_rationale` after the cover's `after` anchor is settled. When the
>   cover carries a rationale, the realization entry's `rationale` is replaced in its sidecar and the entry keeps its
>   ID, role, invariant and anchor. A rationale on a proof entry is a named problem ("a proof has a facet"). The entry
>   is looked up again first, because the cover may have moved it.
>
>
> - The writer fills row items from the worklist after the unchanged case moved to governing-row tests. [50]
>
> - A cover revises a realization entry's rationale in place. [51]
>
> ## History Rows Carry The Family's Own Revision (MIK-R48)
>
> The module docstring states that a history row gets the invariant's or the
> family's own revision beside each examined member's revision. Nothing here judges
> meaning: the revision fill for family rows happens in `HistoryRowAuthoring`, and
> this module only records what the row construction resolved.
>
> - Row mechanics record the invariant's or family's own revision.
>
> ## Evidence
>
> ### Docs References
>
> No domain documentation source is configured for this repository (`system/sources.md` carries no
> `Domain Documentation` entries). The design authority is the requirement packet `MIK-R12@v2` of task
> `260928_maintained-invariant-knowledge` (with its architect rulings in the task's leaf document
> `12_category-authoring-through-the-curator-workflow.json`) and the coordination-root note Doc14
> (`notes/ar-intent-reviewer-and-beyond/Doc14-text-canonical-knowledge-layout.md`); they live outside the
> code and memory repositories, so they are named here and not cited as rows.
>
> No configured live documentation source was available for this pass.
>
> ### Repo-Internal References
>
> The mechanical fields, by concern.
>
> - The operation: entries, records, rows, then unstored foreign evidence refuses.
> - ID assignment and rerun reuse.
> - Origin: own records gain evidence, another owner's origin is kept exactly.
> - Realization and proof entries upserted in the sidecar. [35]
> - A rerun removes only this owner's unnamed entries. [36]
> - What became of a test the evidence names, and a test file named without a test is `unresolvable`.
>
>
>
>
> - The conforming example: decision, realization and proof, validated.
> - Rerun idempotence. [42]
> - Revision increments once; foreign evidence goes to this leaf's row. [43]
>
>
>
> - A record both sides changed is resolved at one more than the higher side. [46]
>
> ### Cross-Repo References
>
> No cross-repo boundary is crossed: the writer reads the paired code worktree and writes the paired memory
> worktree of one repository.
>
> No cross-repo boundary is crossed by this file.
>
> - Current source delta inspected statically: Refresh inherited-row facts and stale no_impact-only, dispatch and permanent-report captions while retaining origin, revision, relocation and attempt mechanics. [53]

## Current account — the range proof and the re-point row

`_write_proof` now returns the report text and the evidence references its proof pairs with: a `path::name` proof resolves its symbol as before, and a range proof is resolved by `_proof_locator` through `case_proof.range_proof`, which admits the lines only for one case that runs and that no name reaches. The paired titles are then reported through `case_proof.proven_tests`, so evidence that names the case's own title reads `proof_written`. The authoring class is now `Authoring(RepointRowAuthoring)`, so a `still_rejected` row may carry the re-point that `repoint.py` judges; nothing else about the entry, proof or row order changed.

- A proof is written from its symbol or from the lines of one running case that no name reaches, and the titles it pairs with are reported as its outcome. [57]


- A range proof's locator and pairing titles are resolved by this one helper, which refuses a range that is no such case. Anchor: `_proof_locator` [58]


- The authoring class inherits the re-point row authoring, so a `still_rejected` row's `repoint` is judged where the row is written. Anchor: `Authoring` [59]


- Both forms become proofs once faceted; an absent test and a bare test file are reported. [1]

- No sidecar until the facet is authored; a blank facet is refused and writes nothing. [2]


- A moved marker row answers while its recorded sources hold, preserves marker and source provenance through a writer rewrite, and reopens after a further source edit. Anchor: `test_a_moved_marker_row_binds_its_sources_and_reopens_on_change` [5]


- The task owner's answer about a decision, injected into the writer. [6]
- The resolver field; `None` has no task owner. [7]




- A moved row relocates the entry; before and after name the old and new paths; a rerun is byte-identical.

- The retired-attach guard, called before the record is placed. [17]

- The refusal names the invariant and the alternatives.
- The writer's refusals: absent and retired invariants, a blank reason, covers, another disposition. [21]
- The port, the queued questions and the worklist's items. [22]
- The refusals of a wrong subject or an extra field. [27]
- A `raise` refused without a task owner, on a check refusal and on an append refusal writes nothing. [28]





- An explicit ID addresses a stored record. Otherwise the writer reuses the owner’s origin match or mints an ID. [31]


- An owning record can append or replace its evidence. Foreign origin is preserved and its evidence goes to the current owner’s history row. [32]





- Realization and proof entries upserted in the sidecar. [35]

- A rerun removes only this owner's unnamed entries. [36]

- A named test yields a proof, awaits a curator facet, or is reported unresolvable; a bare test file with no proof written in that file is reported unresolvable and needs a test name. [37]


- The conforming example: decision, realization and proof, validated.

- Rerun idempotence. [42]
- Revision increments once; foreign evidence goes to this leaf's row. [43]
- A record both sides changed is resolved at one more than the higher side. [46]

- The writer fills row items from the worklist after the unchanged case moved to governing-row tests. [50]

- A cover revises a realization entry's rationale in place. [51]


- The history row records the resolved invariant or family’s own revision. [52]


- `Authoring.reached_family_members` carries persisted `reached_family` member facts into family-row authoring. [70]


- The authoring state carries worklist item, trace source and count inputs and the recorded memory base for fresh card comparison. The row author checks the counted change and dispatches requests by their typed subjects. [53]


- A moved row relocates the entry; before and after name the old and new paths; a rerun is byte-identical. Anchor: `test_a_moved_row_whose_after_names_another_path_relocates_the_entry` [16]
- The conforming example: decision, realization and proof, validated. Anchor: `test_a_decision_a_realization_and_a_tested_evidence_produce_validated_files` [41]

- A range proof's locator and pairing titles are resolved by this one helper, which refuses a range that is no such case. [58]


- The authoring class inherits the re-point row authoring, so a `still_rejected` row's `repoint` is judged where the row is written. [59]

- The refusal names the invariant and the alternatives. [18]



- Entry authoring stores a supplied title and the placement adds a note for an updated rule still without a title. [69]

- The writer assigns handles and restores refreshes before processing entries. It writes other records before dependents and then writes history rows. Unstored foreign evidence is a refusal. [30]

- The writer merges fields and resolves links before placement. A decision defaults to the active lifecycle word when status is absent. [34]

- Handle assignment and refresh restoration precede ordered entry processing, records and rows. [60]

- The writer delegates the anchored place and closure checks to the weakness helper. A current closure without a commit records its reason and owning task. [62]

- The writer's planned rows and every refusal. [11]
