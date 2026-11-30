# mcp/src/agents_remember/cli/role_launch_second_copy.py

## Governing Overview

[Route overview](../../../overview.md)

## Purpose

The second-copy finding and warning of one launch receipt: whether the started seat may also load the user's older `agents-remember` registration.

## Code Commentary

`second_copy_loaded` reads what the launch handed the host from `replayRequest.serverExclusion`, falling back to the receipt's top-level `serverExclusion` after the receipt drops its replay payload. A receipt whose `acpInstruction` records an ACP session is given the request's servers alone, so the harness's registration is kept out without an exclusion record; such a receipt reads as not loaded. A receipt with no task server applied carries no second copy. Otherwise the answer is `not exclusion_keeps_copy_out(applied)`, so an absent or earlier-build record reads as loaded.

`SECOND_COPY_WARNING` names the registered server as not needed and tells the user to remove it. `second_copy_warning` answers it only when `second_copy_loaded` is true.

## Invariants And Boundaries

The finding follows the launch record, never the harness name or provider. An absent exclusion record is not proof that the copy is kept out; the warning is advisory and never refuses a start. The module reads no configuration and probes no harness.

## Evidence

| Finding | Anchor | Source |
| --- | --- | --- |
| The second-copy finding follows the launch's exclusion or ACP record and treats an absent record as loaded. | `def second_copy_loaded` | mcp/src/agents_remember/cli/role_launch_second_copy.py:21-42 |
| An ACP session's instruction keeps the harness registration out without an exclusion record. | `instruction.get("acp") is True` | mcp/src/agents_remember/cli/role_launch_second_copy.py:37-41 |
| The warning names the registration as not needed and advises its removal. | `SECOND_COPY_WARNING` | mcp/src/agents_remember/cli/role_launch_second_copy.py:14-18 |
