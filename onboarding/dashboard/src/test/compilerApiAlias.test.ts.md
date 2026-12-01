# dashboard/src/test/compilerApiAlias.test.ts

## Governing Overview

[dashboard/src overview](../overview.md)

## Purpose

The reintroduction guard for the retired TypeScript 6 compiler-API alias, and the pin that keeps the TypeScript 7 unstable surface behind one seam.

**Why a test as well as the lint rule.** `dashboard/.oxlintrc.json` refuses the alias specifier, but lint runs on a different rail: `npm test` alone would not notice a re-added dependency, and a file outside lint's include patterns would not notice either. The test covers the two ways the alias can come back — a manifest entry, which would make it installable again, and an import, which would make it loadable again. It also fails if a second module reaches for `typescript/unstable/*`, so a future upgrade stays a one-file edit instead of a three-file archaeology exercise.

## Code Commentary

### Logic

`scannedSources` walks three source roots (`src`, `e2e`, `scripts`) and also every script file at the dashboard root (`vite.config.ts`, `vitest.config.ts`, and any other root script), because config files are loaded by the tooling exactly like modules and are where an unstable import would otherwise hide from both this test and the lint rule. It skips `node_modules`, `dist`, and declaration files, and treats `.ts`, `.tsx`, `.mjs`, `.cjs` and `.js` as scripts.

`importersOf` matches a quoted specifier only when it is the whole module name after `from`, `import` or `require`; that is why a prefix like `typescript-compiler-api/extra` does not satisfy the alias check. `importersUnder` matches any specifier under `typescript/unstable/`.

Three cases in two describes:
- The alias is absent from `package.json` and `package-lock.json`.
- No scanned dashboard source imports the alias.
- Exactly one module imports the unstable surface: `src/test/compilerProgram.ts`.

### Conventions

- The comparison is textual over the scanned set, not a type-level import graph; a specifier inside a comment or a string still counts, which is deliberately stricter than runtime.
- The seam path is a single constant (`SEAM`), so the exception is one line to review.
- The root-script scan is part of the enumeration, not a separate assertion: a root config is a module for this test's purpose.

### Invariants And Boundaries

- The alias stays out of the manifest and lock, and out of every scanned source.
- The unstable surface has exactly one importer, and it is `compilerProgram.ts`.
- The scanned set is the three source roots plus dashboard root scripts; a generated file outside those roots is not scanned, and the test does not claim otherwise.
- The test reads files from disk; it does not compile them.

### Todos

- If a future root config lands in a subdirectory outside the three roots and imports the unstable surface, this test will not see it; widen the enumeration deliberately, not by accident.

## Evidence

### Docs References

No external documentation is cited; the assertions are repository-local.

### Repo-Internal References

- The header states why the test exists beside the lint rule and why root config files are scanned. [1]
- The scanned roots and root-script enumeration skip node_modules, dist and declaration files. [2]
- `importersOf` matches the whole quoted specifier after from/import/require. [3]
- `importersUnder` matches any specifier under `typescript/unstable/`. [4]
- The alias is absent from the manifest and the lock. [5]
- No scanned dashboard source imports the alias. [6]
- Exactly one module imports the unstable surface, and it is the seam. [7]

### Cross-Repo References

No cross-repository boundary; every scanned path is inside `dashboard/`.
