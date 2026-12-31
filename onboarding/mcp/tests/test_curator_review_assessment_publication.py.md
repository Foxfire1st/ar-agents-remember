# mcp/tests/test_curator_review_assessment_publication.py

## Governing Overview

[tests overview](overview.md)

## Purpose

**The integration population for `KS-R15@v1`'s publication route, the evidence-byte destination and
the read-back.** The suite uses a real external-memory leaf enclosure built by the shared lifecycle
fixture. It combines production publication/read-back cases, direct evidence-byte helper checks,
and request/record-model validation. A model refusal is evidence about the model's accepted shape;
an application refusal code is asserted only by the cases that call `curator_coherence_tool`.
Nothing here re-implements the publication path or fakes a contract. Since `260915-KS-L23`
it is also the integration population for the route's **caller address** (item 19) and for the
durability of the attestation a publication binds (item 18's second half).

The load-bearing properties:

- the `knowledgeReview` surface's source — the record's own assessment collection — is written through
  the `curator_coherence` `publish` action and read back from the canonical authority on disk;
- each cited evidence byte is opened **by the task-root-relative path recorded on the assessment** and
  verified against its recorded digest, which is the read-back the requirement asks for and the
  record's own digest cannot substitute for;
- the survival read-back still resolves after the enclosure's `reports` directory — the one directory
  terminal cleanup removes for a leaf contract — is gone;
- the caller's document reference is resolved to the canonical identity the record and an assessment's
  author carry, or refused with the shape **and** the exact value this contract expects;
- the attestation the record commits to is readable **after** the enclosure's `reports` directory is removed,
  by the copy path the record itself carries;
- the shipped exact-coverage obligation `_judgments_cover_candidates_exactly` is untouched by a record
  that carries assessments.

## Code Commentary

### Logic

**Five** test classes contain **23** test definitions by AST inspection (without pytest collection or execution):

- `TestPublishedAssessment` — an assessment publishes to the canonical authority and reads back; the
  stored author is whatever the publication path supplied; cited evidence bytes are read back by their
  recorded path and digest, and their size is checked against the fixture content; the recorded bytes survive removal of the
  enclosure `reports` directory; publishing an assessment does not disturb the exact-coverage
  obligation; a leaf with no assessment publishes and reports `none-recorded`.
- `TestReadStatesOverAStoredCollection` — a measured move marks the stored assessment stale and keeps
  it readable; `unresolved` is reported as its own state rather than as a clearance. Missing, empty or incomplete measurements report `not-measured`; a complete matching measurement reports `current`.
- `TestAssessmentRefusals` — the author-supplying case constructs `CuratorCoherenceRequest` and
  asserts `ValidationError` containing `authorRef`; it does not call the application publication
  boundary or assert a returned refusal code. Separate `_tool_publish` cases assert application
  refusal codes and byte-identical canonical authority. Direct evidence-byte helper cases check
  invalid destinations, digest mismatch, published copies and post-publication absence. The case `test_a_citation_naming_a_worktree_file_is_published_to_the_surviving_tree` belongs to this class: it publishes a `code:feature.txt` citation into the surviving task tree and requires the published text to equal the fixture’s `cited bytes\n`.
- `TestPublisherCallerAddress` (class `:784-857`, case bodies `:797-857`) — item 19's two cases. A **bare** leaf-document file name
  that names the addressed document publishes, and the stored record's `taskDocumentRef.path` and
  `publishedBy` carry the canonical `<task-dir>/<leaf>.json` rather than the caller's spelling. A bare
  name for a **different** document is refused through the application boundary
  (`curator_coherence_tool`), and the case asserts `curator-coherence-caller-refused`, the demanded
  shape `<task-slug>/<leaf-document-file>` **and** this contract's exact canonical path in the detail,
  plus the `expected`/`observed` refs. Red if resolution is removed, if the refusal names nothing
  again, or if a bare name for another document starts being accepted.
- `TestAttestationDurability` (class `:912-965`, case bodies `:921-965`) — item 18's second half. The bound attestation is copied
  into the surviving task tree; the case then removes the enclosure's `reports` directory — the thing
  finalize reclaims — and reopens the copy **by the path the record carries**, re-verifying its digest
  and asserting the recorded source-candidate list equals the attestation's own. The second case pins
  that a re-publication over unchanged bytes reuses the same content-addressed copy rather than
  rewriting an immutable one. Red if the copy is not written, not recorded, not the bound bytes, or if
  the enclosure path is the only one that works.

The module-level helper `_tool_publish_bare_name` (`:860-894`) drives the refusal case through the
application boundary rather than the domain function, so the asserted code is the code a caller
receives.

The module also writes the canonical leaf document and its passing route review in a `_leaf_document`
fixture, because the coherence route resolves the terminal leaf document and a contract alone is not
enough. There is no `test_`-prefixed re-implementation of anything: the fixture builds real state for
the production path to drive.

### Conventions

- The cases stand up real repositories and an external-memory enclosure.
- The lifecycle catalog declares its contracts and artifacts in `mcp/tests/evidence-lifecycle.toml`; derive current counts from the catalog rather than pinning them in this card.
- `_tool_publish` and `_tool_publish_bare_name` reach the **application** boundary
  (`curator_coherence_tool`) for returned refusal-code assertions. The author-field case instead
  checks request-model `ValidationError`; direct evidence-byte cases inspect
  `AssessmentEvidenceBlockedError` from the domain helpers. These assertion classes are distinct.

### Invariants And Boundaries

- **Survival is read back, never asserted.** The post-cleanup case removes the enclosure `reports`
  directory, asserts it is gone, and only then opens the recorded bytes.
- **The record's own digest is not the bytes' read-back.** Each byte is opened by the path recorded on
  the assessment and compared to the digest recorded beside it.
- **Application publication refusals leave the authority byte-identical.** The no-evidence,
  duplicate-identity and unresolved-citation cases compare the canonical file before and after
  `_tool_publish`; the author-field and evidence-byte helper refusals assert their own model/domain
  errors instead of that publication read-back.
- **Exact coverage is a preservation boundary.** The case asserts the shipped obligation still refuses
  a mismatched judgment set on a record that carries assessments.

## Evidence

- The `integration` lane selects `mcp/tests/test_curator_review_assessment_publication.py`. [1] [2]
- The publication wiring the cases drive, including the exact-coverage obligation they leave untouched. [4]
- The destination/read-back helpers and the `TestAssessmentRefusals` worktree-citation case keep the cited bytes in the surviving task tree. [5]
- The record's assessments collection that the publish action accepts holds each assessment identity once, a rule kept separate from judgment-to-candidate coverage. [6]

- The lifecycle catalog lists this module as an exact consumer of `mcp/tests/_user_settings_guard.py` (`evidence-lifecycle.toml:65, 275`).








- The lifecycle catalog lists `mcp/tests/test_curator_review_assessment_publication.py` among the exact consumers of `mcp/tests/curator_coherence_test_support.py` (`:1445`) and `mcp/tests/fixtures/repository_profiles/node/package-lock.json` (`:3071`). [8]

