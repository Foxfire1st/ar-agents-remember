# dashboard/package.json

## Governing Overview

[repository overview](../overview.md)

## Purpose

The dashboard’s npm manifest declares its dependency ranges, development tools and scripts. Runtime dependencies include React, CodeMirror and Zustand; development dependencies include Vite, Vitest, oxlint, TypeScript 7, Panda 2 and Playwright’s test runner.

## Code Commentary

- The private manifest names its licence as `SEE LICENSE IN ../LICENSE`, which points npm readers at the repository's root `LICENSE`.
- `@playwright/test` declares the range `^1.65.1`. The lockfile resolves it to 1.65.1, and the browser unit test compares resolved Playwright and test-runner versions with the product fetch pin.
- `react-resizable-panels` declares the v4 line `^4.27.0`; `dashboard/package-lock.json` resolves the installed 4.27.0 build.
- `dependencies` contains dashboard runtime libraries (CodeMirror core `@codemirror/merge`, `@codemirror/state`, `@codemirror/view` — with all hardcoded `@codemirror/lang-*`, `@codemirror/language`, and `@lezer/highlight` packages removed in favor of server-computed tree-sitter highlights) as well as testing packages; `devDependencies` declares development tools. Scripts define development, build, checking, formatting and test commands. A published Python installation does not run a dashboard npm dependency installation; the explainer browser fetch has its own product-owned path.
- `scripts.lint` runs `oxlint .` against `dashboard/.oxlintrc.json`; `scripts.typecheck` and `scripts.build` run `tsc -b` on `typescript` (`^7.0.2`). The compiler-API test files read TypeScript 7's programmatic surface through `src/test/compilerProgram.ts`; the retired `typescript-compiler-api` alias is not declared.
- `@pandacss/dev`, `@pandacss/preset-base` and `@pandacss/preset-panda` declare the 2.6 line (`^2.6.0`), which keeps the app on the Panda 2 styling pipeline; the two presets are declared packages because `dashboard/panda.config.ts` names them explicitly. The `codegen`, `prepare` and `build` scripts pass `--clean` to `panda codegen`: Panda 2 no longer wipes its output directory, and a surviving v1 `.mjs` tree would win Vite's extension resolution over the new `.js` modules. `prepare` replaces the removed `--silent` flag with `--log-level silent`.
- `vitest` and `@vitest/coverage-v8` declare the `^5.1.2` line; `dashboard/package-lock.json` resolves 5.1.2 for both, and `dashboard/vitest.config.ts` pins `clearMocks: false` so the runner keeps Vitest 4's mock-history semantics.

## Relationships

`dashboard/package-lock.json` records resolved versions for this manifest, and `dashboard/.oxlintrc.json` configures `oxlint`. `canvas.explainer_browser` reads the product fetch pin from the generated `package_data/canvas/explainer-browser.lock.json`; `test_the_fetched_version_is_the_checkout_pin` compares that constant with resolved lockfile versions.

## Evidence

### Docs References

No external documentation is used for this bounded card. Its claims rest on the manifest, and on `dashboard/package-lock.json` for resolved versions, `dashboard/vitest.config.ts` for `clearMocks`, `dashboard/.oxlintrc.json` for the import ban and `canvas/explainer_browser.py` for the fetch pin.

### Repo-Internal References

- The manifest declares `@playwright/test` at `^1.65.1`. [1]

- The manifest separates dashboard dependencies, development dependencies and executable scripts. [2]


- Linting delegates to `oxlint .`; typechecking and build run `tsc -b` on `typescript`, and the compiler-API tests read its unstable surface through the single `src/test/compilerProgram.ts` seam. [3]

- The restricted-import entry bans the retired alias. [7]
- The manifest declares `@pandacss/dev` and both default Panda presets at `^2.6.0`. [4]
- All Panda code-generation scripts pass `--clean`; `prepare` uses `--log-level silent`. [5]
- The manifest declares the test runner on the `^5.1.2` line beside the coverage provider. [6]

- The private manifest names its licence as `SEE LICENSE IN ../LICENSE`. [8]

### Cross-Repo References

No cross-repository boundary; the manifest and its lockfile are repository-local.
