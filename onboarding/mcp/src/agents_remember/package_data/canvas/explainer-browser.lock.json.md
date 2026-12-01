# mcp/src/agents_remember/package_data/canvas/explainer-browser.lock.json

## Governing Overview

[governing route overview](../../../../overview.md)

## Purpose

The generated package data the canvas explainer reads for its Playwright version: the dashboard lock's resolution of `playwright`, with the schema, source, package, version, resolved URL and integrity the fetch uses.

## Code Commentary

- The document is generated: `scripts/sync-playwright-version.py` writes it from `dashboard/package-lock.json`, taking the `node_modules/playwright` entry and refusing when `@playwright/test` resolves elsewhere. It is never edited by hand.
- `canvas/explainer_browser.py` reads the version at import, so the shipped module carries no Playwright version literal; an absent, unreadable or empty lock refuses with the sync command.
- `.githooks/_gate.sh` runs `generated_check playwright-lock`, and `test_every_playwright_carrier_uses_the_locked_build` fails when the lock or a carrier drifts.

## Evidence

- The generated lock carries one Playwright version, its resolved URL and integrity. [1]

- The sync script derives it from the dashboard lock and refuses disagreement. [2]

- The module reads the version and carries no literal. [3]
- The fast hook and guard test fail on a stale copy. [4]
