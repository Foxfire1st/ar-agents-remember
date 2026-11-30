# .dagger/src/agents_remember_quality/main.py

## Governing Overview

[Repository overview](../../../overview.md)

## Purpose

The one pinned Ubuntu quality pipeline shared by local worktrees and GitHub.

## Code Commentary

The module defines the pipeline's container image, mounts, environment and steps. It runs the repository's quality commands in the pinned environment so a local run and the GitHub workflow use the same toolchain, and it writes the reported status and logs.

## Invariants And Boundaries

The pipeline runs commands; it does not decide acceptance. The lifecycle owns targeted and full acceptance, and GitHub CI is not an acceptance authority.
