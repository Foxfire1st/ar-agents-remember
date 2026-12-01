# scripts/sync-playwright-version.py

## Governing Overview

[overview](../overview.md)

## Purpose

The one generator of the explainer's Playwright package data: it derives the version from the dashboard lock, writes the generated lock, and reports drift with `--check`.

## Code Commentary

- `generated_document` reads `dashboard/package-lock.json`'s `node_modules/playwright` entry and refuses when `@playwright/test` resolves to a different build; the document records the schema, source, package, version, resolved URL and integrity.
- `main` writes the target or, with `--check`, compares the current file and exits non-zero with the sync command when it is stale. `.githooks/_gate.sh:214` runs that check as `generated_check playwright-lock`.
- The canvas module reads the generated file at import, so the version has one source and the module holds no literal.

## Evidence


- The generator derives the document from the dashboard lock and refuses disagreement. [1]

- `--check` reports a stale generated copy without writing. [2]
- The fast hook runs the check. [3]
