# mcp/tests/test_sync_scripts.py

## Governing Overview

[overview](overview.md)

## Purpose

Convergence guard for the skill projection: `skills/` is the only source, and every declared packaged
copy is its byte image. The current generated target is the packaged runtime skills tree, served as package resources. Canonical skills and each declared target must carry the same authority boundary; an installed harness or coordination-root skill tree is not a current distribution surface.
`scripts/sync-skills.py` retains the projection helpers. The public renewal command refreshes
the declared copies, and this module defines their convergence checks.

## Current source account

The projection guard's `PROJECTED_BOUNDARY_CLAUSES` table (test_sync_scripts.py:123-141) carries five reach markers: two from core/acceptance.md ("A canonical terminal or finalizer outcome of `completed` means only that the provider turn ended normally." and "On wake, the current gate owner opens and validates the required artifact, candidate identity, evidence and acceptance envelope before advancing lifecycle state."), the core/every-role.md completion marker ("Completion != acceptance:"), the roles/worker.md restrictions ("No role starts, Reviewer/Curator acts, memory/status edits, closeout, commit/merge/push/publish or requirement/packet rewrites.") and one from `reference/writing/technical-english-profile.md`: “Clearer wording is not proof that meaning was preserved.” The manager deliverable-inspection and worker parent-report-notice clauses stay out under the retired-wording register (test_sync_scripts.py:116-120). The writing-profile marker is a reach check for guidance, not another completion-truth owner or a semantic validator. Canonical and all declared generated targets must retain each marker; the seeded negative control shows a packaged copy that lost the `roles/worker.md` row is named (test_sync_scripts.py:626-644). Copy/swap recovery and exact inventory guards remain.

## Code Commentary

Declaration/profile cases project a synthetic skill target into the generated-skills input and recompute the digest without changing other modeled profile content. The byte projector leaves its input profile file unchanged. A temporary two-target normal-sync matrix rejects missing, invalid-JSON and digest-mismatched profiles before any target mutation; the valid arm asserts projected profile bytes and canonical copy digests. The inventory and boundary loops call `skill_targets()` rather than a fixed `TARGETS` tuple.

### Logic

Four readings and the cases that defend them:

- **Every declared copy equals `skills/` byte for byte**, in this checkout, with no pytest-only
  invocation required — `CanonicalProjectionConvergenceTests` reads every declared packaged target and names the
  repair command that fixes each drifted path.
- **The drift reader itself can still fail** — `CanonicalProjectionConvergenceTests.test_the_drift_reader_still_reports_every_disagreement`
  (566) hand-edits, deletes and adds files in a throwaway tree and requires all three failure kinds to be
  reported. `ReplaceTreeSequenceTests` (438) characterizes the copy-then-swap sequence at the two places
  it can fail, including the rename interruption (`RenameInterruption`, 261).
- **The declared inventory is the certified one** — `DeclaredProjectionInventoryTests` requires the
  script's declaration-backed `skill_targets()` to equal the paths `mcp/certification-profile-v1.json` declares as the
  `generated-skills` generated input, so a target silently dropped from the script fails.
- **The corrected boundary clauses reach every copy** — `BoundaryPropagationTests` (598) re-asserts every
  `PROJECTED_BOUNDARY_CLAUSES` row against canonical **plus** every declared packaged target through
  `boundary_locations()` / `boundary_surface_texts()` / `missing_clause_locations()`, and
  `test_a_clause_missing_from_one_...` (626) selects the `roles/worker.md` restrictions row, gives every
  location an in-memory text carrying it, replaces one packaged location's text with a clause-free one and
  requires exactly that `<copy>/roles/worker.md` to be named, proving the reach case bites without touching a real copy.

`BoundaryClause` (103) is deliberately a **reach** table, not a second vocabulary: *which* clauses each
surface owes is the doctrine guard's subject (`mcp/tests/test_lifecycle_turn_truth_doctrine.py`), and
this table quotes that module's shipped wording rather than paraphrasing it, so the two guards cannot
drift into two spellings of one boundary.

### Conventions

- The canonical tree is read from the checkout (`CANONICAL_SKILLS_PATH`), and each target is compared
  byte for byte — no hashing shortcut that would let a whitespace-only drift pass.
- Failure messages name the repair command (`REPAIR_COMMAND`), because the reader's next move is to run
  it rather than to hand-edit a copy.
- Temporary trees are throwaway; the staging/retired suffixes (`.ar-sync-new`, `.ar-sync-old`) are the
  script's own and are asserted rather than assumed.

### Invariants And Boundaries

- **A generated copy is never hand-edited.** Edit the canonical sources and run
  `mcp/.venv/bin/python scripts/renew-instructions.py` to refresh the declared copies.
  The convergence case reports hand-edited copies as drift.
- **The projection table quotes the doctrine guard's own shipped wording.** A row whose surface or
  marker stops matching the canonical tree and every declared packaged target still fails; re-pointing the table is a
  data change and never a loosening of the reach.
- **Clause reach is not clause meaning.** This module proves a clause arrived; it does not decide what
  the clause should say. Loosening a row here to make a copy pass would defeat the guard's purpose.

## Current scoped contract

The writing-profile marker is included in `PROJECTED_BOUNDARY_CLAUSES`, so the positive canonical/generated-copy reach loop checks that document too. The seeded missing-copy case explicitly selects the `roles/worker.md` restrictions row; it is not a separately seeded writing-profile negative control. The two `core/acceptance.md` markers, the `core/every-role.md` completion marker, the Worker restrictions row and the retirement exclusions remain. Executed reach checks would establish declared propagation, never equivalence of any rewritten invariant.

## Evidence




### Docs References

No Domain Documentation source is configured for this repository; both sides of the comparison are
repository-owned files.

No configured `Domain Documentation` source applies; the subject is the repository's own projection script and its declared targets.

### Repo-Internal References

### Cross-Repo References

No external repository boundary is exercised; the declared targets are this repository's own packaged skill projection.

No meaningful cross-repo references found.


### Repo-Internal References (continued)

- The writing-profile marker participates in the positive canonical/copy loop; the seeded missing-copy case selects the `roles/worker.md` restrictions row, not the profile. The two `core/acceptance.md` markers, the `core/every-role.md` completion marker, the Worker restrictions row and the retired omissions remain. [7]


- The projection mechanism whose behavior this module pins. [1]
- The generated-skills profile scope and declaration select the single MCP package tree from canonical skills. [2]

- The doctrine guard that owns which clauses each surface owes, whose wording this table quotes. [4]


- The projected current acceptance and Worker boundaries retain their canonical owners and must reach every declared package copy; this is propagation evidence rather than a second meaning definition.



- The boundary clauses are checked across canonical skills and every declaration-backed package target; synthetic missing-copy controls keep their original facets. [3]

- The projected current acceptance and Worker boundaries retain their canonical owners and must reach every declared package copy; this is propagation evidence rather than a second meaning definition. [5]


- Declaration-backed targets, pure profile projection and the normal-sync prevalidation matrix preserve unrelated profile fields and refuse bad profiles before target mutation. [6]
