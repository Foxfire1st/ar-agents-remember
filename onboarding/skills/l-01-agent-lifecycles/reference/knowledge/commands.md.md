# skills/l-01-agent-lifecycles/reference/knowledge/commands.md

## Governing Overview

[overview](../../overview.md)

## Purpose

Maps the public knowledge, workflow, runtime and settings commands and the knowledge-related MCP tools to their effects, callers, bindings and owning sources, for all nine roles. It grants no write, review, commit, integration or cleanup authority.

## Code Commentary

Task contracts, role gates and independent acceptance stay in force: producer lists describe observed code, and the Curator authors knowledge judgments. Examples use illustrative repository, root, contract and evidence paths that callers replace with their supplied bindings, and leaf readers keep their complete supplied `task_context`. CLI work is bound through `serving-build.md`; an `agents-remember` command found through `PATH` can select an older build, and leaf-produced code cannot write its own memory.

The CLI tables cover the knowledge, curation, and memory subcommands (`handoff-check`, `knowledge-ingest`, `knowledge-bootstrap`, `knowledge-format`, `knowledge-validate`, `knowledge-index`, `knowledge-worklist` over a contract or base/candidate code trees `B`/`C` and paired memory trees `K_B`/`K_C`, noting captured objects/cache writes, `--contract` worklist persistence unless `--no-persist`, and `--bundle-dir <dir>` writing fixed `curation-bundle.{json,md}` implying `--no-persist` and no cache, `knowledge-routes`, `curate` running one leaf's guided curation through the named `orchestration.curatorPipeline` profile (`--profile`, receipts under `--out`, with `--check` verifying profile readiness read-only), `memory-briefs`, `memory-citations`, `verification check` running the isolated read-only 2-subprocess Bend2 + BendTT checker with optional `--negative-control` and `--json` while operator subcommands remain in `UNDOCUMENTED_COMMANDS` and `docs/reference/runtime-layout.md`) and runtime commands (`dashboard`, `paseo` with `provision`, `status` and `stop`, `provider-limits` with `status`, `suppress` and `unsuppress`, `tool-log-stats`), each with effect, caller and example; `start-leaf-enclosure` is an internal dashboard dispatcher branch, not an agent's worktree route. The tool tables cover `knowledge_read` (all 12 views—including text-bearing `impact`/`search`, batch verbatim `records` up to 25 `recordIds`/20 per page, `dependent(compact=true)` triage alongside full rows, `writers`, `consolidation_proposal`, and `curation_bundle` taking `contractPath` and returning `markdownReport`/`report` for the content-addressed pair without indexing, led by Curator leaf intake starting with `curation_bundle`—with automatic code-tree pairing from `repo_id`/`contractPath`/`memoryRoot`, text-ID selectors, and a cross-link to `use.md` while keeping retrieved claims subordinate to reading code and running tests), `knowledge_diff`, `knowledge_integrity_check` and `knowledge_write`, then supporting workflow tools from server information, context, and `runtime_install` (whose host step can provision configured runtime/plugin assets and defers needed restarts) through citation, memory, carryover, coherence, sync and closeout tools, keeping their write effects, previews and role gates rather than treating all of them as read-only. Asynchronous quality and citation runs are polled with their returned run identifier, and a started run is not clean.

The producer-check section runs `handoff-check` with the serving interpreter against the exact frozen tree before a freeze's producer list is sent; it checks list shape, targets, proofs and repoint shapes through writer readers, leaves fired-link judgment to the writer, writes nothing, reports exit codes 0, 1 and 2, and a `PASS` does not prove later writer admission. The last section names the CLI and MCP registration sources that own arguments and request shapes, so no parallel tool surface is invented.

A fuller `read_ar_files` reply can name applicable cards and overviews and include rule text, open weaknesses, standing documents and families as space permits. Compact rows can retain the path, card status and a brief pointer with saved freshness. A fuller row can name the entry half of a card with absent Markdown and report `cardStatus: sidecar-only`.

## Evidence

- The public CLI tables give each subcommand's effect, caller and example (including `knowledge-worklist` over `B`/`C` and `K_B`/`K_C`, captured objects/cache, `--contract` persistence unless `--no-persist`, `--bundle-dir` fixed `curation-bundle.{json,md}`, `curate`, `memory-briefs`, `verification check`, and `provider-limits`), and name the internal dispatcher branch. [2]

- The owning CLI and MCP sources are named (including `provider_limit_hold.py::add_arguments`). [6]

- The reference grants no authority, keeps task contracts and binds examples and CLI work to supplied bindings and the serving build. [1]

- Asynchronous results are polled with their run identifier, and a started run is not clean. [4]
- Producer checking resolves the named frozen tree and leaves writer judgment and publication separate. [5]

- The knowledge and workflow tool tables keep write effects, previews and role gates, documenting `knowledge_read` `curation_bundle` (`markdownReport`/`report`) for Curator leaf intake and `runtime_install` optional host-step provisioning with deferred needed restarts. [3]

- The workflow table distinguishes compact replies with applicable card status and saved-brief pointers from fuller replies that can include rule text. A covering write renews a missing or older brief when the writer can refresh it. [7]
