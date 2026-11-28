# mcp/tests/test_role_capsule_budgets_d694.py

## Governing Overview

[overview](overview.md)

## Purpose

Negative controls distinguish the frozen predecessor record `capsule-budgets-d694.json` from the renewed measurements and authored ceilings in `capsule-budgets-current.json`, through `capsule_budget_d694` and `capsule_budget_d695`. The predecessor keeps its pinned fingerprint, its limits and its 2,700-word step ceiling, and the d694 layer still applies them to capsules, declared details and the four linked templates. The live d695 layer rejects stale measurements, population drift and changed source identities without a word ceiling. The live-population case compares the current corpus measurements with the current record here and in `test_role_capsule_budgets.py`.

## Code Commentary

- The current record binds the real population: every compiled capsule, declared detail and the every-role digest measured from the corpus produces no finding against `capsule-budgets-current.json`.
- The frozen predecessor record is authenticated by a pinned whole-record fingerprint, and the d694 layer applies its authored ceilings and limits. The live record has no whole-record fingerprint check, and the d695 layer checks its renewed measurements and source identities without a word ceiling.
- For every measured key of either layer, a changed size is stale, a removed source leaves an orphan measurement, and an unregistered key lacks a measurement. In the d694 layer, capsule, declared-detail and linked-template sizes or limits above the record's authored ceilings fail; the live d695 layer applies no word ceiling to any area.
- The frozen predecessor record admits exactly the manifest's 28 declared step details and four linked ordinary templates (`file-card`, `repo-entity-catalog`, `repo-overview`, `route-local-overview`) under its 2,700-word step ceiling, each with its own limit; the live record's 2,750-word step field is authored and informational, and the live layer retires word ceilings. The template case measures an ordinary template at 2501 words through the live source check, which applies no size ceiling.
- Source identity is checked beyond word counts: same-size content edits, changed hashes or compiler-input revisions, missing files and source-inventory discrepancies are detected. The current classification controls reject detail/template population overlap and manifest or source-membership corruption.
- Synthetic fixture records exercise the current measurement, ceiling, classification and source-identity predicates. Ordinary templates retain measured source identities without acquiring a declared-detail ceiling.
- The frozen predecessor record keeps its own paths and ceilings, including a Curator capsule ceiling of 4177 words, and the current record pins its bytes and its helper by hash.

## Evidence

- The current record binds the real compiled population with no finding. [1]

- The frozen predecessor record rejects later growth and population drift. [10]
- The frozen predecessor record keeps a 4177-word Curator ceiling and its own detail population. [11]

- The current-layer predicates check renewed measurements, authored ceilings, source identities and frozen predecessor history. [12]

- Current measured keys reject stale sizes, orphan measurements and unregistered keys, with the renewal command named in the finding. [3]


- The current classification checks bind declared-detail and ordinary-template populations to the manifest. Word ceilings for capsules, step details and the digest are retired while freshness checks remain, and `COMPILED_CAPSULE_TOKEN_CEILINGS` (34 matrix keys) enforce compiled-capsule token ceilings whose failures name the measured size, ceiling and developer's decision. [4]



- An ordinary template above 2500 words carries no size limit. [5]


- Ordinary-template source identities and compiler-input revisions are checked; same-size content edits and missing sources produce findings that name the renewal command. [7]
