# dashboard/src/test/compilerProgram.ts

## Governing Overview

[dashboard/src overview](../overview.md)

## Purpose

The one seam between the dashboard's tests and TypeScript 7's programmatic API. TypeScript 7 drives an API client that opens a program as a *project* from a tsconfig, hands back client-side nodes, and answers type questions as requests. Three tests need that surface — the wire fixture guard, its override probes, and the load-independence scanner — and this module is the only file they learn it from.

**Why a virtual tree instead of a tsconfig on disk.** The guard lays fixture sources over the real dashboard tree so they import the real wire types, and the override probes must never exist on disk. The compiler therefore sees a `tsconfig.guard.json` that exists only in memory, and a `FileSystem` that answers for the files this module owns and returns `undefined` for everything else; the server reads the real checkout for the rest. `undefined` is the documented "fall back to the real filesystem" answer for `readFile`, `fileExists` and `directoryExists`. `createVirtualFileSystem` cannot be used because it answers `false` for every directory it does not own, which makes real imports (and therefore real wire types) unresolvable.

**What it does not do.** It does not decide what a fixture may say, does not assert anything, and does not cache across sessions. Each `openCompilerProgram` spawns one compiler server and one program; callers close it when done.

## Code Commentary

### Logic

`openCompilerProgram` merges the caller's `include` roots (default `["src", "e2e"]`) and virtual files into a `tsconfig.guard.json` string, lays the pair over the real tree with `layeredFileSystem`, opens the project with `API.updateSnapshot({ openProjects: [configPath] })`, and keeps the returned snapshot so `updateFile` can replace it. `updateFile` stores the text, calls `updateSnapshot({ fileChanges: { changed: [key] } })` and returns the refreshed program, which is how a test feeds a snippet and reads its AST. `close` releases the API client; getters refuse after close, so a test that forgot `afterAll` fails loudly instead of reading a dead server.

`declarationNode` takes the handle TypeScript 7 hands back, resolves it with `resolve()`, and returns the node only when the caller's predicate accepts it — a non-declaration handle yields `undefined` rather than a wrong node. `dashboardRoot` resolves from this module's URL, not the process cwd, so the virtual config's relative `include` paths stay anchored to the dashboard.

The re-exported types (`Checker`, `Diagnostic`, `Program`, `WireSymbol`, `Type`, and the AST node types) are the surface callers reason about. They are re-exported rather than copied: a structural copy would drift when a TypeScript upgrade adds a member.

### Conventions

- One session per caller, closed in `afterAll`; no caller writes the real tree.
- Virtual and real paths are POSIX-normalized before they enter the file map or the `fileChanges` list.
- `GUARD_COMPILER_OPTIONS` mirrors `tsconfig.app.json` closely enough that wire types resolve as they do under `tsc -b`: target ES2022, `lib` names, ESNext modules, bundler resolution, `resolveJsonModule`, `react-jsx`, `strict`, `skipLibCheck`, `noEmit`, `types: ["node"]`. `lib` is given names because the `lib.es2022.d.ts` filename form that works in-process is silently dropped by the TypeScript 7 server, leaving every global unresolved and the guard vacuous.
- The options deliberately omit `exactOptionalPropertyTypes`; the override probes borrow this program precisely because the flag is off.
- `typescript/unstable/*` imports are confined here; `compilerApiAlias.test.ts` pins that. When the surface graduates, this module is the one update point.

### Invariants And Boundaries

- Only this module imports the unstable compiler surface; no other dashboard module may.
- `exactOptionalPropertyTypes` stays off in the guard program.
- The seam performs no assertions and owns no policy.
- A session is single-use and must be closed; a closed session throws on any getter.

### Todos

- The programmatic API is still marked `unstable`. Keep the imports concentrated here until it leaves that prefix; the retirement test will fail the moment a second importer appears.

## Evidence

### Docs References

No external documentation is cited. The behaviour above is exercised by the three dashboard test files that consume this module.

### Repo-Internal References

- The header records the API-client model, the virtual-tree reason, the `undefined` fallback for the layered filesystem, and what the module does not do. [1]
- The unstable imports are concentrated in this module. [2]
- `dashboardRoot` resolves from the module URL rather than the process cwd. [3]
- `GUARD_COMPILER_OPTIONS` mirrors `tsconfig.app.json` and omits `exactOptionalPropertyTypes`; `lib` is given names because the server drops filename-form library entries. [4]
- `layeredFileSystem` answers owned files from memory and `undefined` for the real tree. [5]
- `openCompilerProgram` writes the virtual config, opens the snapshot, and returns the session. [6]
- `updateFile` re-snapshots the project and returns the refreshed program. [7]
- `declarationNode` resolves a TypeScript 7 handle only through the caller's predicate. [8]
- The types callers need are re-exported so no other module imports the unstable surface. [9]

### Cross-Repo References

No cross-repository boundary. The module reads the dashboard checkout and TypeScript's unstable packages, both devDependencies inside this repository.
