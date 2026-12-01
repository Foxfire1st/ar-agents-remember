# mcp/src/agents_remember/cli/explainer_seat_launch.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Supply the AR half of an explainer seat's launch: its settings role, its bound task server and its record.

## Code Commentary

- The agent host creates the seat; this module answers, through an `ExplainerSeatSupply`, with the settings role's harness choices, the bound task server and the launch environment.
- `launch_environment` supplies the agent marker, workspace marker and binding JSON and refuses `explainer-launch-incomplete` when a supplied launch value is empty. It also carries the browser module when this installation can find one.
- `explainer_seat_supply` returns the supply the host adapter asks for; the provenance record is published beside the seat's instructions.
- The host's own seat marker reaches this module as a name the host gives, so the launch words stay in one place without this module naming any host.

## Evidence

- The launch environment carries the markers and refuses an empty launch value. [1]
- The browser module is supplied only when the installation can find one. [2]
- The supply answers the host adapter with the AR half of the launch. [3]
