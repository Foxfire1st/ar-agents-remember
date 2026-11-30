# .dagger/src/agents_remember_quality/profile_execution.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Interpret one frozen certification-profile gate suffix with exhaustive same-gate terminal
records. The module drives the environment preparation and the admitted five-gate run; a source
reading is evidence of behavior, not a fresh execution or acceptance result.

## Code Commentary

### Logic

`_prepare_profile_environment` seeds retained reports, moves the prepared environment in and
reconstructs the declared environments before any gate runs. `_run_profile_acceptance` executes
the admitted profile: every independent applicable sibling rail inside a started gate runs to a
terminal pass, skipped, failed or blocked result; a failed same-gate prerequisite blocks only its
dependants. A red gate stops exactly the next gate, and later gates record zero starts and never
begin a command. A rail that exits 124 is recorded as a timeout in the failure details.

### Conventions

The module imports the profile plan, results and rail-emission helpers; it does not write a report
itself. Terminal facts travel in `QualityProgress` and the gate catalog, so the caller owns
publication.

## Repo-Internal References

- The profile environment is prepared from retained reports and reconstructed declared environments. [1]
