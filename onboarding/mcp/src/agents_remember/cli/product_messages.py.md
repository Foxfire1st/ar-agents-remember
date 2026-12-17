# mcp/src/agents_remember/cli/product_messages.py

## Governing Overview

[Area overview](../../../overview.md)

## Purpose

Sends notices under the fixed Agents Remember product identity.

## Code Commentary

The operation resolves the recipient by task references, checks the task message limit and files the message before delivery. `ProductMessage` additionally accepts optional `body`, `message_id`, and `suppress_undelivered_on_transient: bool = False`: `file_product_message` and `send_product_message` forward `body` into `RoleMessageCall` and bind caller-supplied `message_id` into `_MessageParties` and `_MessageSend.stable_message_id`, and when `suppress_undelivered_on_transient` is true a transient `"host-unreachable"` or `"recipient-busy"` refusal unlinks the filed message rather than accumulating `.undelivered.md` files. It uses the standard hold route for a recipient whose start is incomplete when the workspace is known.

## Evidence



- The sender uses the shared filing, delivery and hold steps with the product identity. [1]
