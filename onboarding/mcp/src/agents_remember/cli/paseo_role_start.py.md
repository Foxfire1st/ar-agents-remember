# mcp/src/agents_remember/cli/paseo_role_start.py

## Governing Overview

[Route overview](../../../overview.md)

## Purpose

Owns role and leaf-set start policy behind the role-tool facade.

## Code Commentary

### Logic

`start_rule_violation` checks the caller/target matrix and task containment. `start_role` obtains the caller's binding first; a tool server that no role launch started is refused with `caller-has-no-binding` and the dashboard pointer, and it never starts a parentless seat through the table. `start_role` and `start_leaf_set` share one current-operation catalog question, then use the existing dispatch and receipt owners. `_start_role` carries caller-harness identity, configured step-up and agent overrides into the typed request; it validates a bound free-agent override before configured-host dispatch. Leaf-set starts remain restricted to the owning Manager. Start answers retain explicit runtime and refusal outcomes; a leaf-set seat whose receipt records a second copy also carries the receipt-derived warning. A directly opened Reviewer or Curator on a leaf receives the applicable product start notice when its receipt records a running execution. A leaf-set start attaches the notice report to an opened seat. A held seat receives its notice at opening.

On consolidation leaves (`consolidationList` present), `start_leaf_set` launches the two-seat Consolidator/Reviewer set (Consolidator opened immediately, Reviewer held) and `start_role` admits Consolidator while refusing Worker and Curator; ordinary leaves without `consolidationList` refuse Consolidator. `MAY_START` is now imported from `cli/role_message_delivery.py` and admits `consolidator` under Manager/Architect.

Concurrent starts from one tool server share the launcher's transaction lock; `LOCK_WAIT_SECONDS` stays 60 seconds.

## Repo-Internal References




- The source implements the behavior and boundaries described above. [1]



## Docs References

No domain-documentation source is configured for this repository.

## Cross-Repo References

No external repository is cited by this file card.


- The direct start and leaf-set routes attach a product report for the applicable execution. [2]

- The source implements the behavior and boundaries described above. [1]
