# .github/workflows/publish-mcp-to-pypi.yml

## Governing Overview

[Repository overview](../../overview.md)

## Purpose

Publish the MCP package to PyPI from a version tag.

## Code Commentary

The workflow runs on the version tag the release instructions name, builds the package and publishes it with the repository's PyPI credentials. The comment at the top of the file states the release edit: bump `mcp/pyproject.toml`, commit, tag and push the tag.

## Invariants And Boundaries

The workflow publishes a package; it does not choose a version, run acceptance or change the memory tree.
