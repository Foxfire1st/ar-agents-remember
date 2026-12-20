# mcp/src/agents_remember/worktrees/integration/closeout/curator_coherence_publication.py

## Governing Overview

[closeout integration overview](overview.md)

## Purpose

Owns status, prepare, publish, and validate dispatch plus crash-safe, idempotent compare-and-swap
publication of curator-coherence generations and optional attempt snapshots. Since KS-R24@v1 the
`prepare` response also **states the complete publication input set**, derived from the request model's
own member declaration rather than from a second handwritten list. Since KS-R23@v1 it also resolves a
bare leaf-document caller name against the addressed contract, names the demanded path shape in the
refusal that rejects one, and copies the bound memory-quality attestation into the surviving task tree
beside the record.

## Code Commentary

### Logic

After exact judgment admission and predecessor checks, `_publish_with_manifest` retains the original judgment bytes through the existing custody owner, copies the bound attestation, builds the record/report, rechecks the contract, predecessor, live source observation, and recorded judgment currentness (`require_recorded_judgments_current`) before writing the immutable generation (`_publish_generation`). It then re-observes the live source (`observe_curator_coherence_source`) and runs `validate_candidate_curator_coherence` (generation integrity plus live currentness including recorded judgments and knowledge gate) and a final predecessor check **before** optional snapshot creation and canonical pointer replacement. Alias, foreign-path, or corrupt-evidence rejection leaves the prior canonical authority intact. Live source and original-input checks remain part of the CAS window.

`prepare` delegates envelope and canonical digest helpers to `curator_coherence_prepared.py`, writes the complete candidate set (carrying both `candidateSetDigest` and `preparedBindingDigest`) and its reading projection beside the enclosure reports,
and answers with kind counts, `candidateSetDigest`, `preparedBindingDigest`, and locations; it does not enumerate candidate material on
the wire. Its summary refers callers to `candidatesPath` instead of repeating the absolute candidate JSON path inline, keeping deep-root answers within the 850-token bound while preserving `publication_input_statement()` unchanged. The prepared candidate JSON's `expected` object preserves optimistic-concurrency identities
and the raw stable-authority predecessor digest. The prepare response and its full-result log
retain counts, the candidate-set digest, `preparedBindingDigest`, and file locations; they do not carry those expectation
values. Read the prepared JSON (or pass `expected_prepared_binding_digest` from `prepare`) before composing publication. Its publication statement is derived from the request model,
not a second handwritten input list: it names the
per-candidate judgments and every publication member, and marks the two members it does not derive
(`semantic_requirement_revision`, `delivery_attempt`) as caller-supplied delivery identities. The text
is a pure function of that declaration, so a member appended to it reaches this response with no edit
here. `prepare` still invents neither identity and the response still carries no value for either.
`publish` accepts inline collections or one JSON `judgments_file`. Explicitly supplying either
collection inline as well as the file, including an empty list, refuses duplicate sourcing.
The file owner reads once under regular-file/byte bounds and validates the same models and collection
limits; the exact file digest accompanies the result. Status projections leave full publication
and validation material in detail, without changing generation integrity or CAS checks.
`publish` delegates input preparation to `_prepare_publish_inputs` (resolving optional `expected_prepared_binding_digest` via `curator_coherence_prepared.resolve_prepared_publish_request` to load the prepared envelope, expand the six `expected_*` headers, and enforce agreement with any explicit headers; parsing inline or file-sourced judgments via `_resolve_judgments_input`; validating caller-supplied expectations via `_require_expected_observation`; re-verifying the live binding digest via `require_live_prepared_binding_digest` **before** `_require_payload_bounds`, `exact_curator_judgments` with optional `expected_evidence_digests`, `_authorized_publisher`, and `_exact_review_assessments`), then executes idempotent replay/predecessor checks and `retain_judgment_evidence` (where `curator_coherence_judgments.py::retain_judgment_evidence` verifies each evidence digest). It then copies the attestation (`_publish_attestation_copy`), builds the candidate record (`build_curator_coherence_record`), rereads the contract to recheck predecessor, source identities, and recorded judgment currentness (`require_recorded_judgments_current`), and installs the deterministic content-addressed record/report directory (`_publish_generation`). It next re-observes the live source (`observe_curator_coherence_source`), runs `validate_candidate_curator_coherence` (verifying generation integrity first via `curator_coherence._validate_authority_against_generation`, then `_require_record_current` checking recorded judgments, quality binding, exact candidate match, and `_require_knowledge_gate`) and a final `_require_predecessor` check, and only afterward optionally freezes the attempt snapshot (`_publish_snapshot`) and atomically writes the stable canonical pointer (`atomic_write_text`), reusing the validated generation in `_validated_payload(..., state="published")`. This route takes no task publication lock or CAS mutex.
Before closeout, `_status` first observes the live source and returns `state="source-not-ready"` if source readiness fails, returning `state="absent"` when the source is ready and no canonical authority file exists, whereas `_validate` delegates directly to `require_current_curator_coherence` and refuses an absent authority; when live authority validates, `_validated_payload` attaches `closeoutReady: True` strictly when `state in ("valid", "current")` (with zero `memory_quality_check` caching). After completed closeout, `_closed_out_answer` answers `closed-out` (omitting `closeoutReady`) with the recorded code/memory commits and record digest without comparing the live tree when a retained authority loads cleanly; without a retained authority `_closed_out_answer` returns `None`, so `_status` falls through to source-readiness / `absent` while `_validate` still requires an authority. This historical response is not current readiness or integration acceptance. Publication fingerprints contain all semantic input, so exact retries converge even after a crash left a generation but not the pointer.

`curator_coherence_record_builder.build_curator_coherence_record` builds the immutable record's `curator-coherence/v1` dependency
declaration from the observed code/memory candidate trees, task-topology fingerprint,
digest-bearing task intent, attestation and report digests, every judgment evidence digest, and the
predecessor authority digest — so the published generation is a declared content-addressed consumer
of exactly its inputs cit:([`build_curator_coherence_record`], mcp/src/agents_remember/worktrees/integration/closeout/curator_coherence_record_builder.py:32-76).

### Conventions

Intended publisher policy is the exact leaf curator or consolidator, the owning sprint architect, or — for a task of a master that no sprint commands — a caller at that master. In code, `_authorized_publisher` selects the expected document ref from the declared `caller.role` (`_LEAF_PUBLISHER_ROLES = {"curator", "consolidator"}` selects the leaf; any other declared role selects sprint or master) and checks the resolved `task_document_ref` via `_resolve_caller_ref` without authenticating the role label itself. Content-addressed generations are immutable; a byte collision is a developer-decision failure rather than overwrite permission.
Dependency declarations are built with the shared evidence-dependency encoding, exactly as the
currentness validator re-derives them.

### Invariants And Boundaries

- The stable authority is written only after a complete generation and final CAS checks.
- No partial generation can become live.
- Malformed predecessor bytes are replaceable only through an exact prepared digest.
- No clock value enters canonical content, preserving retry identity.
- Snapshot naming uses delivery attempt plus record digest; it cannot version the requirement.
- Publication never invents semantic judgments, and `prepare` never invents a delivery identity: it
  states that the caller must supply them.
- The `prepare` text is derived from the request model's `PUBLICATION_MEMBERS` declaration, never from a
  copy that can drift out of step with the validator.
- The declared dependency set is part of the generation installed under CAS: it binds the published
  record to the exact candidate, topology, intent, attestation, and evidence inputs, and no
  unrelated change can stale it.

### Todos

None recorded.


### Validate-Before-Swap `publish_curator_coherence` and Exact `WriteManifest`

`publish_curator_coherence` accepts optional `expected_evidence_digests` (without altering `CuratorCoherenceRequest`) and returns `CoherencePublicationResult` (`CoherencePublicationOutcome`, `WriteManifest`, payload, problems, error). `_publish_with_manifest` calls `_prepare_publish_inputs` (forwarding `expected_evidence_digests` into `exact_curator_judgments`), runs `validate_candidate_curator_coherence` before snapshot creation or live canonical pointer swap, reuses the validated generation in `_validated_payload` so no post-swap read can convert a live swap into `VALIDATION_FAILED`, and records only newly written external evidence, attestation, generation, snapshot, and canonical paths across publication, refusal, and zero-write replay.

## Evidence

- Completed closeout answers recorded identities without a live-tree comparison. [11]


- Preparation files the exact candidate set and reading rendering. [9]



### Docs References

No external documentation governs this local transaction.

The publication transaction is repository-owned.

### Repo-Internal References

- The public action dispatcher keeps one tool surface. [1]

- The prepare response composes its summary from the request model's publication declaration and refers callers to `candidatesPath` instead of repeating the absolute path inline. [2]


- The statement prepare carries, defined on the request-model route rather than here. [3]



- Immutable generation installation is directory-atomic and collision-safe. [5]
- Attempt snapshots point at immutable generation artifacts. [6]

The following declarations carry the changed boundary.




- The prepare test checks the complete publication member list and caller-supplied identities; a second test adds a declaration member and checks that both messages follow it. [12]

### Cross-Repo References

No meaningful cross-repository reference applies.

Publication takes no task publication lock or CAS mutex.

## MCAR-L03 Pair-Bound Publication

The immutable record, observation identity, publication fingerprint, CAS race check, prepared candidate JSON, and validation checklist all bind the exact code/memory pair. A pair change therefore invalidates publication and idempotent replay even when candidate files are otherwise valid. By contrast, wire summary responses from `_prepare` and `_validated_payload` report state, counts, digests, and record/report locations rather than repeating the full pair object inline.

## 260831-CCR-R03 Dependency-Declared Publication

Publication now stamps the record's `curator-coherence/v1` dependency declaration from the exact
observed inputs before CAS installation (worker handover:
notes/reports/260902-CCR-L03-worker-delivery.md).

## KS-R24@v1 Prepare States The Publication Inputs

`_prepare` composes its summary from `publication_input_statement()`, so the prepared response states
the inputs `publish` requires instead of only the judgments. The shipped sentence named the judgments
and stopped; a caller who followed the documented `prepare` → supply a judgment per candidate →
`publish` flow supplied the seven members `prepare` echoes, was refused, re-read `prepare`, learned
nothing, and could only discover the ninth and tenth members by reading the validator — which is how
two leaves of this master recorded a wrong impossibility claim against the tool
(`notes/DISCLOSURES.md` D-11).

Two properties of the text matter and both are asserted by cases in
`mcp/tests/test_curator_coherence_publication_discoverability.py` (the current surviving assertions):

- **It is derived, not copied.** The statement reads the request model's `PUBLICATION_MEMBERS` at call
  time; a member appended to that declaration appears in the response with no second edit here.
- **It attributes the two identities to the caller.** `semantic_requirement_revision` and
  `delivery_attempt` are statements about the delivery attempt and stay the caller's to author, so the
  text marks them as caller-supplied delivery identities `prepare` does not derive from the observation
  it returns. `_prepare` still returns no value for either and cannot publish on its own; `_publish` is
  untouched by this requirement and only the summary string changed in this module.

## KS-R15@v1 Assessment Publication And Evidence Bytes

The publication path now accepts the assessment collection and publishes its cited bytes, and the two
additions are wired so that neither can succeed half-way.

`_exact_review_assessments` stamps authorship from the **resolved caller** — the declared role and canonical document ref that `_authorized_publisher` resolved for this publication — onto each submitted revision, so the stored record's author is whatever the publication path supplied and never separate assessment-level caller text. `_published_evidence_bytes` publishes
each assessment's cited bytes to the task-root destination
`<task_root>/notes/reports/evidence/<assessment_id>/<filename>` through
`curator_assessment_evidence.publish_assessment_evidence_bytes`, which **opens every byte again before
it returns**; a failed read-back is a blocked state carrying the destination, the expected digest and
the observed state, and it is never reported as published.

The record's own edge to a stored assessment is written from this side, which is why the assessment's
binding never declares the record it lives in. Publishing an assessment leaves the shipped exact-
coverage obligation `_judgments_cover_candidates_exactly` exactly as it was: the assessment collection
is content beside `judgments`, and the coverage rule still relates judgments to source candidates and
nothing else.

## KS-R23@v1 The Caller Refusal States The Shape It Demands

D-26 measured the cost of leaving the caller's path shape unsaid: `caller.task_document_ref.path` has to
be the task-root-relative document path (`<task-slug>/<leaf-document-file>`), and nothing said so — not
the refusal, not `status`/`prepare`, not the contract — so the only way to learn it was the refused call
the schema exists to prevent.

Three things changed, and the third is what makes the first two safe.

- `_CALLER_PATH_SHAPE` declares the demanded shape once, beside the function that refuses on
  it. `_caller_refusal_detail` composes the refusal from it: the shipped sentence —
  `publish requires the exact leaf curator or consolidator, or the owning sprint architect` — is kept and followed by the
  shape **and this contract's exact expected value** (the canonical `path` in its `repository`, and the
  bare file name that is equally acceptable), plus the value actually received, so the correction is
  readable without a second refused call.
- `_authorized_publisher` separates declared-role target selection (`_LEAF_PUBLISHER_ROLES = {"curator", "consolidator"}` expects the leaf ref; any other declared role expects sprint or master ref, without authenticating the role label itself) from bare-name ref resolution (`_resolve_caller_ref`), returning the **resolved** `DeclaredCaller`, and any refusal carries `expected`/`observed` (role plus both refs), which `application/curator_coherence._domain_refusal` projects onto the wire.
- `_resolve_caller_ref` resolves a **bare** file name (no `/`) against the addressed
  document, and only when the repository matches and the name is exactly that document's own file name.
  The contract already identifies the leaf unambiguously, so that name cannot mean another document; a
  bare name for any other document is refused rather than resolved.

The resolved caller is what the record and the assessments carry: `_prepare_publish_inputs` resolves `caller` via `_authorized_publisher` and passes it to `_exact_review_assessments`, and `_publish_with_manifest` passes that resolved `caller` to `build_curator_coherence_record`, whose `publishedBy` is `f"{caller.role}@{caller.task_document_ref.key}"` built from the **resolved** ref in `curator_coherence_record_builder.py` rather than
the caller's spelling. A successful bare-name publication therefore carries the canonical identity in
the record and in an assessment's author alike, and `publish` admits the exact leaf curator or consolidator, the owning sprint architect, or — for a standalone master — a caller at that master; the shipped refusal sentence keeps its sprint wording.

## KS-R23@v1 The Bound Attestation Survives The Enclosure It Is Bound In

The same cleanup that closes the standalone `validate` window — `lifecycle_finalize_task`'s automatic
collection of the enclosure root — destroys the evidence a publication binds to: the record's
`attestationPath` is enclosure-local, `os.path.exists` is False for it on every landed leaf, and
`attestationSha256` therefore committed to bytes recoverable nowhere.

Publication now copies those exact bytes into the surviving task tree and records the path on the
record. `_publish_attestation_copy` reads the bound file, **re-verifies the bytes against
`observation.attestation_sha256`**, and writes the content-addressed copy
(`CuratorCoherencePaths.attestation_copy` — `<leaf>/attestations/<sha256>.json`, the location the
resolver card names) through `_write_fsynced` + `atomic_replace`, reclaiming the temporary on any
failure. It runs inside `_publish_with_manifest` before `build_curator_coherence_record`, its task-relative path rides
`RecordPublication.attestation_copy_path`, and it is recorded as
`CuratorCoherenceRecord.attestationCopyPath`. Three typed refusals guard it, none of which existed
before: `curator-coherence-attestation-unreadable` (the bound file, or an existing copy, cannot be
read), `curator-coherence-attestation-stale` (the bytes moved between observation and the copy, reported
with both digests) and `curator-coherence-content-address-collision` (a content-addressed path already
holds different bytes).

The record is therefore not asked to stand in for the attestation's content: the bytes a reader would
have read are still readable, and a second publication over unchanged bytes reuses the same immutable
copy instead of rewriting it.


- Record construction binds the declared dependency set through the shared record and dependency builders. [7]

- Publication prepares inputs (including optional `expected_evidence_digests` verification), checks contract, predecessor, candidates, and recorded judgment currentness before generation install, then re-observes source and validates the candidate generation before snapshot and canonical pointer replacement. [4]
- Full generation integrity and live currentness are validated via `validate_candidate_curator_coherence` before snapshot creation and canonical authority replacement. [8]
- Optional file-sourced judgments retain exact-set, evidence, and CAS validation through `_prepare_publish_inputs` and `_publish_with_manifest`. [10]
- `publish_curator_coherence` and `_publish_with_manifest` forward optional `expected_evidence_digests`, validate before swapping the live pointer, reuse the validated generation in the response, and emit exact external `WriteManifest` paths. [13]
