# mcp/src/agents_remember/cli/role_launch_digest.py

## Governing Overview

[Route overview](../../../overview.md)

## Purpose

The canonical JSON digest used by launch receipts.

## Code Commentary

`digest` answers the SHA-256 hexadecimal digest of a value's canonical JSON text: sorted keys, no spaces, non-ASCII characters kept, UTF-8. Callers pass the exact structure whose identity they mean; the function adds no fields and drops none.

## Invariants And Boundaries

The digest is stable for equal values and independent of dictionary insertion order. It is an identity helper, not a signature, authorization or duplicate-launch decision.

## Evidence

| Finding | Anchor | Source |
| --- | --- | --- |
| The digest is the SHA-256 of canonical JSON: sorted keys, compact separators and UTF-8. | `def digest` | mcp/src/agents_remember/cli/role_launch_digest.py:10-15 |
