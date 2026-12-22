# mcp/src/agents_remember/certification/diagnostics/store.py

## Governing Overview

[Certification contract overview](../overview.md)

## Purpose

Durable, content-addressed owner of the one stable diagnostic manifest per exact candidate for the CCR-R13 non-certifying diagnostic lane (leaf 260831-CCR-L13, code commit 4ba18bb2). It keeps terminal results and active non-terminal attempts inside one candidate manifest file in an isolated namespace that can never overwrite or satisfy the certifying quality-report manifest (`abandon` at `:187-224` removes the newest non-terminal slot, whether `reserved` or `running`, and can leave an empty manifest). Each mutation writes canonical bytes via the shared atomic writer and compares readback (`_update` at `:228-246`, retrying up to `policy.casRetries` at `:50,234` without an external file lock, so two racing writers can each read the old value and write/confirm in turn rather than guaranteeing serialized read-modify-write or inevitable refusal); terminal results are never deleted, rewritten, reset to not-requested-optional, or mutated into certification.

## Code Commentary

### Logic

- `DiagnosticStorePolicy` (lines 44-50) is the frozen isolation/durability policy: store id, forbidden certifying roots, and CAS retry count (default 5).
- `DiagnosticManifestStore` (lines 53-288) opens one isolated durable namespace per candidate (constructor lines 56-59, `_require_isolated_namespace` lines 273-288 refusing any overlap with a forbidden certifying quality-report root).
- Read surface (lines 63-87): `manifest` fully revalidates the stored candidate manifest, `newest_terminal` returns its newest terminal result, `live_attempt` returns the newest non-terminal attempt, `next_attempt_number` derives the gapless next slot, and `has_attempts` reports attempt presence. Absence is represented by no file and a None read, never by a not-requested-optional marker (note that abandoning the sole non-terminal attempt can leave an empty manifest file with zero attempts).
- Write surface (lines 91-224): `reserve` (lines 91-114) refuses a live in-flight attempt (`diagnostic-already-in-flight`) and enforces the exact next attempt number (`diagnostic-attempt-number-mismatch`); `mark_running` (lines 116-143) advances only the exact reserved slot (`diagnostic-attempt-nonce-mismatch`, `diagnostic-attempt-state-transition`) and read-backs the running record; `publish_terminal` (lines 145-185) requires the exact running attempt (`diagnostic-attempt-not-running`), verifies the draft binds the attempt identity (`diagnostic-draft-attempt-mismatch`, lines 304-334), computes the chain predecessor from the newest retained result, and finalizes one immutable result (`_finalize_result`, lines 370-381); `abandon` (lines 187-224) removes the newest non-terminal slot (`reserved` or `running`, failing closed with `diagnostic-attempt-not-abandonable` / `diagnostic-attempt-not-newest` otherwise), may leave an empty manifest when no earlier attempts remain, and never erases or rewrites a terminal result.
- `_update` (lines 228-246) replaces canonical bytes with the shared atomic writer and compares readback against the written bytes, retrying up to the policy limit and raising `diagnostic-manifest-cas-collision` only if readback differs on every attempt (without a cross-process lock, two writers can both read the old manifest and overwrite/confirm sequentially).
- `_read_manifest` (lines 248-264) fails closed (`diagnostic-manifest-corrupt`) on corrupt, non-object, or digest-invalid stored payloads.
- State-transition helpers (lines 337-367) allow only reserved-to-running and running-to-terminal and re-digest the mutated attempt.
- Manifest builder and canonical bytes (lines 397-420) render sorted compact JSON with the schema `diagnostic-run-manifest/v1` constant (line 40).

### Conventions

All refusals raise `CertificationContractError` with typed finding code/path/detail. Every manifest file lives under a content-addressed candidate directory (lines 269-271) so candidates are fully isolated.

### Invariants And Boundaries

- One candidate manifest file holds immutable terminal results; earlier terminal records are never deleted, rewritten, or promoted (`abandon` removes only the newest non-terminal slot, which may be `reserved` or `running` and can leave an empty manifest).
- The store namespace can never overlap a certifying quality-report manifest root.
- `_update` performs atomic byte replacement with readback verification (retrying on readback mismatch; it does not take an external lock to serialize concurrent read-modify-write callers).
- Before any attempt is written the lane is absent (no not-requested-optional marker); abandoning the sole non-terminal attempt leaves an empty manifest.
- Only the exact running attempt may publish a terminal; only the newest live slot may be abandoned; no double terminalization.

### Todos

None.

## Evidence

### Docs References

No Domain Documentation source is configured for this memory root. CCR-R13@v2 (frozen digest f0387b1627c5e8f48073b55d40dc362065e46943c5688f0f863fddb480770d3a) requires one stable diagnostic manifest per exact candidate in an isolated namespace; task artifact paths are not repo-relative citations, so the clause is recorded as prose.

- The store must keep one stable manifest per exact candidate that never overwrites or satisfies the certifying quality-report manifest. [1]

### Repo-Internal References




- Atomic byte replacement with post-write readback compare uses the shared kernel atomic writer. [2]

- Digest helpers and typed findings come from the certification contract foundation. [3]
- The store revalidates the frozen records defined in the diagnostics models. [4]



- The run controller publishes attempt and terminal results exclusively through this store. [5]




### Cross-Repo References

No cross-repository implementation boundary is owned here.

- The store is filesystem-local and repository-neutral; no Dagger, service, or external store is touched. [6]
