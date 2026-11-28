# mcp/tests/test_tokens.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Exercise the response token-accounting engine: each counter's identity and exactness, and the finalized payload's recount to itself.

## Code Commentary

The default counter is the exact `tiktoken:o200k_base` encoding. The approximate counter names itself `approx:json_chars_div_4`, reports itself inexact and counts compact JSON by the character formula. `finalize_payload_tokens` stamps the tokenizer name and exactness and recounts the payload it returns, for both counters. `response_payload` serializes a modeled response and carries the same token metadata. The vendored-vocabulary hash guard lives in `test_cold_start.py` and is not repeated here.

## Evidence

- The approximate counter names itself inexact and counts compact JSON by the character formula. [1]
- The default counter is the exact `o200k_base` encoding. [2]
- Finalizing stamps the tokenizer, the exactness flag and a positive count that equals the counter's own recount. [3]
- The approximate counter finalizes to the same fixpoint recount. [4]
- A serialized modeled response carries the tokenizer name and the default counter's count. [5]
