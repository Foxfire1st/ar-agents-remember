# mcp/src/agents_remember/cli/product_start_message.py

## Governing Overview

[Area overview](../../../overview.md)

## Purpose

Coordinates the change notice at a leaf Reviewer or Curator start.

## Code Commentary

For a running seat the wrapper resolves the start receipt and composes from the bound worktree. It records the outcome so a replay does not send again. A held seat receives a fresh projection when its opening turn begins. The composer request binds the paired code and memory worktrees and the recipient's task scratch from the launch receipt and enclosure.


All three entry points (`_receipt_without_message`, `held_seat_opening`, and `dashboard_start_message`) check `is_guided_pipeline_receipt(receipt)` and return `None` directly, exempting guided-pipeline Curator seats from `product_start_message` while preserving `_started_agent_id(receipt)`.

## Evidence

- The direct route binds a new start to its receipt, and the held opening route composes from that receipt when the seat opens. [1]
