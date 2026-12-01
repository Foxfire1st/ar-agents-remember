# dashboard/src/test/fixtureOverrides.test.ts

## Governing Overview

[dashboard/src overview](../overview.md)

## Purpose

The proof that `fixtures/overrides.ts` does what its header claims — and the companion to `wireFixtureGuard.test.ts` for **the one impossible fixture no guard RULE can see**.

The header states the division precisely. `wireFixtureGuard.ts` measures property NAMES: it catches a field the mirror never declared, an `any` with no shape at all, and every syntactic way of opting out. It cannot catch a fixture whose names are all correct and whose VALUE is `undefined` on a field the server always sends. `enclosure({ repoName: undefined })` has correct field names and no cast or suppression, yet asks a required wire field to be absent. The retained probe uses this enclosure call; conversationPage/conversationWire are removed and supply no current fixture coverage.

**And it runs over the guard's virtual program precisely BECAUSE that program does not set `exactOptionalPropertyTypes`.** Whatever these assertions catch, they catch without it. That is the point of borrowing the same `openCompilerProgram` session rather than typechecking the real tree.

## Code Commentary

### Logic

- Virtual impossible calls supply undefined to enclosure.repoName, taskEntry.stage, taskSummary.steps and projection.enclosures: exactly four undefined-to-never diagnostics.
- Excess calls add refusedPolarity to taskEntry and createdAtButMisspelled to taskSummary: exactly two unknown-property diagnostics.
- Honest native calls, optional undefined and pre-widened Partial<TaskEntry> remain diagnostic-free. Missing probe modules throw before reading diagnostics.

The probe opens one session with `openCompilerProgram({ root: ROOT, include: [PROBE_DIR], files: … })` over `src/__override_probe__`, reads semantic diagnostics through `program.getSemanticDiagnostics(fileName)`, and maps each diagnostic to its message text; `afterAll` closes the session.

### Conventions

Counts, not "at least one". Every assertion is an exact length plus a message-content check, so a diagnostic arriving for the wrong reason fails rather than passing as evidence.

### Invariants And Boundaries

- The probe program must keep NOT setting `exactOptionalPropertyTypes` — see `compilerProgram.ts::GUARD_COMPILER_OPTIONS`. Turning it on there would make these assertions pass for a reason that does not hold in the real projects.
- The probe files must never exist on disk. They are sources whose whole purpose is to be impossible.
- `honest.test.ts` is as load-bearing as the failing probes: a constraint that also rejects the honest forms is one somebody deletes.

### Todos

**What this file does not cover.**

Fresh flat call sites only: pre-widened Partial<TaskEntry> remains a known pass. Nested overrides and other Partial APIs are not established. Virtual semantic diagnostics are not the real `tsc -b` gate or execution in this preparation. The diagnostics are read through the TypeScript 7 programmatic API behind `compilerProgram.ts`, not through the retired TypeScript 6 alias.

## Evidence

### Docs References

The assertions read TypeScript's semantic diagnostics through the TypeScript 7 programmatic API, behind the single seam in `compilerProgram.ts`; the behaviour being pinned is the `exactOptionalPropertyTypes`-off rule.

No external documentation is used for this bounded card.

### Repo-Internal References

- The header: what no guard rule can see, and why running over the flag-free program is the point. [16]
- The probe opens one session over `src/__override_probe__` virtual files and closes it in `afterAll`. [17]
- `diagnosticsFor` reads semantic diagnostics from the session's program. [18]
- The four impossible calls, the two excess-property calls, and the honest shapes. [19]
- The three exact-count assertions and their message checks. [20]
- The residue asserted as a known pass: a pre-widened `Partial<TaskEntry>` override still compiles. [21]
- `GUARD_COMPILER_OPTIONS` — the option set the probes borrow, which contains no `exactOptionalPropertyTypes` entry. [22]
- The guard's own statement of the same hole — item 5, "A value, not a name" — which names this file as the answer. [23]
- The builders whose parameters are being pinned: `projection`, `taskEntry`, `taskSummary`, `action` and `observerEvent`. [24]

### Cross-Repo References

No cross-repository or external-system boundary is exercised. The probes import in-repo builders and the in-repo mirror; TypeScript 7 is a devDependency, not a system boundary.
