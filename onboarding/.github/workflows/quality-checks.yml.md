# .github/workflows/quality-checks.yml

## Governing Overview

[Repository overview](../../overview.md)

## Purpose

Run the repository's quality checks on a pull request.

## Code Commentary

The workflow triggers on pull requests, groups runs by ref and calls the shared quality pipeline. Ordinary branch pushes do not launch a duplicate workflow; acceptance stays lifecycle-owned and is not decided by this CI run.

## Invariants And Boundaries

The workflow reports checks; it does not accept a leaf or a master. The lifecycle's targeted and full gates own acceptance.
