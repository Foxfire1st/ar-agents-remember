# dashboard/panda.config.ts

## Governing Overview

[repository overview](../overview.md)

## Purpose

The dashboard's Panda CSS configuration. It fixes the preset set that supplies conditions and tokens, the source set the compiler extracts styles from, the generated output directory, the React Aria condition extensions and the podracer token palette.

## Code Commentary

- `presets` names `@pandacss/preset-base` and `@pandacss/preset-panda` explicitly. Panda 2.6 reads no default preset list: a config that names none keeps the compiler's built-in utilities but loses every preset condition and token, so `_hover`, `_focusVisible`, `_disabled` and `_selected` blocks drop out with `unknown_condition` warnings. Naming the two packages restores the v1 condition and token vocabulary, and with it the emitted atomic class names (`fs_0.72rem`, `c_mint`, `pos_fixed`) that the component tests assert.
- `exclude` keeps extraction to application source: `./src/**/*.{test,spec}.{ts,tsx}` and `./src/test/**` stay out. Panda 2 resolves constants across files, so a change-set fixture's `{ content: PY_BEFORE }` became a `content_` declaration with an unquoted value that PostCSS refused (`Missed semicolon`); v1 skipped the unresolvable identifier. No production style lives in a test file.
- `include` is `./src/**/*.{ts,tsx}` and `outdir` is `styled-system`, the Git-ignored tree at the dashboard root. `preflight` stays `false` while the dashboard keeps its own reset in `src/index.css`.
- `conditions.extend` maps `hover` and `focus` onto React Aria's `data-hovered` and `data-focused` attributes; `_selected`, `_pressed`, `_focusVisible` and `_disabled` already match React Aria without an extension.
- `theme.extend.tokens.colors` carries the podracer OKLCH palette, including the gold orchestration and purple management tier colours, and `fonts.mono` carries the code font stack. A token value change belongs to the palette, not to this file's pipeline contract.

## Relationships

`dashboard/package.json` declares `@pandacss/dev` and the two preset ranges, and runs `panda codegen --clean` from its `codegen`, `prepare` and `build` scripts. `dashboard/postcss.config.cjs` loads `@pandacss/dev/postcss`, which fills the `tokens`, `recipes` and `utilities` layers that `dashboard/src/index.css` declares. Components import `css`, `cva` and `cx` from the generated `dashboard/styled-system` tree.

## Evidence

- The config names both default presets, so Panda 2 loads the preset conditions and tokens instead of its bare utility set. [1]
- Style extraction skips dashboard test files and their fixtures. [2]
- The generated tree is written to the Git-ignored `styled-system` directory at the dashboard root. [3]
- `hover` and `focus` extend to React Aria's `data-hovered` and `data-focused` attributes. [4]
- The theme carries the podracer OKLCH palette and the mono font stack. [5]
