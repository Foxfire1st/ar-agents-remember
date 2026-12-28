# pyproject.toml

## Governing Overview

[overview.md](overview.md)

## Purpose

Shared source-checkout configuration for lint, typing, coverage measurement, package ownership, complexity reports and pytest collection.

## Code Commentary

### Logic

Ruff keeps its syntax rewrites at Python 3.13 with one comment line stating that this is a **NON-runtime** policy — runtime requirements are separate — and enforces C901 and the PLR complexity rules. E501 and PLR2004 are explicit readability exceptions. Test callable/import exceptions are scoped to test files. Registration-only PLR0913 permits the flat MCP schema signatures; the source comment names a historical guard test, which is not a claim that the removed test remains collected.

Pyrefly covers the checkout's Python code (`project-includes = [".", ".dagger"]`, `disable-project-excludes-heuristics = true`) at Python 3.14 with explicit `search-path` entries for `mcp/src`, `mcp/test_support`, `mcp/tests`, `scripts` and `.dagger/src`, `enabled-ignores = ["type", "pyrefly", "pyright"]`, basic-level inference settings (`check-unannotated-defs = false`, `infer-return-types = "annotated"`, `infer-with-first-use = false`), `unbound-name` enabled across the tree, two global rule disables (`bad-override-mutable-attribute`, `bad-override-param-name`), and four per-path `[[tool.pyrefly.sub-config]]` blocks disabling `missing-argument` for Pydantic `model_construct` partial-fixture test files, while `project-excludes` skips virtual environments, dependency trees, build outputs and tool caches at any depth (`**/.git`, `**/__pycache__`, `**/.cache`, `**/.mypy_cache`, `**/.pytest_cache`, `**/.ruff_cache`, `**/.venv`, `**/*.egg-info`, `**/build`, `**/dist`, `**/node_modules`, `**/venv`) without a blanket dot-folder rule because tracked Python lives under `.dagger/`; hooks and the quality wrapper supply their validated index-known file list with `--force-exclude --python-interpreter-path <py>`. Coverage measurement includes branches and Python subprocesses for delivery reports; ordinary pytest is unmeasured. The coverage core is declared `ctrace`: Coverage 7.17.5 defaults to the `sysmon` core on CPython 3.14, which cannot switch dynamic contexts, while pytest-cov switches context per test under `--cov-context=test`; with `filterwarnings = error` every switch would fail the test and write a full warning traceback into the pytest report log. `ctrace` keeps those dynamic contexts and the retry evidence exact. Product and verification package roots are classified separately, and the file-size detector remains armed. The verification list now explicitly includes scripts/agent_evals alongside the Dagger quality package and test-support package.

Pytest defaults to four workers and excludes the integration marker. It collects the repository's class naming convention, excludes imported test classes, treats xfail success strictly, and requires registered markers/configuration. **Budgets are `unit_case_budget = 11000` (`pyproject.toml:394`) and `integration_case_budget = 2000` (`pyproject.toml:395`)** — collected cases, including parametrization, enforced on the selected population. **Both values moved for `260915-KS-L7`, and the move is a merged-line sizing defect rather than a defect of either side:** the merged base `4eb2b199` collected **1138 unit cases against a ceiling of 1100** *before any L7 line*, and because `pytest_collection_finish` raises `UsageError` on an over-budget population the whole unit run executed **zero** tests. The official line alone at its own tip `8dd62345` collected 1014/1100 and the KS parent `7db50f8f` collected 1003/1100 — **both green** — so the sizing question was ruled on by the master's owning seat and is not re-litigated here; the raise is **headroom, not a target**, and the earlier dated tradeoff entries above the pair are intact. The latest unit-only raise moves `unit_case_budget` from 10500 to 11000 on 2026-12-28 (recording the measured formal-verification unit suite counts, support/test sizes, and elapsed runtimes), following the 2026-12-01 raise from 10000 to 10500, L193's D460 direction from 6000 to 10000, L54's D299 direction from 5000 to 6000 and the earlier D226 direction from 4000 to 5000; integration remains 2000 (from D579), and the guard remains unchanged. L193's earlier dated unit-raise block attributes prior unit growth to the maintained-invariant master. The block records historical base populations, not a post-sync measurement; whole-lane runtime is explicitly deferred to the master's one full suite rather than invented here. Other raises carry their protection, case-count, support-size and runtime tradeoffs. The single testpaths declaration is mcp/tests. Warning policy has three explicit third-party exceptions. Current marker declarations distinguish integration, evidence categories and the inherited fitness selector; the removed environment-gated runner and old vendor matrix are not current execution routes.

**`260915-KS-L24` then raised the pair again — `unit_case_budget` 1250 -> 1500 and `integration_case_budget` 340 -> 400 — by the master's owning seat, recorded in the dated merge entry at `pyproject.toml:200-214`.** It is the same class of event as the L7 raise above and is recorded the same way: measured at the `ar/260915-ks-l11` candidate *before* this raise, the unit population was **1250 collected against a ceiling of 1250** and integration 322 against 340, so L11 landed exactly **on** the unit ceiling and its worker consolidated the whole KS-R11 evidence into 17 cases rather than raise it. Over-budget collection is not a slow gate but no gate — `pytest_collection_finish` refuses the ENTIRE unit population (`unit suite has N cases; budget is 1250`) — so the increment's remaining requirement leaves could not have collected a unit case at all. The raise is **headroom sized for those leaves, not a target**: the dated block states the case-count delta (+250 unit, +60 integration, 0 consumed at the raise), the runtime cost it could state (the L11 unit population of 1250 cases inside a 490.73s combined run under the pinned `-n=4`), and that it licenses no weaker case. The `260915-KS-L24` candidate consumes 18 of the unit headroom (1268 collected) and 0 of the integration headroom (322 collected).

**`260915-KS-L21` then raised the unit ceiling one further step — `unit_case_budget` 2200 -> 2300 — through the dated block at `pyproject.toml:227-255`.** It is the same class of event as the two raises above and is recorded the same way, from a measurement rather than from a plan: the line's population before the leaf, measured the same way at the base it was cut from (`a7076008`), was **2158 collected**, so the 2200 ceiling carried 42 cases of headroom; the leaf's own delta is **48 unit cases in one new module** (`mcp/tests/test_migration_census.py`); and the candidate measured **2206 collected against 2200**, i.e. **six cases over**. An over-budget population is not a slow lane but no lane — `pytest_collection_finish` raises `UsageError`, so the whole unit run refuses rather than running 2200 of them — which is exactly why the overage is not left to the next leaf. The raise is to **2300**, admitting the measured 2206 plus 94 of headroom for the two requirement leaves of this increment that have not landed (L22, L23) at the ten-to-fifteen unit cases per leaf the landed leaves measured. **No case, module, registration or lane member was deleted, deselected, consolidated away or weakened to fit 2200, and no rail was lowered**: the 48 cases were added first and the ceiling was raised afterwards. **Integration is not raised** — measured **394 collected** against 400, unchanged by this leaf, which adds no integration case; the six cases of integration headroom are reported rather than consumed.

Radon configuration shapes diagnostic reports. Coverage has no acceptance percentage floor; production CRAP20 review and exact report integrity belong to the quality owner, not a numerical floor in this file.

### Conventions

Keep configuration ownership singular. Changes to budgets require the protection and cost tradeoff specified by repository policy: the block above the key states the distinct protection, the case count, the support size and the measured runtime cost. **Every number in such a block must carry the command that reproduces it** — L7's round 2 found three load-independent line counts and both module wall times stale there because they had been measured before the round's own last edit, so the entry now names, in the entry itself, the command for each class of number (sizes by `wc -l`, populations by `pytest --collect-only`, wall times by repeated serial runs) and states that a wall time is a **range over a named run list** rather than a single measurement. Do not restore retired source-text census tests or infer their continued protection from historical comments.

### Invariants And Boundaries

Package installation metadata belongs to mcp/pyproject.toml. The root Ruff syntax policy and Pyrefly's Python version are separate declarations: Ruff's target is deliberately not a runtime statement. Test failures and structural checks remain enforcing. Branch-report validation is report integrity, not mandatory branch coverage. Ordinary host test results do not acquire lifecycle certification authority.

### Todos

No new configuration or test obligation is introduced here.


Superseded card wording retained for custody (not the current source locator or capture account):

> Pytest defaults to four workers and excludes the integration marker. It collects the repository's class naming convention, excludes imported test classes, treats xfail success strictly, and requires registered markers/configuration. **Budgets are `unit_case_budget = 10000` (`pyproject.toml:333`) and `integration_case_budget = 2000` (`pyproject.toml:334`)** — collected cases, including parametrization, enforced on the selected population. **Both values moved for `260915-KS-L7`, and the move is a merged-line sizing defect rather than a defect of either side:** the merged base `4eb2b199` collected **1138 unit cases against a ceiling of 1100** *before any L7 line*, and because `pytest_collection_finish` raises `UsageError` on an over-budget population the whole unit run executed **zero** tests. The official line alone at its own tip `8dd62345` collected 1014/1100 and the KS parent `7db50f8f` collected 1003/1100 — **both green** — so the sizing question was ruled on by the master's owning seat and is not re-litigated here; the raise is **headroom, not a target**, and the four earlier dated tradeoff entries above the pair are intact. The latest unit-only raise is L193's D460 direction from 6000 to 10000, after L54’s D299 direction from 5000 to 6000 and the earlier D226 direction from 4000 to 5000; each remains the developer-ruled headroom choice: the guard remains unchanged; those earlier unit-only raises neither added nor removed cases and left integration unchanged; D579 now raises integration to 2000. L193’s earlier dated unit-raise block attributes prior unit growth to the maintained-invariant master. The block records historical base populations, not a post-sync measurement; whole-lane runtime is explicitly deferred to the master's one full suite rather than invented here. Other raises carry their protection, case-count, support-size and runtime tradeoffs. The single testpaths declaration is mcp/tests. Warning policy has three explicit third-party exceptions. Current marker declarations distinguish integration, evidence categories and the inherited fitness selector; the removed environment-gated runner and old vendor matrix are not current execution routes.

Retained earlier citation wording, outside its current number: - Measurement and operational package ownership.


## Evidence

### Docs References

No configured external domain documentation applies.

### Repo-Internal References






- The current enforced pair is 11000 unit and 2000 integration (unit raised from 10500 on 2026-12-28; integration 2000 from D579; earlier 10500/2000, 10000/2000, 10000/1000, 6000/1000 and 5000/1000 readings are historical). The collection guard retains its authority. [11]




- Python lint policy and signature exception. [1]



- Pyrefly scope (`project-includes = [".", ".dagger"]`, `disable-project-excludes-heuristics = true`), depth-independent environment/cache exclusions disjoint from tracked Python, `search-path`, basic-level inference settings with `unbound-name` enabled, and four per-path `model_construct` sub-configs. [2]


- Coverage retains branch and Python-subprocess measurement and the file-size detector remains armed. Product roots name mcp/src/agents_remember; verification roots explicitly include .dagger/src/agents_remember_quality, mcp/test_support/agents_remember_test_support and scripts/agent_evals. These declarations classify operational ownership, not whether a package is installed. [3]
- The coverage core is declared `ctrace` so pytest-cov can switch dynamic per-test contexts on CPython 3.14. [15]


- Radon reports. [4]


- The pytest configuration section the budget pair lives in. [5]






- The current root declaration is unit_case_budget = 11000 and integration_case_budget = 2000; earlier dated budget raises in the block remain inherited history, not newly certified here. [6]




- **The dated merge entry that carries both lines' raise history verbatim — this master's `unit 1100 -> 1250`, then `1250 -> 1500` and `integration 300 -> 340`, then `1500 -> 1600` — beside the rule that each axis starts from the higher of the two lines' values and is then measured.** [7]


- **The dated block `260915-KS-L21` added immediately above the pair — measured 2158 collected at the base `a7076008`, 48 unit cases added by this leaf, 2206 collected against 2200, and the raise to 2300 sized for L22/L23 rather than filled — together with the integration measurement (394 against 400, unchanged) that the same block reports.** [8]


- Warning exceptions and current evidence markers; the anchor is the measured third-party exception the setting carries, because the setting name itself occurs repeatedly in the file and cannot anchor a unique claim. [9]





- Budgets, populations, collection and strictness, including the dated ceiling policy and tradeoff blocks. [10]




### Cross-Repo References

No cross-repository implementation is claimed.

### Integration headroom

On 2026-10-26, the integration ceiling rises from 1000 to 2000; unit remains 10000. The source-file cases protect Git listing, bounded reads and readable excluded citations. The original 16-case shape measured 18.56 s and independently 20.15 s; grouping preserved its scenarios in four cases and 14 subtests at 19.70 s. The two link-class regressions produce four cases and 16 subtests: v2 measured 27.47 s and v3 38.20 s. No case was weakened or moved to the unit lane. Both over-budget refusal directions remain enforced. These are scenario-run measurements, not whole-suite runtime or a claimed speedup.


- The dated raise block states the headroom, measured scenario costs, preserved refusal directions and the 2026-12-28 unit raise to 11000. [12]
