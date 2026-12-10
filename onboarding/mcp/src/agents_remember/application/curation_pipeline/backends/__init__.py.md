# mcp/src/agents_remember/application/curation_pipeline/backends/__init__.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Public facade for `application.curation_pipeline.backends`, exporting the backend protocol, its two concrete implementations, and the profile-to-backend factory.

## Code Commentary

Re-exports `CurationModelBackend`, `HostSeatBackend`, `OpenAICompatBackend`, and `build_backend` in `__all__`. No per-provider cloud API wrapper modules exist in this package.

## Relationships

Imports from `factory.py`, `host_seat.py`, `openai_compat.py`, and `protocol.py`.

## Evidence

- Package facade re-exports `CurationModelBackend`, `HostSeatBackend`, `OpenAICompatBackend`, and `build_backend`. [1]
