# mcp/src/agents_remember/worktrees/integration/closeout/curator_coherence_prepared.py

## Governing Overview

[closeout integration overview](overview.md)

## Purpose

Owns fail-closed prepared candidate-set artifact I/O, canonical digest computation (`candidateSetDigest` and `preparedBindingDigest`), and three-way publish-header resolution for digest-bound `curator_coherence(publish)` calls without weakening explicit six-header callers.

## Code Commentary

### Logic

- Declares `CANDIDATES_FILE_NAME` (`curator-coherence-candidates.json`), `CANDIDATES_RENDERING_NAME` (`curator-coherence-candidates.md`), `CANDIDATES_FILE_SCHEMA` (`ar-curator-coherence-candidates/v1`), bounded read ceiling `PREPARED_CANDIDATES_MAX_BYTES`, and `PreparedCandidateSummary`.
- `canonical_json_bytes`, `candidate_set_digest` (candidate list alone), `prepared_expected_dict` (all six `expected_*` bindings), `prepared_binding_digest` (`sha256(canonical_json({expected, candidates}))`), and `candidates_by_kind` are shared between `prepare` and `publish`.
- `resolve_prepared_publish_request` returns requests unchanged when `expected_prepared_binding_digest` is omitted (preserving explicit six-header compatibility). When supplied, `_load_prepared_envelope` opens the enclosure's prepared artifact with `O_NOFOLLOW` regular-file and byte-budget checks, validates strict Pydantic schema `_PreparedCandidatesEnvelope`, checks contract/leaf identity, candidate uniqueness/counts, and internal `candidateSetDigest` + `preparedBindingDigest` integrity; `_require_prepared_digest_matches` verifies the requested binding digest and live candidate set; `_require_explicit_headers_agree` refuses any conflict with explicitly passed `expected_*` headers; and the resolved request carries all six bindings into downstream CAS checks.
- `require_live_prepared_binding_digest` recomputes `preparedBindingDigest` from the live observation and resolved predecessor at publish time, failing closed (`curator-coherence-prepared-binding-stale`) on any drift across the six bindings or candidates (including zero-candidate leaves).

## Relationships

Consumed by `closeout/curator_coherence_publication.py` (`_prepare`, `_write_candidate_set`, `_render_candidate_set`, `_publish`, `_observation_payload`, `_json_bytes`). Verified by `mcp/tests/test_l2_it2_coherence.py`.

## Evidence

- `candidate_set_digest`, `prepared_expected_dict`, and `prepared_binding_digest` compute canonical candidate-only and six-binding-plus-candidate SHA-256 digests. [1]
- `resolve_prepared_publish_request`, `_load_prepared_envelope`, and `_require_explicit_headers_agree` enforce bounded regular-file reads, strict envelope and digest verification, and explicit-header conflict checks. [2]
- `require_live_prepared_binding_digest` re-verifies the full binding digest against live observation before publication proceeds. [3]
