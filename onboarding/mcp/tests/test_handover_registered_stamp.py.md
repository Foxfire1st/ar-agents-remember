# mcp/tests/test_handover_registered_stamp.py

## Governing Overview

[Governing overview](overview.md)

## Purpose

Checks how active leaf registration identifies the Curator that handed a memory change to review, including detached guided-pipeline Curator receipts stamping `curator-pipeline`, explicit `profileModel`, and unconfigured effort (`unknown` per `INV-BNB5P1`) through unchanged `writer_stamps.py`.

## Evidence

- Receipts for another leaf do not establish handover. [1]
- Two receipt files for one seat count as one. [2]
- An invalid attribution value yields a reasoned unknown. [3]
