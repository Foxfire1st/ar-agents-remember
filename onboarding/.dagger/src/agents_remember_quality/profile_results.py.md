# .dagger/src/agents_remember_quality/profile_results.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Progress and terminal-result rendering for the repository Dagger adapter. The module holds the
mutable execution facts shared by the profile interpreter and the result renderers, so a result
cannot claim a step the run did not attempt. A source reading is evidence of behavior, not a
fresh execution or acceptance result.

## Code Commentary

### Logic

`QualityProgress` carries the container, exit code, attempted, completed, skipped and
not-applicable steps, per-step exit codes, failure details, selection results, the gate catalog and
retained captures. `GateOutcomes` packs one gate's terminal facts. `gate_catalog_payload` gives
every planned rail of a started gate one terminal record and refuses a not-applicable gate that
claims execution or rail outcomes. `profile_result_payload` and `quality_result_payload` extend
terminal run facts with attempted/completed/skipped steps, exit codes and optional gate, selection
and failure evidence, plus the Codex and causal-failure report pointers.

### Conventions

The renderers consume the progress object and never mutate the container. Missing facts are
omitted or reported as unavailable; no renderer invents a step result.

## Repo-Internal References

- The terminal result renderers extend observed run facts without inventing step outcomes. [1]
