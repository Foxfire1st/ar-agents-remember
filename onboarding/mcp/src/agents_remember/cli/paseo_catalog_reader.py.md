# mcp/src/agents_remember/cli/paseo_catalog_reader.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Read the Paseo catalogue: one bridge question per operation, laid over the saved last answer.

## Code Commentary

- `read_catalog` asks the bridge for the catalogue metadata; a part the host did not answer keeps its durable last successful answer.
- `read_saved_catalog` serves the saved answer without a bridge read, so a display path and a fresh path read the same parts.
- One operation's catalogue answer supplies its role profiles and daemon configuration; `read_role_profiles` reads them from that answer.
- The public provider rows are rendered by the catalogue's own row readers, so a fresh and a saved answer read the same way.

## Evidence

- A fresh read keeps the saved answer for whatever the host did not answer. [1]
- The saved answer is served without a bridge read. [2]
- Role profiles come from the same operation's answer. [3]
