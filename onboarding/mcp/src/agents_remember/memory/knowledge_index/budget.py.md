# mcp/src/agents_remember/memory/knowledge_index/budget.py

## Governing Overview

[memory route overview](../overview.md)

## Purpose

**The knowledge-index cache's working-set budget and the eviction it drives (LRL-R04).** One master's memory trees are one working set — both sides of every leaf review, about eighteen indexes of a hundred megabytes each. The budget is therefore stated three ways: a 16 GiB total, a 2 GiB guarantee and a 4 GiB ceiling for every active master. The module decides which files a pass removes when the total exceeds the budget, keeps the guarantees, reports the shortfall it cannot fit, and builds the read-only report.

## Code Commentary

### Logic

- `WorkingSetBudget(max_bytes, per_master_guarantee_bytes, per_master_ceiling_bytes)` defaults to 16/2/4 GiB and refuses, in `__post_init__`, a negative size, a guarantee above its ceiling and a ceiling above the total with `IndexBudgetError` naming the repair.
- `IndexEntry` is one file as a pass sees it: its bytes, its recency and the `MasterClaim`s it serves. `plan_eviction(entries, budget, keep=…)` sorts least recently used first and runs three classes while the total is over the budget: `retired_first` takes files no active master holds, `over_ceiling` takes the least recently used files of active masters above their ceiling, and `across_masters` takes the least recently used files across active masters — `_removable` refuses any file whose removal would drop an active master below its guarantee. `keep` (the file just built or opened) is never taken.
- `guarantee_shortfall` is the bytes by which the active masters' guarantees exceed the total, computed from the distinct active identities. `plan_eviction` returns an `EvictionPass` carrying what it removed, one `EvictionDecision` per file with its reason (`retired`, `ceiling`, `budget`), the bytes still over the budget and that shortfall.
- `report(entries, budget, recent_decisions=…)` sums the total once and each master's usage once per master it serves (`_master_bytes`), counts the unattributed share, and returns a `BudgetReport`: total, budget, guarantee, ceiling, unattributed bytes, one `MasterUsage` per identity with its repository, bytes, active state, guarantee and ceiling, the shortfall, the over-budget bytes and the bounded recent decisions.

### Conventions

- The defaults are named constants beside the module docstring; `RECENT_DECISION_LIMIT` bounds the recent list at 16.
- The module reads no file and writes nothing: it is a pure policy object over `IndexEntry` values, which the cache assembles and `attribution.current` resolves.

### Invariants And Boundaries

- **The guarantee is a floor, not a preference**: no class removes a file that would take an active master below `per_master_guarantee_bytes`, and a total that cannot fit the guarantees is reported instead of resolved.
- **The total counts a shared file once**; each master's usage counts it once for that master, so a tree two masters read is one file in the total and one contribution to each usage.
- **A retired or completed master keeps no guarantee**: only active claims contribute usage, floors and ceilings.

### Todos

None recorded.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The requirement packet `LRL-R04@v1` of task
`261128_intent-review-load-latency` lives outside the code and memory repositories, so it is named
here and not cited as a row.

### Repo-Internal References

The working-set budget's three classes and its report, used by `memory/knowledge_index/cache.py`.

### Cross-Repo References

No meaningful cross-repo references found: the budget reads the entries the cache hands it and nothing else.

No cross-repo boundary is crossed by this file.
