# dashboard/src/data/reviewFamily.ts

## Governing Overview

[dashboard/src/data route overview](overview.md)

## Purpose

The client-side mirror of the server's `models/knowledge/review_family_context.py`, the module
`ICR-R31@v1` landed and `ICR-R24@v3` consumes: it declares the family half of the review payload —
which recorded families the selected subject belongs to on each snapshot, each selected family
revision's own authored joint guarantee, and that revision's recorded member revisions with the
unchanged siblings included — and nothing else. The file is a value tree plus two pure comparisons:
no imports, request, state, DOM or side effect.

It exists as its own module because the family vocabulary is self-contained and `data/review.ts`
already owns the rest of the payload; mirroring the family tree inside that file would have pushed
the one public entry past the size at which nobody reads it. `data/review.ts` re-exports every name
declared here, so a consumer of the review contract still imports one public entry.

**The declared mirror does not narrow or default the carried vocabulary.** It may not narrow the server's vocabulary, and it
may not default a field the server omits. The five context states, the four side states and the two
member content states are distinct facts a rendering has to keep apart — a client that collapsed
`no_family_recorded` (a *measured* zero) into `unavailable` (a read that did not happen), or
`not_recorded` into an empty roster, would be manufacturing the lie the packet forbids — and a field
the server does not send stays `undefined` here rather than acquiring a default the store never
recorded.

Three exported values and two exported functions carry the rules a rendering must not re-invent.
`FAMILY_CONTEXT_JOIN_KEY` is the string `"invariant_revision_id"`: the recorded join key for member
source and relationship collections, not the removed evidence/assessment channels. It names the
contract; declaring it here is not runtime validation or proof that every consumer imports the value. `FAMILY_SIDES` is
the two-snapshot order, so a rendering never spells the pair out and cannot accidentally read one
side twice. `UNRESOLVED_SELECTION_STATES` contains only the current wire value `unresolved` for a selection that
chose no revision — a distinct answer from "no members", because a lineage without a
head is not a roster that came back empty. `guaranteeComparison(entry)` reduces the two recorded
sides to one of five shapes as an identity-oriented helper, not the whole surface's wording decision; `memberComparison(before, after)` reduces one member revision's two sides to one of four
shapes, decided from each member's own carried `state`, and deliberately carries no sentence, because
what may be said about a missing side is a fact about that side's roster page rather than about the
comparison kind.

## Code Commentary

### Logic

ReviewRevisionSelection is shared by recorded family context and the primary invariant statement pane. Both use the owner-selected before/after pair or explicit unresolved non-pair; neither browser consumer chooses a head.

**The vocabulary is a closed set of literals, and each union states what none of its members is.**
`ReviewFamilyContextState` is the five-state answer to what the context could say about the recorded
scope: `recorded`, `partial`, `no_family_recorded`, `no_subject_selected` and `unavailable`, and the
file's own comment fixes `no_family_recorded` as a measured zero. `ReviewFamilySideName` is
`before` | `after`. `ReviewFamilySideState` is one snapshot's side of one family context —
`recorded`, `not_recorded`, `not_resolved`, `unreadable` — and the file states that none of the four
is an empty roster. `ReviewFamilyEntryState` is `recorded` | `partial` | `unresolved` | `unavailable`
for a single family entry. The member's own content state is the two-member union on
`ReviewFamilyMember.state`: `recorded` means this page carried that revision's own content, and
`content_not_on_page` means the membership row is recorded and only its content fell outside the
page — and because the server refuses a member whose state and carried content disagree, that field
is the whole truth about the statement.

**`FAMILY_CONTEXT_JOIN_KEY` declares the recorded cross-collection join.**
Its value is `"invariant_revision_id"`, not a display label or path. `ReviewFamilyContextReferences`
now contains only `relationship_union`, `source_inventory`, `join_key` and `detail`; removed
`evidence_links`, `observations`, `assessments` and `applicability` fields are not optional defaults.
`FAMILY_SIDES` is the typed `before`/`after` order. `ReviewRevisionSelectionState` is exactly
`compared | unresolved | added | removed`; `UNRESOLVED_SELECTION_STATES` contains `unresolved`
alone, not the retired wire value `ambiguous`.

**The value tree mirrors the server's models field for field.** `ReviewFamilyGuarantee` carries the
family revision's authored text (`joint_guarantee`), its identities, provenance, payload digest
and the revision state derived for the snapshot that supplied it. `ReviewFamilyMemberSource` carries one
realization claim's `claim_id`, `invariant_revision_id`, `role`, `rationale` and `detail`, with
`path`, `recorded_source_identity`, `observed_source_identity` and `resolution` optional because the
address and the resolution travel together or not at all — the server refuses one without the other.
`role` and `rationale` are **required** strings: the store holds both for every claim and the server
refuses a reference without them, so an optional type would model an unreachable state. Per side and
per claim it also carries the anchor's structured recorded `locator` (optional, travelling with the
address), the required `resolved_ranges` array and the required `locator_state`. Three new declarations
type them: `ReviewSourceLocator` (the server's three locator kinds — `file`, `line_range` with
`start_line`/`end_line`, `symbol` with `language`/`qualified_name`), `ReviewSourceLineRange` (one
one-based inclusive range in the side's exact recorded blob) and `ReviewSourceLocatorState`
(`resolved` / `whole_file` / `unresolved` / `not_observed`). Two claims at one path keep two regions,
and no region is ever read out of `detail`. There is no runtime decoder for this payload — the
transport casts the body to these types. The declarations carry locator facts but implement no
renderer or input authentication here.
`ReviewFamilyMember` carries the membership's exact identities, its optional display fields, its
`state`, its optional `statement`, `applicability`, `lifecycle` and `payload_digest`, its
`essential_conditions`, `exclusions`, the required `other_family_revision_ids`, `sources`, the
optional `movement_reference` and its `detail`. `ReviewReadCounts` carries the read owner's own
eleven counts whole, `ReviewFamilyRosterPage` carries one page's `scope`, `state`, `counts`,
`complete`, `members_total` and optional cursors, and `ReviewFamilyRevisionContext` carries one
side's `state`, optional `family_revision_id`, its `recorded_revision_ids`, optional `guarantee`, its
`members`, `members_total`, optional `page` and its `detail`. `ReviewFamilyContextEntry` binds one
`family_id` to its `selection`, its `before`/`after` contexts, the separately carried `candidates` for unresolved selection, its entry `state` and its `detail`. `ReviewFamilyContext`
closes with the entry list, the four family/membership totals and
`ReviewFamilyContextReferences`.

**The change facts of a tree comparison (MIK-L33, MIK-R33).** `ReviewFamilyContextEntry` gains the optional
`change_kinds: ReviewFamilyChanges`, mirroring `models/knowledge/review_change_kinds.py`. The retired dataset-review mode is not a
current alternative channel. `ReviewChangeKind` (`intent`, `implementation`, `membership`, `unknown`, `unchanged`), `ReviewChangeFact`
(`established`, `not_established`, `unknown`) and `ReviewChangeMark` (the three facts, `text_differs`, `test`,
`unknown`) are the server's literals. `ReviewMemberChange` is one member occurrence keyed by the roster's `member_id`
(the same on both sides, so both revision rows of a revised member read one fact set), with the optional `invariant`
and `authored_position`, the three facts, `proof`, `text_differs`, `range_unresolved`, the server-derived `primary`
and `marks`, and three bounded line lists kept apart: `evidence`, `unknown_reasons` (why the change kind is not fully
known) and `membership_reasons` (why the membership is unknown; the merge round's split). `ReviewFamilyChanges` is
the family's own `guarantee` fact (`intent`, `unchanged`, `unknown`) with its `guarantee_detail`, the optional
`members_total` (absent when it could not be read), the returned occurrences and an optional `detail`. As everywhere
in this file, an omitted field stays `undefined`: a rendering orders, counts and traverses by these facts
(`panels/review/changeTriage.ts`) and never recomputes one. **`ReviewFamilyRosterPage.complete` ends enumeration; it does not say the current page holds every
member.** Counts also include realization items. `primary_items_returned === primary_items_total`
means the selected primary-item population was returned, while `members_total` describes membership
rows. A continued final page can end the walk carrying only its share. The retained server validator
checks cursor/remainder agreement and applies whole-roster cardinality only to a complete first page.

**Two comments in the tree fix a population, not a rendering.** `ReviewFamilyRevisionContext`'s
`recorded_revision_ids` is every revision of that family the snapshot records — a *larger* population
than the revisions a selection reached, because a family revision that cites no member is recorded
and may never have been chosen — and `ReviewReadCounts` is carried whole because the walk's
arithmetic is checked by the owner's own validator and is never restated by a rendering.
`ReviewFamilyRosterPage.complete` is the owner's own `enumeration_complete`, with the server
refusing the two facts of a truncated roster and its cursor disagreeing. `ReviewRevisionSelection`
and `ReviewRevisionSelectionState` are `ICR-R07@v1`'s revision-selection value mirrored here rather
than in `review.ts`, as the shared value consumed by family context and the primary selected-statement pane.
`FamilyMemberRow` is the tree's own row shape: one side plus the member that side recorded.

**`guaranteeComparison(entry)` distinguishes identity/text/one-sided shapes, not final UI truth.**
It reads the two `guarantee` fields and nothing else. When the before side recorded none it returns
`unrecorded` (with the entry's own `detail`) if the after side recorded none too, otherwise
`one_sided` for `after`; when only the after side is absent it returns `one_sided` for `before`;
when both are present it delegates to `twoRecordedGuarantees`. That private helper compares the two
`revision_id` values first. Equal identities yield `unchanged_revision` with the candidate in
`guarantee` and the baseline in `before`. This preserves both snapshots' derived states for the same
revision. Otherwise it
compares `joint_guarantee` text and returns `identical_text` for two distinct revisions whose
recorded text happens to be equal (a revision was authored; the text is what did not move) or
`changed` for two distinct texts. The five shapes are therefore distinct answers about the store,
and `one_sided` records that the helper lacks a second guarantee operand. On tree comparisons,
`FamilyGuarantees.GuaranteeComparisonBlock` first checks `guaranteeTextChange`; changed supplied
wording bypasses this helper's same-ID result. `SubjectReview.SelectedStatement` independently uses
its selected pair and text-first comparison rather than treating this helper as authoritative.

**`memberComparison(before, after)` decides from carried content, and its two "nothing to compare"
answers are different facts.** A side that is `undefined` sends the pair to `oneSidedMember`; so does
a pair in which either member's own `state` is not `recorded`, because comparing a carried revision
against one whose content was not on the page would claim a comparison the store does not support.
Only when both sides carried content does it compare `invariant_revision_id`: equal yields
`unchanged_revision` carrying that one member, different yields `changed` carrying both.
`oneSidedMember` counts the sides whose state is `recorded`: with none carried it returns
`not_on_page` around the one member the page did reach (or a bare `one_sided` when there is no member
at all), and with exactly one carried it returns `one_sided` around both operands. The distinction
the file draws is explicit — `not_on_page` means no side this page reached carried the revision's
content, while `one_sided` means at most one side's content is here and the other side either listed
no row or listed the row without its content — and the value carries no sentence for either, because
only a rendering holding each member's own `state` and the roster page's own completeness may say
which of the two it is. A row missing from a *bounded* page is a row the page did not reach, which is
a different fact from a snapshot that records none.

### Conventions

Declarations are `export type` / `export interface` / `export const` / `export function`; there is no
default export and no class. Every optional server field is declared with `?` and is never given a
fallback value, so an omitted field is `undefined` in the client and a rendering must decide what to
say about it. Server `provenance` and other open maps are typed `Record<string, unknown>` rather than
narrowed into a client shape. The two comparison functions are pure and total over their declared
inputs: they read the values they are handed, return a discriminated union member, and touch no
module state, no clock and no transport. The unions are named types rather than inline literal
parameters, and each carries a comment that states what its members mean and which one is a measured
zero. `data/review.ts` re-exports the five values/functions and the declared family types, including the
change-fact and locator types. The current tree imports the shared `FAMILY_SIDES` order from that
public entry. This module itself imports nothing. Inline prose comments sit above the declaration they explain, and the
header comment names both the packet revision the vocabulary mirrors and the increment that consumes
it.

### Invariants And Boundaries

- **The mirror may not narrow the server's vocabulary.** Five context states, four side states, two
  member content states and four entry states are declared exactly as the server spells them.
- **A field the server omits stays `undefined`.** No default, no coercion and no `??` fallback is
  declared in this file; the absence is data a rendering must state for itself.
- **A measured zero is never an unavailable read.** `no_family_recorded` and `unavailable` are
  separate members of one union, and the file's own comment says which is which.
- **No side state is an empty roster.** `not_recorded`, `not_resolved` and `unreadable` each state a
  different fact in the header, and the roster page beneath a `recorded` side says separately how
  much of it this page carried.
- **The exported join key is `invariant_revision_id`.** It declares the recorded cross-collection
  association, not runtime enforcement and not the removed evidence/assessment owners.
- **Identity, supplied wording and snapshot state are separate.** The helper's `unchanged_revision`
  is identity-based and retains both snapshot operands. Current tree-comparison rendering checks
  changed wording first. `identical_text` records distinct revisions with equal text, while
  `one_sided` lacks the other operand.
- **`memberComparison` carries no sentence.** It answers with a kind and the operands it reached;
  what may be said about a missing side is decided by the caller from that side's own `state` and its
  roster page's completeness.
- **A row without its content can never reach `unchanged_revision` or `changed`.** The carried-state
  guard runs before the revision-identity comparison.
- **One member revision is one subject.** `other_family_revision_ids` is carried so a shared member
  is visible as the same canonical revision beneath every family that records it, not as a copy.
- **The file is a value tree.** It declares no request, resolves no candidate, holds no state and
  imports no module at all.

### Todos

None recorded. The vocabulary is complete for the two comparisons it owns; any rendering rule about
a bounded roster belongs to `FamilyTree.tsx` and `FamilyReviewCenter.tsx`, which read these values
rather than extend them.

The selected revision value additionally carries optional `before_display_version`/`after_display_version` and optional `before_writer`/`after_writer`. `ReviewRevisionWriter` keeps `recorded`, `introduced`, `not_recorded` and `unavailable` distinct, with `owners` and `detail`; omitted side facts stay omitted. These declarations carry server-selected facts and choose no writer or revision in the browser.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The statements below are grounded in repository source only.

No configured domain documentation could be checked.

### Repo-Internal References

Every claim on this card is checkable in the shipped candidate: the header's own statement of what
the mirror may not do, the four state unions, the join key and the two exported values beside it, the
value tree that mirrors the server's models, and the two comparison functions with the shapes they
return. The server module this file mirrors and the two consumers that read these names are cited
beside it, and every anchor in a row occurs inside the range that row cites.

- **The header's own statement of what this file mirrors, the packet revision it mirrors it for, and the rule that a field the server omits stays `undefined` rather than becoming a default.** [1]

- **The five context states, with `no_family_recorded` fixed as a *measured* zero.** [2]

- The two snapshot names, and the four side states none of which is an empty roster. [3]

- The entry's own four-state union. [4]

- **The one join key, held as a value rather than prose because joining on a label or a path would be inventing the association.** [5]

- The family guarantee DTO keeps authored text, snapshot-derived revision state and provenance as separate fields. [6]

- One realization claim's source reference: the address and what the read resolved it to travel together or not at all; required stored role and rationale; the structured locator, this side's resolved ranges and the locator state. [7]

- **The three locator declarations: the server's locator kinds, one resolved line range, and the four locator states with what each one carries.** [8]

- The server rule these states mirror. [9]

- **One recorded membership: the exact member revision, the two member content states, and the shared-identity list.** [10]

- The read owner's own counts, carried whole because the walk's arithmetic is the owner's. [11]

- The roster page carries enumeration-end, primary-item counts, membership total and its own cursors; complete is not whole-current-page cardinality. [12]

- **One side's family revision context, whose `recorded_revision_ids` is a larger population than the revisions a selection reached.** [13]

- The shared owner-selected revision value has compared/unresolved/added/removed wire states; neither family context nor primary statement chooses a head. [14]

- A family entry carries selected pair/non-pair, both contexts, separate candidates and optional returned-member change facts. [15]

- The remaining context-reference fields name source relationships and inventory, the revision join key and detail; removed evidence/assessment/applicability owners are not defaulted back. [16]

- The context itself: its four totals, its references and its stated limitations. [17]

- **`FAMILY_SIDES`: the two snapshots as a value, so a rendering cannot read one side twice.** [18]

- **The tree's own row shape: one member revision as one row, keyed by the revision rather than the association.** [19]

- The exported unresolved-selection list contains unresolved only, distinct from a measured empty roster. [20]

- Five comparison shapes preserve the supplied operands. The same-revision shape keeps the two snapshots' guarantees. [21]
- Same revision, distinct revisions with equal wording and an absent operand carry distinct comparison meanings. [22]
- The pure helper handles absent operands and delegates the comparison when both sides supplied guarantees. [23]
- The helper retains after and before for equal revision IDs. It compares wording when the revisions differ. [24]

- **`MemberComparison`'s four shapes, and the `not_on_page` / `one_sided` distinction that the caller must decide rather than the value.** [25]

- **`memberComparison`: decided from each member's own carried `state`, never from the revision ids alone.** [26]

- The one-sided reducer: how many sides carried content is the question, and a row missing from a bounded page is the page's fact. [27]


- The public entry re-exports the family values/functions and family, change-fact, selection and locator types. [28]


- The optional family_context field remains distinct from a measured no_family_recorded context. [29]

- **The server module this file mirrors, and the packet revision that asked for the vocabulary.** [30]

- The server's own rules the mirror carries across: a guarantee is the family's authored text and the five status dimensions stay separate. [31]




- The change literals and one member occurrence's facts, primary, marks and three reason lists kept apart (MIK-L33). [33]

- One family occurrence: its guarantee fact, its total when readable, its returned occurrences (MIK-L33). [34]

### Cross-Repo References

No cross-repository behavior is implemented in this file, and none is implied by it. The module
mirrors a server module of the *same* repository across the client/server process boundary, so the
one association it carries is an in-repository contract rather than a cross-repo dependency.

No meaningful cross-repo references found.

- Selected revisions carry owner-supplied display versions and writer facts without browser defaulting. [35]


- The tree retains side order and member-row reduction; guarantee rendering lives in FamilyGuarantees and selected statements use their own text-first owner. [32]
