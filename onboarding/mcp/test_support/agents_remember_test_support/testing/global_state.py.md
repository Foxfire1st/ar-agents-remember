# mcp/test_support/agents_remember_test_support/testing/global_state.py

## Governing Overview

[Python testing boundary](overview.md)

## Purpose

Owns the explicit registry of production module state that every supported pytest route snapshots
and restores. Lives in test support so production plugins do not import test helpers.

## Code Commentary

The grammar-parser (`canvas.kit_references._js_language`, `memory_quality.style.citations.grammars._process_typescript_anchor_identifier`, `memory_quality.style.citations.highlights_service._VERIFIED_BUNDLES`, `memory_quality.style.citations.highlights_service._COMPILED_BUNDLES`, `memory_quality.style.citations.highlights_service._HIGHLIGHT_CACHE`, `memory_quality.style.citations.highlights_service._HIGHLIGHT_CACHE_STATS`, `memory_quality.style.citations.language_cache._CUSTOM_DLL_HANDLES`, `memory_quality.style.citations.language_cache._LOADED_LANGUAGES`, `memory_quality.style.citations.language_cache._select_platform_wheel_cached`, `memory_quality.style.citations.language_cache._supported_platform_tags`, `memory_quality.style.citations.language_catalog.load_language_catalog`, `memory_quality.style.citations.language_scanner._REPO_LANGUAGE_SETS`, and `memory_quality.style.citations.tags_engine.compile_query`) and lifecycle-cache reset entries name process-owned caches cleared between test modules via `_clear_cache` or `_clear`. Request scopes clear their own owner maps when they leave.

`PROCESS_MUTABLE_STATES` is a closed register of syntactically discovered product process state.
Each row names its owner, treatment and reason. The four treatments are `restored`, `reset`, `constant for tests` and `quiescent`. The knowledge-index `_builds` dictionary and `_active_temps` set use `quiescent`. The cache owns their cleanup. The in-process thread success and failure tests check both collections for the fixture directory after the threads finish.
The companion source guard rejects unregistered, stale and duplicate rows; this is a governed
syntactic population, not a claim to discover every possible mutable object.

`OWNED_MUTABLE_STATES` derives only the restored rows: the checkout execution declaration, worklist
item-kind registrations and knowledge-validator registrations. Loaded restored owners are snapshotted
per test and restored before reporting leaks. Import-time-only registries retain their rows, including
registrations from deferred imports. Reset rows are handled before and after each test module, only
when their owner is already in `sys.modules`; resetting never imports a product module.

The closed register includes `agents_remember.kernel.primitives.runtime_config._LEGACY_GATE_DELEGATION_WARNED` with the default `reset` treatment and `_clear` resetter between test modules rather than per-test restoration. It also retains ordinary `_clear` resets for closeout digest-file stats and lifecycle operation location/record caches. The removed session-log cache, ambient singleton, and retired `mcp` 1.x patch guards (`compact_content` and `capsule_serving`/`skills_extension` session/dispatcher patches) are not reset owners. No scanner exemption or production reset applies; restored rows keep their per-test treatment.

The reset register also includes measured answer-folder budgets, suspended held-message sweep walks, message-stem counters, atomic-write temporary paths, the installed tool-event writer, `cli.pipeline.delivery_intents._IN_FLIGHT_INTENTS` (cleared between test modules via `_clear`), `serving.background_accounting._BackgroundPool.executor` (drained under `_BACKGROUND_POOL_LOCK` and cleared by `_reset_background_pool`), `serving.projections.host_activity` `_ENDINGS` and `_ROLE_RECORDS`, `application.role_capsules.wire_budget._wire_encoding` (`@lru_cache`, cleared via `_clear_cache` between test modules), `application.settings.locks._IN_PROCESS_LOCKS` (forgetting per-path settings write mutexes after a test module's contenders have ended), and `application.curation_pipeline.backends.token_gate._encoding` (cached vendored `tiktoken` encoding cleared via `_clear_cache` between test modules). It also forgets `memory.knowledge_index.parse_cache._RESOLVED_CLASSES`, the record classes a preceding module's pickle payloads resolved, so a later module's parse decision cannot depend on import order. It also forgets `application.review_prewarm._PREWARM`, the landing prewarm worker a preceding module's landing request made; the module's own `reset_landed_base_prewarm` closes that worker's thread and child, so the register row only drops the reference. It also forgets `kernel.read_cancellation.PAGE_READS` held page opens and active read counts and `serving.review_open_observation.OPEN_OBSERVATIONS` open observations, page streams and the bound opened callback. Sweep walks and the writer delegate cleanup to their owning resetters rather than merely clearing a wrapper mapping.

The register also forgets the seat forwarder's handed-over children, `mcp.seat.children._handed_over`. `_reap_handed_over` makes one `waitpid` with `WNOHANG` per id: a child that has ended is reaped and leaves the set, an id that is no child of this process (`ChildProcessError`) leaves it too, and a child that is still running stays in the same set for the module's own deferred reap. The resetter waits for nothing and signals nothing. The register also declares `mcp.serving_way._declared` again as the default serving way, a full server on its own streams, through `_declare_default_serving_way`, so a module that declared a seat server or a fallback does not set the serving way of a later module.

Cleanup follows the resource owner: wait for quality workers under their lock before clearing runs;
terminate and reap this process's tracked children; clear caches,
services and lock bookkeeping; undo installed wrappers together with their installation guards.
`begin_pytest_process` keeps one typed session snapshot and declares test mode;
`end_pytest_process` restores that snapshot. `preserve_owned_mutable_state` contains an entry point
whose contract deliberately sets process state.

## Invariants And Boundaries

- Each discovered state has exactly one justified treatment; constants survive deferred registration.
- Module cleanup resets loaded owners without importing new production modules.
- Restoration happens before a leak becomes a failure so later tests cannot inherit it.
- Begin/end are safe across every pytest exit path and repeated end calls.
- The reset register also forgets master-architect host adapters, explainer in-flight send/build ledgers, and per-root move watches between modules. `kernel.worktree_service_binding` is absent from the register because its `_WorktreeServiceBinding` service supplier is one holder object reset explicitly before and after each module by the shared pytest module fixture.

## Evidence

### Repo-Internal References

- The one owned state register is explicit. [1]

- Module reset uses already-loaded owners only. [4]

- Worker completion precedes clearing the quality-run registry. [5]

- Only process-owned spawned children are terminated and reaped. [7]

- Process snapshot and restore use one typed state owner. [2]


- The closed register gives each registered process state one treatment and a reason, including `highlights_service`, `language_cache` (`_CUSTOM_DLL_HANDLES`, `_LOADED_LANGUAGES`, `_select_platform_wheel_cached`, `_supported_platform_tags`), `language_catalog`, `language_scanner`, `tags_engine`, `application.settings.locks._IN_PROCESS_LOCKS`, and `application.curation_pipeline.backends.token_gate._encoding` caches. [3]
- The register also forgets `PAGE_READS` held opens and `OPEN_OBSERVATIONS` page streams between test modules. [14]

- Resetting loaded owners delegates sweep cleanup and tool-writer cleanup to their resetters. [8]
- The closed process registry gives _LEGACY_GATE_DELEGATION_WARNED the default _clear reset between test modules when its owner is already loaded. [9]
- The closeout digest-file stats, lifecycle location cache and process-owned lifecycle operation-record memo use ordinary _clear resets between test modules. [10]
- The reset register discards loaded master-architect host adapters, Explainer send and build ledgers, and per-root move watches between test modules. [11]
- The reset register clears `canvas.kit_references._js_language` with `_clear_cache` between test modules to forget loaded JavaScript grammar memoization. [13]
- The handed-over-children resetter reaps without blocking, drops ended children and ids that are no longer this process's children, and keeps a running child; the serving-way resetter declares the default way again. [15]
- The register rows name `mcp.seat.children._handed_over` and `mcp.serving_way._declared` with those resetters. [16]
