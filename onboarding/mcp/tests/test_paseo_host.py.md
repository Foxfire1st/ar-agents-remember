# mcp/tests/test_paseo_host.py

## Governing Overview

[overview](overview.md)

## Purpose

Prove the Paseo adapter offers every operation of the host port and keeps the native answers' facts.

## Code Commentary

- The adapter is checked against the port's operation set, so a new port operation without an adapter answer fails.
- Archive answers keep each fact the host stated, and a refusal carries the host's own reason.
- Only a named server id counts, a seat read goes through the native binding current at call time, and an unbound process is refused while a binding resolves once.

## Evidence

- The adapter offers every operation of the port. [1]
- An archive answer keeps the facts the host stated. [2]
- An archive refusal carries the host's own reason. [3]
- A seat read uses the native binding current at call time. [4]
- An unbound process is refused by name and a binding resolves once. [5]
