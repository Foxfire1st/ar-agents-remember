# dashboard/package.json

## Governing Overview

[repository overview](../overview.md)

## Purpose

The dashboard’s npm manifest declares its dependency ranges, development tools and scripts. Runtime dependencies include React, CodeMirror and Zustand; development dependencies include Vite, Vitest, oxlint, TypeScript 7, Panda 2 and Playwright’s test runner.

## Code Commentary

- `@playwright/test` declares the range `^1.65.1`. The lockfile resolves it to 1.65.1, and the browser unit test compares resolved Playwright and test-runner versions with the product fetch pin.
- `react-resizable-panels` declares the v4 line `^4.27.0`; `dashboard/package-lock.json` resolves the installed 4.27.0 build.
- `dependencies` contains dashboard runtime libraries (CodeMirror core `@codemirror/merge`, `@codemirror/state`, `@codemirror/view` — with all hardcoded `@codemirror/lang-*`, `@codemirror/language`, and `@lezer/highlight` packages removed in favor of server-computed tree-sitter highlights) as well as testing packages; `devDependencies` declares development tools. Scripts define development, build, checking, formatting and test commands. A published Python installation does not run a dashboard npm dependency installation; the explainer browser fetch has its own product-owned path.
- `scripts.lint` runs `oxlint .` against `dashboard/.oxlintrc.json`; `scripts.typecheck` and `scripts.build` run `tsc -b` on `typescript` (`^7.0.2`). `typescript-compiler-api` (`npm:typescript@^6.0.3`) is a temporary compatibility alias restricted by `dashboard/.oxlintrc.json` to three compiler-API test files (`src/test/wireFixtureGuard.ts`, `src/test/fixtureOverrides.test.ts`, and `src/test/loadIndependence.test.ts`) until TypeScript 7's programmatic API leaves `unstable/`.
- `@pandacss/dev`, `@pandacss/preset-base` and `@pandacss/preset-panda` declare the 2.6 line (`^2.6.0`), which keeps the app on the Panda 2 styling pipeline; the two presets are declared packages because `dashboard/panda.config.ts` names them explicitly. The `codegen`, `prepare` and `build` scripts pass `--clean` to `panda codegen`: Panda 2 no longer wipes its output directory, and a surviving v1 `.mjs` tree would win Vite's extension resolution over the new `.js` modules. `prepare` replaces the removed `--silent` flag with `--log-level silent`.
- `vitest` and `@vitest/coverage-v8` declare the `^5.1.2` line; `dashboard/package-lock.json` resolves 5.1.2 for both, and `dashboard/vitest.config.ts` pins `clearMocks: false` so the runner keeps Vitest 4's mock-history semantics.

## Relationships

`dashboard/package-lock.json` records resolved versions for this manifest, and `dashboard/.oxlintrc.json` configures `oxlint` and restricts `typescript-compiler-api`. `canvas.explainer_browser` defines the product fetch pin; `test_the_fetched_version_is_the_checkout_pin` compares that constant with resolved lockfile versions.

## Evidence

- The manifest declares `@playwright/test` at `^1.65.1`. [1]

- The manifest separates dashboard dependencies (without `@codemirror/lang-*` packs), development dependencies and executable scripts. [2]
- Linting delegates to `oxlint .`; typechecking and build run `tsc -b` on `typescript`, while `typescript-compiler-api` aliases `npm:typescript@^6.0.3` under `.oxlintrc.json`'s three-file restriction. [3]

- The manifest declares `@pandacss/dev` and both default Panda presets at `^2.6.0`. [4]
- All three Panda code-generation scripts pass `--clean`; `prepare` uses `--log-level silent`. [5]
- The manifest declares the test runner on the `^5.1.2` line beside the coverage provider. [6]
