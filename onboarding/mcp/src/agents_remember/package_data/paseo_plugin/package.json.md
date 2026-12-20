# mcp/src/agents_remember/package_data/paseo_plugin/package.json

## Governing Overview

[Route overview](../../../../overview.md)

## Purpose

The private manifest defines canonical plugin source packaging and standalone typecheck dependencies.

## Code Commentary

The manifest names its licence as `LicenseRef-MITNC-1.0`, the SPDX reference of the repository licence. The file list includes native manifest, entries and client/server/shared directories. The development SDK `@getpaseo/plugin` is pinned to 0.17.4. The typecheck command declares nonemitting tsc, while test runs the server decision tests through Node's experimental type stripping. Other listed development dependencies supply the package's types. A host-free decision test command is not a live-plugin installation or event-delivery witness.


## Invariants And Boundaries

These declarations are not installation or successful typecheck evidence. The package is canonical source, not a generated skill mirror.

## Evidence

The current source and test assertions below establish the documented ownership; test citations do not claim a rerun in this pass.


- The plugin's development SDK `@getpaseo/plugin` is pinned to 0.17.4. [1]


- The manifest lists the plugin's shipped files and declares the `typecheck` and `test` scripts the release checklist runs in a scratch copy. [2]

- The private manifest names its licence as `LicenseRef-MITNC-1.0`. [3]
