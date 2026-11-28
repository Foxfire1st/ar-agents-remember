# CONTRIBUTING.md

## Governing Overview

[Area overview](overview.md)

## Purpose

This guide describes the repository layout, development setup, checks and pull request procedure.

## Code Commentary

A `Dependencies and lock refresh` section states the rule: a declared dependency is a range and a lockfile is exact. It points to `docs/dependency-policy.md` for the documented exact-pin exceptions and the two refresh paths, and it tells a contributor to regenerate the affected lock (`uv lock`, or `npm install --package-lock-only`) after a declaration change instead of editing the lock by hand.

## Evidence

- This guide describes the repository layout, development setup, checks and pull request procedure. [1]

- The guide states the declared-range and exact-lock rule, points to the dependency policy for the exceptions and refresh paths, and names the lock regeneration commands. [2]
