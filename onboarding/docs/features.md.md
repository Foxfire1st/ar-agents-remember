# docs/features.md

## Governing Overview

[Repository overview](../overview.md)

## Purpose

Tours Agents Remember's product capabilities—mirrored cards, sidecars, knowledge records, anchor currentness and commit attribution, isolated worktrees, derived knowledge index, role agents and Paseo host, dashboard, review page/explainer, direct execution, MCP tool server, repository `system/` instructions, and operational guardrails—linking to each dedicated reference page.

## Code Commentary

- Distinguishes reference-anchor currentness (blob and content identity, `stale:blob`) from realization/proof currentness (`current`/`stale`/`unverifiable`) and invariant states (`current`/`stale`/`unverifiable`/`unrealized`), and describes language-agnostic symbol anchoring across the hash-pinned catalog (75 tree-sitter languages plus built-in Lean), lazy `AR_LANGUAGE_CACHE` unpacking, ambiguous-extension occurrence-only defaults, and `<code-repository>/languages.json` overrides and custom local libraries.
- Documents `read_ar_files` brief-to-compact row degradation and 12-view `knowledge_read` (`impact`, `search`, verbatim `records` up to 25 IDs, compact `dependent` triage, deterministic `curation_bundle`, and the remaining views, reserving native file opens for source code, tests, briefs, and cards), alongside per-build/tree SQLite knowledge-index caching and eviction (14 days / 16 GiB total cap with per-master 2 GiB guarantee and 4 GiB ceiling).
- Defines read-only versus mutating MCP tool trust boundaries (`intent_note`, `dry_run`, answer token bounds, and tool-log routing between `<enclosure>/logs/` and `<coordination-root>/logs/mcp/`).

## Relationships

- Links outward to `docs/concepts.md`, `docs/workflows.md`, `docs/roles.md`, `docs/dashboard.md`, `docs/reference/settings-json.md`, and `docs/reference/mcp-tools.md`.

## Evidence

- Reference-anchor blob and content currentness, language-agnostic 75-tree-sitter plus Lean catalog anchoring with lazy `AR_LANGUAGE_CACHE` and `languages.json` overrides, and realization/proof and four-state invariant currentness. [1]

- Knowledge retrieval routes with `read_ar_files` brief-to-compact row degradation and 12-view text-bearing `knowledge_read` (including `curation_bundle`, `impact`, `search`, `records`, and `dependent`). [2]

- MCP tool server read-only versus mutating trust boundaries, role-scoped allowlists, fail-closed bindings, lossless schema compaction, Poka-Yoke refusal pointers, answer token bounds, and tool-log locations. [3]
