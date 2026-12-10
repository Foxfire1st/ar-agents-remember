# mcp/src/agents_remember/application/curation_pipeline/backends/host_seat_scratch.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Creates, populates, and removes the empty per-seat scratch folder used by `HostSeatBackend`, enforcing confinement outside all forbidden repository/workspace/coordination roots.

## Code Commentary

`create_scratch_root(parent=None, forbidden_roots=())` resolves both the candidate parent (defaulting to `tempfile.gettempdir()`) and every forbidden root before creating any directory on disk; if the resolved parent equals or lies within any resolved forbidden root, it raises `CurationBackendError`. Only after confinement passes does it call `mkdir` and `tempfile.mkdtemp(prefix=SCRATCH_PREFIX, dir=resolved)`. `write_prompt_file` sanitizes `call_id` to at most 80 alphanumeric/`-`/`_` characters and writes `prompt-<call_id>.txt` as UTF-8. `remove_scratch` deletes the directory tree with `ignore_errors=True`.

## Relationships

Called exclusively by `host_seat.py`; receives production `forbidden_roots` from `factory._forbidden_roots`.

## Evidence

- `create_scratch_root` resolves candidate and forbidden roots and refuses containment before creating directories on disk. [1]
