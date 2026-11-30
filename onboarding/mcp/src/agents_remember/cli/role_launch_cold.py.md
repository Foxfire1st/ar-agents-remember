# mcp/src/agents_remember/cli/role_launch_cold.py

## Governing Overview

[Route overview](../../../overview.md)

## Purpose

The launcher's cold Bootstrap provision: on a machine where the host does not run yet, run the same first-run provision the cold start runs and answer with the report of its stages.

## Code Commentary

`provision_bootstrap_host` calls `role_launch_first_run.prepare_first_run`, which owns the scaffold, the runtime block once and the host. A `RolePreparationError` whose detail carries `daemon_not_answering` waits three seconds and retries once, because the supervisor can answer a moment after it first listens; every other failure is raised unchanged.

`cold_start_detail` reads the `host` stage from the report and answers the one-step sentence the launcher row shows. A `provisioned` state says the view installed and started the host; any other report says it prepared the host. The module owns no catalog and reads no provider list.

## Invariants And Boundaries

The provision is the existing first-run owner, not a second installer. Only a not-answering daemon is retried, and only once; a real bridge or setting failure stays the caller's failure. The detail reports what the report says and never claims a host state the stages do not record.

## Evidence

| Finding | Anchor | Source |
| --- | --- | --- |
| The cold Bootstrap view runs the same first-run provision and retries only a daemon that is not answering yet. | `def provision_bootstrap_host` | mcp/src/agents_remember/cli/role_launch_cold.py:20-31 |
| The one-step sentence follows the report's host stage. | `def cold_start_detail` | mcp/src/agents_remember/cli/role_launch_cold.py:34-54 |
