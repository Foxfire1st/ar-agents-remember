# dashboard/src/test/wireFixtureGuard.ts

## Governing Overview

[dashboard/src overview](../overview.md)

## Purpose

The mechanism behind `wireFixtureGuard.test.ts`: an AST + type-checker sweep over the whole dashboard tree answering one question — *can a test assert against a payload the server could never send?*

**Why a guard and not just `tsc`.** TypeScript already refuses an impossible field on a wire-typed object literal; `{ refusedPolarity: "amber" } satisfies EngineProcessEdge` does not compile. The leak is that a fixture can OPT OUT, and every opt-out is one token long. The header lists seven: `as EngineProcessEdge`; `as unknown as TaskEntry`; `as never` / `as any`; `// @ts-expect-error`; `const raw = {…}; use(raw)` (a literal loses freshness in a variable, and excess-property checking only applies to fresh literals); `Object.assign(base, {…})` (the result is an intersection, which is assignable); `use(JSON.parse(text))` (`any` assigns to anything). **The last three are not assertions at all and no ban on `as` can see them** — all three were confirmed against this repo's TypeScript before the file was written. Hence five rules, four of which exist because banning `as` alone is not enough.

If `contract.test.ts` makes the mirror honest, this module makes the fixtures honest. Neither is worth much alone: a perfect mirror nobody is checked against, or fixtures checked against a mirror that lies.

## Code Commentary

### Logic

**Vocabulary discovery, never a list.** `MIRROR_MARKER` is `/^\s*\/\/\s*(TypeScript|Browser) mirror of\b/` and it is tested against the first line only (`declaresItselfAMirror`). `isWireModule` is that marker OR a path under `src/types/`. `WireVocabulary` collects every export of every wire module whose exported `SymbolFlags` include `Interface | TypeAlias | Enum`; `wireTypeNames` is the same walk exported as `<relative>:<Name>` strings so the guard's own test can refuse a vacuous run. The flags come from the program's own build through `typeLikeMask`, not from copied numbers: TypeScript 7 renumbers `TypeFlags`, and reading `SymbolFlags` from the same build keeps the two comparisons consistent.

**Fixture surface.** `isFixtureSurface` admits `.test.ts(x)` and `.spec.ts(x)` suffixes, a path segment named `fixture` or `fixtures` followed by `.ts`, `.tsx` or `/`, and paths starting with `src/test/`, `src/dev/` or literal `e2e/`. An arbitrary `e2e*/` root or `perf/` is not independently admitted by this predicate. `src/dev/` is included because gallery fixtures are hydrated into the store.

**Program construction.** The module opens one session through `openCompilerProgram({ include: ["src", "e2e"] })` from `compilerProgram.ts`; it no longer builds a program itself and no longer owns compiler options. The session's program spans the real dashboard tree, while planted files are supplied as virtual files over that tree. This keeps the scanned root population (`src` and `e2e`) distinct from the fixture predicate. The guard's compiler options — strict, bundler resolution, `resolveJsonModule`, and deliberately no `exactOptionalPropertyTypes` — live in `compilerProgram.ts`; `fixtureOverrides.test.ts` borrows the same session factory for exactly that reason.

**Type resolution.** `mentionedByTypeNode` walks a written type ANNOTATION, unaliasing imports and local `type X = …` indirection and descending into arrays, unions and type arguments — so `Partial<TaskDocNode>`, `TaskEntry[]`, `Record<string, Analytics>` and `typeof someWireValue` all answer. Two deliberate behaviours: `as const` is skipped by name (it can only narrow a literal), and a name the checker cannot bind returns `UNRESOLVED` rather than `null` — "the guard did not understand this" must read as a failure, not a pass. `mentionedByType` does the same for a resolved contextual type, which has no syntax.

**`wireSlotTarget`** is the union-aware half. It strips `undefined`/`null`, reads each remaining member through `wireObject` (which unwraps a single-argument alias such as `Partial<TaskDocNode>` and bails on anything with an index signature), and answers with EVERY member. That is the point: TypeScript's excess-property check against a non-discriminated union only requires each property to exist in SOME member, so the current `TaskEntry | TaskSummary` example admits `key` from the entry and `objective` from the summary even though neither extra-forbid member admits the combined shape. Each member must be checked separately; the earlier SubTaskRow collapse is historical provenance, not a retained wire type. Conservative in the other direction: one member the guard cannot name abandons the whole slot rather than measuring against half a union.

**The five rules**, in `collectWireFixtureFindings`:

| # | `WireFixtureRule` | What it catches | Scope |
| --- | --- | --- | --- |
| 1 | `wire-cast` | an assertion that NAMES a wire type — directly, renamed on import, behind a local alias, or inside a generic | every scanned file |
| 2 | `wire-position-cast` | an assertion naming no wire type (`as never`, `as any`, `as unknown`) landing in a wire-typed slot | fixture surface |
| 3 | `wire-any-value` | an `any`-typed value reaching a wire slot — `JSON.parse`, an untyped helper, a `: any` local | fixture surface |
| 4 | `wire-excess-property` | a shape the slot could never hold: a property no member declares (on a NON-fresh value), or a blend no SINGLE union member declares | fixture surface |
| 5 | `compiler-suppression` | a `@ts-expect-error` / `@ts-ignore` in a fixture file | fixture surface |

Rule 1 runs everywhere because a builder that casts in app code is a fixture too. Rules 2-5 run on the fixture surface only: outside it, a cast to a wire type is the decode boundary saying "I am trusting the server", a different and legitimate act, and those sites are registry-listed rather than rewritten.

Two details worth keeping. Fresh object literals are skipped except against a union — checking a fresh literal is `tsc`'s own job, and the union is exactly where `tsc` stops doing it properly. And suppressions are read as TOKENS, not lines: `directiveLines` gets comment trivia through `session.kinds.getLeadingCommentRanges` and applies `DIRECTIVE` (mirroring TypeScript's own `commentDirectiveRegEx`), so a `contract.test.ts` that discusses `@ts-expect-error` in prose and a planted directive inside a template literal are both data, not suppressions. A line-wise regex calls both a suppression; comment trivia sees neither.

**`excessPropertyVerdict`** returns either (a) the properties NO member declares, or (b) on a union, the "blend" no single member declares, with a message naming the mutually exclusive shapes. It reads an INTERSECTION on purpose — `Object.assign(node, {…})` answers `Wire & {…}`, assignable to the wire type — and declines a union VALUE, an `any`/`unknown`, or a value with its own index signature.

**`reconcileWithRegistry`** returns four lists: `unregistered` (a site no entry covers), `spent` (an entry matching nothing), `miscounted` (an entry whose occurrence count moved), `unreasoned` (an entry with no written reason). It counts occurrences per key rather than listing files, so a second cast in an already-listed file fails and an exemption cannot outlive its reason.

### Conventions

- Finding keys are `<file> :: <what was written>` — stable under line moves, so the registry does not churn on every edit while the count still catches a second occurrence.
- Fail-closed by design: an unresolvable type name is a finding, an empty vocabulary is asserted against in the test, and a planted-bypass suite proves each rule can bite.
- The session is opened once and closed by the test's `afterAll`; the guard itself never closes a caller's session.
- Superseded accounts are named, not silently dropped: the pre-repair card described the fixture surface as "any `e2e*/` root, and `perf/`" and listed `src`, `e2e`, `e2e-production`, `e2e-chats`, `perf` as scan roots. Those are historical; the current predicate and the `src`/`e2e` population are the ones above.

### Invariants And Boundaries

- **The vocabulary is discovered, never listed.** Adding a mirror module means writing the house marker on its first line; nothing here should grow a hard-coded type list.
- The marker is matched on the FIRST LINE only. A module outside `src/types/` that moves its marker below that line leaves the marker-discovered vocabulary; `src/types/` remains admitted by its path.
- The guard's compiler options must keep omitting `exactOptionalPropertyTypes`; `fixtureOverrides.test.ts` borrows the same program specifically because the flag is off.
- This module is a library. It performs no assertions and owns no policy — the registry, the planted bypasses and the vacuity checks all live in `wireFixtureGuard.test.ts`.
- **One compiler-program seam.** Dashboard typechecking and builds run on TypeScript 7 (`"typescript": "^7.0.2"`); its programmatic surface lives under `typescript/unstable/*`, which only `src/test/compilerProgram.ts` may import. This file, `fixtureOverrides.test.ts` and `loadIndependence.test.ts` read a `CompilerProgram` session instead of importing the compiler package. The retired `typescript-compiler-api` alias (`npm:typescript@^6.0.3`) is absent from the manifest, the lock, and every scanned source; `compilerApiAlias.test.ts` pins both facts and the single seam.

### Todos

**WHAT THIS DOES NOT COVER** — reproduced from the header, which records it "so the next reader knows the SHAPE of what is uncovered rather than inferring completeness from a clean run". The retained syntactic limits are described below.

1. **Rule 4 reads four node kinds.** `Identifier`, `CallExpression`, `PropertyAccessExpression`, and (for the union case only) `ObjectLiteralExpression` — see `isCandidateForExcessCheck`. `ElementAccessExpression` (`rows[0]`) escapes, and so do `AwaitExpression`, `NewExpression` and `NonNullExpression` (`rows.at(0)!`). This is the widest of the holes, because array indexing and `await` are the two most idiomatic fixture accessors in this suite: `const row = rows[0]` reaching a wire slot is unread today, and so is `sink(await built())`.
2. **A generic helper defeats rules 1 and 4 together.** `function make<T>(shape: object): T { return shape as T; }` names no wire type at the assertion (rule 1 sees a type PARAMETER, not vocabulary), and `make<TaskEntry>({ … })` answers the wire type exactly, so rule 4 has no undeclared property to weigh. One helper re-opens every evasion the five rules close.
3. **A new UNMARKED mirror module is invisible.** The discovery mechanism is fail-closed in one direction only: a mirror that LOSES its marker fails the test's discovered-module assertion loudly, while one that never carried a marker never appears — and that assertion can still pass. Recorded client-module examples (not a current census): `data/harnessCatalog.ts`, `data/submissionLifecycleClient.ts`, `data/changeset.ts`, `data/files.ts`, `data/notes.ts`. Each declares wire-shaped response types INLINE beside client-side option and handler types, so fixtures for those routes are unguarded. Both of the impossible fixtures this leaf removed — a `control` on the harness catalog row and a `bridgeEpoch` on `WithdrawalResultWire` — lived in exactly this blind spot. Widening the rule to "the header cites a `.py` file" was measured and rejected: it sweeps up the option types too, which are not wire shapes.
4. **Type predicates and assertion functions narrow with no `as` anywhere.** `function isPage(v: unknown): v is TaskEntry { return true; }` and `function assertPage(v: unknown): asserts v is TaskEntry {}` both put an arbitrary value into a wire slot carrying a wire type, with nothing syntactic to ban and nothing structural to compare.
5. **A value, not a name.** Every rule here measures property NAMES. An override whose names are all correct and whose VALUE is `undefined` on a field the server always sends is invisible to all five — `taskEntry({ stage: undefined })` asserts nothing, suppresses nothing and declares nothing undeclared. `exactOptionalPropertyTypes` is the general answer and is not set in this guard's compiler options; the builders carry the constraint themselves instead (`fixtures/overrides.ts`, proven by `fixtureOverrides.test.ts`).

**Closed item.** The TypeScript 6 compiler-API compatibility alias (Architect 97e0320d Condition 4) is retired: the three test files read TypeScript 7 through the single seam, and the manifest, lock and lint configuration no longer admit the alias. This is the decision's deferred alternative realised; `DEC-62VR5G` and `WKN-FKPS7C` are closed by this leaf.

## Evidence

### Docs References

No external documentation is cited. Three TypeScript language behaviours are what the rules compensate for: excess-property checking applies only to fresh object literals, it is weakened against a non-discriminated union, and `any` is assignable to everything.

### Repo-Internal References

- The header: seven one-token opt-outs, why three carry no assertion, what makes the sweep fail-closed, and the rule scopes. [24]
- `MIRROR_MARKER`, `declaresItselfAMirror`, `isWireModule` — the discovered vocabulary and its first-line rule. [25]
- `WireVocabulary` collects exports whose flags include Interface/TypeAlias/Enum. [26]
- `typeLikeMask` reads the exported `SymbolFlags` from the program's build; TypeScript 7 renumbers `TypeFlags`. [27]
- `wireTypeNames` exposes the discovery so the test can refuse a vacuous run. [28]
- `isFixtureSurface` — the surface rules 2-5 are strict on. [29]
- `openCompilerProgram` owns the virtual config and layered filesystem; the guard opens one session over `src` and `e2e`. [30]
- `GUARD_COMPILER_OPTIONS` keeps strict/bundler/resolveJsonModule and omits `exactOptionalPropertyTypes`. [31]
- `layeredFileSystem` answers owned files and returns `undefined` for the real tree, which keeps real imports resolvable. [32]
- `mentionedByTypeNode` / `mentionedByType`, and `UNRESOLVED` as a finding rather than a skip. [33]
- `wireSlotTarget` answers a union with every member, with the entry/summary union worked example. [34]
- `collectWireFixtureFindings` — the five rules and the fresh-literal exception. [35]
- `isCandidateForExcessCheck` — the four node kinds, which is the exact shape of gap 1. [36]
- `directiveLines` + `DIRECTIVE` — suppressions read as comment trivia, not raw lines. [37]
- `excessPropertyVerdict` — undeclared properties and the union blend no single member declares. [38]
- `reconcileWithRegistry` — unregistered / spent / miscounted / unreasoned. [39]
- Gap 3's live examples: the client modules declare response types under a "Same-origin client" header, not a `mirror of` marker. [40]
- Gap 5's answer: the call-site constraint the builders carry instead of the project-wide flag. [41]

### Cross-Repo References

No cross-repository boundary. The sweep runs entirely over `dashboard/` sources in this repository; the "wire" it polices is a Python↔TypeScript seam inside `agents-remember`, and TypeScript 7 is a devDependency rather than a system boundary.
