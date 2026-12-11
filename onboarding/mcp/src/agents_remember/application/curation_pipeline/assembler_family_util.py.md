# mcp/src/agents_remember/application/curation_pipeline/assembler_family_util.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Shared internal helpers (`_read_family`, `_guard_retained`, `_trigger_provenance`) for reading stored family JSON and looking up originating provenance calls during family route and examined-member synchronization.

## Code Commentary

Keeps stored family lookup and provenance-trigger resolution in one small helper module shared by `assembler_families.py` and `assembler_examined.py` so neither duplicates family-file reads or ledger scans.

## Relationships

Imported by `assembler_families.py` and `assembler_examined.py`; reads `provenance.ProvenanceLedger`.

## Evidence

- Provides shared stored-family reading and provenance-trigger lookup for family sync modules. [1]
