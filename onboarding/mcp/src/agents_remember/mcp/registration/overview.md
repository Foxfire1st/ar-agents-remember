# mcp/src/agents_remember/mcp/registration

## Governing Overview

Ordinary registration declares payload handlers lazily through registration.lazy; a valid explainer binding adds four tools to AR’s general tools, and calls to those four check the launched-seat identity. Core keeps both task_context readers and the removed-refresh refusal (hidden from `inputSchema` via `SkipJsonSchema[Any]`); central read-only marks are attached at registration in `AgentsRememberMCP.add_tool`.

[overview](../../../../../overview.md)

The explainer render registration keeps revision and run identity in the core answer and treats inventory and carried assets as optional bounded report sections.

## Purpose

`mcp/registration/` composes the advertised MCP tool families and the skill resource/protocol surface. Public Python signatures and registered descriptions live here; application behavior and response completion belong to their delegates. The server constructs its transport and application wiring, then invokes the ordered `TOOL_REGISTRARS` tuple.

## Hot Path Summary

The read_ar_files registration describes a bounded short brief for eligible paths. The read-only tool can name source, card and overview locations and carry rule text in a fuller reply. Compact rows keep each path and can give applicable existence, card status and a brief pointer with saved freshness. The description explains covering-write renewal, the refresh condition and the writer's report when refresh cannot proceed. The knowledge_read tool keeps its record naming and separate writers view.

MIK-R109: core registration removes `resolve_context`; `context_packet` advertises roots/task/actions/build/pair, not the full resolver blocks. `read_ar_files` accepts up to twenty string paths and can return knowledge locations and rule text as space permits. The document bodies stay in their files; `refresh` is annotated with `SkipJsonSchema[Any]` so it stays absent from the advertised schema while any supplied value still reaches `argument-removed`, as do object-form entries. Knowledge registration names paged records and whole comparison reports. `create_server` constructs `AgentsRememberMCP` with `enforce_read_only_marks=True` so `add_tool` attaches each tool's central annotation from `mcp/read_only.py` at registration time (refusing unlisted names before role narrowing), then enables listing-time schema compaction (`_compact_server_tool_schemas`, applied on copied `MCPTool` instances in `list_tools()` via `models/tools/tool_schema_compaction.py::compact_tool_schema` without mutating stored tools) before optional role-allowlist scoping. `read_ar_files`/`knowledge_read` are marked true; the freshness-capable context and report/capture-capable diff are false. Every ordinary registered tool description stays within the 500-character raw ceiling pinned in `test_role_tool_scope.py`.

The current ordinary source has 44 public names, including the mounted user_settings_init, explainer_control and citation_note_revision. Family registrars keep their existing request/response/application owners while using compact descriptions and docs/reference/mcp-tools.md for the longer account. Task write operations accept forwarded fields_file/section_body_file inputs; removed reads guide canonical file reading. Sync accepts the exact continue/cancel action and the `repository-default` sync source, not a knowledge_resolution input; memory content resolution remains file-authored and staged under its transaction owner. Reachable task-state refusals and role outcomes are bounded answers, not new authority from a docstring or a finished tool turn.

An ordinary `create_server` passes `build_skills_extension()` into `MCPServer(extensions=[...])` (with `preserve_handshake_extensions` middleware for pre-2026 `initialize` compatibility) **before** calling the nine tool registrars in `TOOL_REGISTRARS` order (`mcp/server.py:542-560`; `registration/__init__.py:35-45`): core, native seat retirement, memory, worktrees, closeout, tasks, native role agents, knowledge, and explainer control (`register_task_tools` and `register_role_agent_tools` are adjacent). The explainer registrar's `render` answer carries the announce of a first browser fetch whole and adds the load's `browser` record to a publishing answer, so the seat reads the same state the review page draws. The current source `PUBLIC_TOOLS` literal contains 44 ordinary names, including native `retire_child`, `role_start_set`, the mounted `user_settings_init`, `citation_note_revision`, and `explainer_control`, with `dispatch_agent` absent.

## Construction

Both registered role-start handlers hand blocking work to the shared request-thread runner. Cancellation drains that work inside the still-active tool call. The outer request owns memo cleanup and the trim attempt. Role messages and the settings initializer use the detached request-thread runner instead: a cancellation ends the request at once, and an error the worker raises later is still written to the tool log.

The closeout/direct-landing registrar adds the launch-bound architect direct_execution_grant function; the task registrar retains its document/reopen/finalizer/coherence/queue groups. Direct landing selects exact leaf/grant, either existing-code verification or previewed exact-pair creation with code_commit_message/memory_commit_message and same-generation recovery. Ordinary closeout/integration retains its separate no-test/review execution contract.

### Family composition

| Module | Current surface |
| --- | --- |
| `__init__.py` | Ordered `TOOL_REGISTRARS` tuple and `ToolRegistrar` callable type. |
| `core.py` | `server_info`, `context_packet`, `read_ar_files`, `runtime_install`; public `resolve_context` is removed by MIK-R109. |
| `seat_retirement.py` | Native receipt-tracked `retire_child`; sessions.py and dispatch_agent are removed. |
| `memory.py` | `memory_quality_check`, `citation_fix`, `citation_note_revision`, `route_index_refresh`, `memory_init`, baseline status/adoption, and carryover planning/apply. |
| `worktrees.py` | Start, enclosure adoption, attach, status, sync, and pause. |
| `closeout.py` | Direct landing, `direct_execution_grant`, closeout preview/apply, integration, checkpoint publication, landing recording (`worktree_record_landing` with `checkpoint: bool = False` and `checkpointed` state for standing-master partial landings), operation control, cleanup, and abandonment. |
| `tasks.py` | Reopen, lifecycle finalization, task-document authoring, curator coherence, and closeout projection inspection/rebuild. |
| `capsule_serving.py` | Builds the SEP-2640 `SkillsExtension` (`build_skills_extension`) carrying `skill://` resources and extension declaration before `MCPServer` construction; no tools. |
| `role_agents.py` | `role_start` (with injected `Context`), Manager-owned `role_start_set`, `user_settings_init`, and `role_message`, in that order. |
| `knowledge.py` | `knowledge_read`, `knowledge_diff`, `knowledge_integrity_check`, and `knowledge_write`. |
| `explainer.py` | Architect-only `explainer_control`. |
| `skills_extension.py` | `SkillsExtension` (SEP-2133 `Extension`), `preserve_handshake_extensions` initialize middleware, request/result types, and `skills/list` / `skills/get` handlers; no tool declarations. |

The roster is defined in the zero-import models leaf `models/tools/public_roster.py` and re-exported by `mcp/tools/base.py`. `public_surface.py` compares observed names with that roster in exact order and checks inventory/response-model and dispatch-advertisement contracts.

### Published schemas and delegates

The standing schema contract is that `MCPServer` derives tool inputs from Python signatures (omitting injected `Context` parameters): replacing flat parameters with one model parameter changes the published shape. Flatness remains the default; memory-quality, closeout-queue, and curator-coherence request parameters are deliberate model-shaped contracts. Preserve the registration-scoped argument-count exemption's intent rather than using it to shelter implementation logic. The root per-file ignore at `pyproject.toml:38` exempts only registration modules from `PLR0913`; adjacent comments state the schema rationale.

Native `retire_child` accepts the receipt-tracked `agent_id` and `interrupt_turn` through `seat_retirement.py` and delegates to the original-starter retirement owner. `role_start`/`role_start_set`/`role_message` keep their actual native selection, starter, held-message, and permission-feature refusal boundaries.

The core readers accept a task-scoped reader context where applicable. Their descriptions require the task-document reference and contract path together for canonical leaf reads (`read_ar_files` names `(task_document_ref, contract_path)` matching `TaskScopedReaderContext.model_fields`); configured Projects scope applies when it is omitted. Retained attach/status resolution uses the shared `TaskRef` locator vocabulary.

`runtime_install` constructs `RuntimeInstallRequest`, including the optional `experiment` input, and forwards it unchanged. Its compact description summarizes preserving user data, replacing scaffolds, provisioning the pinned Paseo host/plugin (reconciling daemon settings and leaving host restart to the developer), reporting leftover removed stores without deleting them and server currentness, and refreshing a running dashboard, pointing to `docs/tool-details.md` for details.

### Memory and knowledge contracts

`citation_fix` retains flat arguments — `document`/`documents`, an optional `contract_path`, `dry_run`, `mode` (`sync`/`start`/`poll`), and `run_id` — and no caller glob argument. Mutually exclusive `document` and finite `documents` selectors address one card or several; empty and oversized lists are refused by the scope owner. Its compact description states that it repairs moved citation anchors and authors sidecar references in a leaf memory worktree, leaves renames/deletions/ambiguous anchors to the curator, refuses legacy-format memory, and points to `docs/tool-details.md`.

Memory quality receives one mode-discriminated request and dispatches sync/start/poll to their corresponding builders. Its compact description states that it checks memory before closeout (findings, counts, checklist location, not semantic certification), accepts `mode` sync/start/poll with `contract_path` for candidate runs, includes `knowledgeWorklist` and `knowledgeGate` in full leaf logs, requires validated `curator_coherence` for ready memory, and points to `docs/tool-details.md`.

The knowledge family selects converted memory roots and mounts four operations: `knowledge_read`, `knowledge_diff`, `knowledge_integrity_check`, and `knowledge_write`. The `knowledge_read` docstring (`knowledge.py:83`) advertises all twelve public views — `source_context`, `invariant`, `family`, `record`, `records`, `impact`, `search`, `weakness`, `dependent`, `writers`, `consolidation_proposal`, and `curation_bundle` — notes automatic code-tree pairing (`memoryRoot` optional via `repo_id`/`contractPath`), `INV-`/`FAM-`/`WKN-`/`DPD-`/`ASM-`/`PPK-`/`FCL-` IDs, both CLI write commands (`agents-remember knowledge-ingest` and `agents-remember knowledge-bootstrap`), and `docs/reference/mcp-tools.md`. Separate implementation facts — stable ordering, paging, continuations, route-chain rows, family-complete internal selection, `writers` per-writer aggregates/report paths, and derived index/cache separation — belong to the MCP tool adapter and application reader layers (`mcp/tools/knowledge.py:94-104, 333, 742, 803` -> `application/knowledge_read.py`, `application/knowledge_reader/`, and `application/knowledge_writers_view.py:89`), not to the compact docstring at `knowledge.py:83`.

`knowledge_integrity_check` accepts `memoryRoot`, `codeRoot`, `contractPath`, and `baseCommits`, constructing `IntegrityCheckRequest`. `knowledge_write` delegates curator authoring to the same plan, write, refusal, and report behavior as the CLI route, with server settings for a raise, a default plan, an explicit file-write flag, and no Git commit. Implementation details (such as working-tree diff creating loose unreferenced Git objects without moving refs, index, or working files) belong to the diff/reader delegates and `docs/reference/mcp-tools.md`.

`context_packet` describes optional drift as reference-anchor and tree-validity measurement, with invariant currentness assigned to knowledge read/integrity and no repair performed there. The memory registrar mounts `citation_note_revision` with the leaf contract, card/reference identity, note, base digest, and dry-run flag; baseline adoption's short description distinguishes lifting the actionable drift gate from the paired-anchor validator (`R198.1-reference-anchor`).

### Worktree, task, and publication descriptions

Worktree registration advertises contract-addressed reconciliation with memory-sync choice, continue/cancel actions, the `repository-default` sync source, and the warning that memory merges only through `worktree_sync` and raw `git merge` is an unsupported hand edit. Status constructs a `TaskRef` and delegates read-only observation; enclosure adoption is present in both registrar and roster.

The pause/checkpoint distinction remains explicit in the registered descriptions. Pause releases atomic-series activation and hands control to the developer without publication, ref movement, commit, landing, or ledger row; it retains the master's branches, worktrees, enclosure, and unstarted leaves. Checkpoint landing publishes an unfinished master's accumulated committed pair to its source branch under explicitly requested developer approval, keeps the master open, and does not retire or clean it up.

Curator coherence's compact description names its four actions (`prepare`, `publish`, `inspect`, `validate`), `semantic_requirement_revision`, `delivery_attempt`, `caller`, either `expected_prepared_binding_digest` (from `prepare`) or the six explicit `expected_*` headers, inline or file-backed judgments (`judgments` or `judgments_file`), and points to `docs/tool-details.md`. Closeout queue's compact description names inspecting or rebuilding a sprint's waiting-only closeout queue (`valid-built`, `invalid-empty`, `blocked`), pointing to `docs/reference/mcp-tools.md`.

Worktree status and sync descriptions are compacted and now name their own states: status reports `worktree-started` and `carryover-pending`; sync reports `synced` and `sync-resolution-required`, while naming the `validate memory` step, pre-sync review marking, the `repository-default` sync source, and the warning that memory merges only through `worktree_sync` and raw `git merge` is an unsupported hand edit. The shared `task_doc` description is compacted to name its operation vocabulary (`create`, `set_field`, `set_step`, `linkage_report`, `retire_master`, `archive_sprint`, `reviews`, `graphs`), `alignmentSweep` on packet writes, and `directives` on memory-block findings. Core's `server_info`, `context_packet` and `read_ar_files` descriptions are compacted to the same admitted facts. These are description-only edits: no argument, refusal code, roster name or delegated owner changed.

### Skill transport

After proving the catalog servable, `capsule_serving.build_skills_extension` constructs a `SkillsExtension` (SEP-2133 `Extension`) carrying the `io.modelcontextprotocol/skills` capability, `skills/list` and `skills/get` `MethodBinding` entries, and `ResourceBinding` entries for `skill://index.json` and each served skill file, passed to `MCPServer(extensions=[...])` at server construction **before** any tool registrar runs (`mcp/server.py:542-560`; `register_task_tools` and `register_role_agent_tools` are adjacent in `TOOL_REGISTRARS` at `registration/__init__.py:35-45`), with `preserve_handshake_extensions` middleware restoring `capabilities.extensions` and `capabilities.experimental={}` on pre-2026 `initialize` responses. Both method handlers use the catalog registry. The optional directory-read method/capability is deliberately absent.

Closeout and landing compact descriptions name each route's states and knowledge-gate / durable-generation boundaries (with `docs/reference/mcp-tools.md` carrying the longer account). Direct landing exposes optional `leaf_id` and recovers via `worktree_operation_control`; closeout preview/apply name the knowledge-gate check and `knowledge-gate-refused` findings; integration, checkpoint landing, and recorded landing keep their exact transaction checks in their application owners.

## Invariants And Boundaries

- Preserve approved public schema shapes and registration order. A new advertised tool requires coordinated registrar, roster, response-model, and reference-document changes; a new family requires a tuple entry.
- Keep ordinary tool bodies focused on request construction and delegation.
- Keep semantic decisions and validation with their deciding owners.
- Keep runtime actor identity and private operation capabilities out of caller-invented identifiers.
- Do not add arbitrary-shell or arbitrary-command tools.
- Published descriptions must identify operation intent and refusal vocabulary accurately, including publication versus pause and preview versus mutation.

| Field                  | Value                                            |
| ---------------------- | ------------------------------------------------ |
| sourceRoute            | `mcp/src/agents_remember/mcp/registration`       |

## Citation preview and settings-initializer registration

The memory family extends the existing `citation_fix` declaration with flat `mode` and `run_id` fields. It preserves synchronous repair and admits background start only for preview.

`role_agents.py` mounts `user_settings_init` beside the three role tools and reads the caller's harness name from the served request's own client info, so a launch is told which harness the calling chat runs and is told nothing when the client named none.

### Typed `task_doc` Review Registration Schema

[tasks.py](tasks.py.md) exposes `TaskDocReviewFindingInput`, `TaskDocAddedFindingInput`, and `TaskDocReviewInput` (eight explicit fields including write-time validated `assumptions` and `formalReplay`, plus `extra="allow"` to stay within role schema byte ceilings) on `task_doc` with strict `StrictBool`/`StrictInt` scalar validation and `RepairDirective` fields.

## Evidence

- The role-agent registrar mounts `role_start`, `role_start_set`, `user_settings_init`, and `role_message`; the callables preserve their declared argument shapes and delegate to their application payload owners. [24]

- The task registrar composes closeout queue, curator coherence, task reopen, and finalizer tools with `task_doc` registration; the shared `task_doc` description names its operation vocabulary (`create`, `set_field`, `set_step`, `linkage_report`, `retire_master`, `archive_sprint`, `reviews`, `graphs`), `alignmentSweep` on packet writes, and `directives` on memory blocks. [33]
- The current composed ordinary source has 44 public names, including the mounted `user_settings_init`, `explainer_control`, and `citation_note_revision`; the composed registration modules (including `tasks.py` and `worktrees.py`) keep their declared argument shapes while their descriptions are compacted. [38]


- `register_role_agent_tools` owns the mounted role-agent declarations and dispatches them to their existing application payload owners. [40]
- One registered citation operation forwards the extended signature. [42]
- Lifecycle finalization proves the landed edge, completes a task once all steps are done, and reconciles its parent row (ancestors are not completed; leaves require a master). [1]
- Current single literal `PUBLIC_TOOLS` contains 44 ordinary public names and excludes `dispatch_agent`; the retained base export is the same roster object. [10]
- Current composed `PUBLIC_TOOLS` declares 44 ordinary names. [29]
- The integrity registrar mounts `knowledge_integrity_check` for converted-tree validation and leaf worklist reporting. [6]
- `_register_knowledge_integrity_check` binds `knowledge_integrity_check`. [7]
- The shared MCP adapter declares `_tool_payload` and forwards the whole tool result, optional projection, and optional fitter into response completion. [9]
- Skill resources, extension assembly, and index/file resource construction (`build_skills_extension` runs before all registrars in `mcp/server.py:542-560`). [31]
- SEP-2133 `SkillsExtension` registration, initialize handshake middleware, and catalog-backed `skills/list` and `skills/get` handlers. [32]
- `PUBLIC_TOOLS` roster and `mcp/tools/base.py` re-export; the root `PLR0913` exception at `pyproject.toml:38` supports flat MCP registration signatures. [11]
- `citation_fix` repairs moved citation anchors and authors sidecar references in a leaf memory worktree. [23]
- The ordered ordinary registrar tuple includes explainer control, and the same server adds the bound explainer surface only for a launch that bound it as an explainer seat. [41]


- `_register_knowledge_read` binds `knowledge_read` with `view` before optional `memoryRoot` and delegates to `tools.knowledge_read_payload`. [3]


- `knowledge_read` accepts nullable `compact: bool \\| None = None` alongside its pairing and query selectors. [4]


- The mounted knowledge tool registrar delegates read, diff, integrity, and writing to their distinct registrations. [22]

- `mcp/registration/tasks.py` publishes `TaskDocReviewInput` (including write-time validated `assumptions` and `formalReplay`) on the public `task_doc` schema. [43]

- `knowledge_read`'s docstring (`knowledge.py:83`) advertises all twelve views (including `curation_bundle`), optional `memoryRoot`, `INV-/FAM-/WKN-/DPD-/ASM-/PPK-/FCL-` IDs, and both CLI writer commands inside the 500-character raw description ceiling. [5]
- Compact `knowledge_read` docstring (`knowledge.py:83`) listing the 12 public views, auto-pairing, `INV-/FAM-/WKN-/DPD-/ASM-/PPK-/FCL-` IDs, CLI write commands, and docs reference; detailed reader behavior lives in application delegates. [2]

- Shared `TaskRef` locator vocabulary used by worktree status/attach registrations. [12]
- Closeout message input and invalid-field models (`CloseoutMessageInput`, `CloseoutInvalidField`). [13]
- Root `PLR0913` per-file ignore at `pyproject.toml:38` exempting registration modules for flat MCP signatures. [14]

- Worktree `worktree_sync` and `worktree_pause` tool registrations (`worktrees.py:149-178`), whose compacted descriptions name the `synced`/`sync-resolution-required` states and keep the memory-merge-only-here warning. [17]
- Core tool registrar (`core.py`: `server_info`, `context_packet`, `read_ar_files`, `runtime_install`) with compacted descriptions over unchanged signatures. [26]
