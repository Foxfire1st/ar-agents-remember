# mcp/src/agents_remember/application/curation_pipeline/stage3/__init__.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Package marker for the `application.curation_pipeline.stage3` subpackage housing Stage 3 handoff publishing, MQC repair, coherence closure and deterministic ground-truth checks, and fresh rejudgment (scoped review repair lives under `application/curation_pipeline/repair/`).

## Code Commentary

Contains only the package docstring; no runtime logic or side effects run at import time.

## Relationships

Parent package of `stage3/publish.py`, `stage3/mqc.py`, `stage3/coherence.py`, `stage3/coherence_truth.py`, and `stage3/rejudge.py` under `application/curation_pipeline/`. Scoped review repair is owned by `repair/scoped_repair.py`.

## Evidence

- Package marker docstring for Stage 3 publish, MQC, coherence, and scoped repair subpackage. [1]
