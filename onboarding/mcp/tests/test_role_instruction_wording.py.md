# mcp/tests/test_role_instruction_wording.py

## Governing Overview

[overview](overview.md)

## Purpose

Checks what a role is told: its delegation and seat boundaries, how it reaches its parent, peers and the
developer, which host tool names it may use and which it must not, and what its compiled capsule sends as
a return. The census is the router, the nine launcher role files (including `consolidator`) and their ten operations (including `consolidation`), delivered in
order and compared with the packaged copy's bytes.

## Code Commentary

### Logic

`InstructionFileWordingTests` reads the canonical skill tree and, through `PACKAGED`, the packaged serving
copy, and it compiles capsules with `role_capsules.compilation` and `skill_resources.capsule`.

- **Scope and authority.** `test_investigator_scope_report_and_authority_are_explicit` and
  `test_retired_investigator_wording_is_detected_when_reinserted` pin the Investigator's scope, report and
  authority and prove the retired wording is caught when reinserted; the first case also pins the
  Investigator's manifest tool list, ten tools from `server_info` to `knowledge_integrity_check` in
  public roster order.
- **Coordination and curation.** `test_current_coordination_and_curator_rules` and `test_direct_closeout_keeps_the_architect_and_its_existing_gates` keep the current coordination rules, read from the shared `CURRENT_COORDINATION_CLAUSES` table with section-bound deletion and relocation controls on each `COORDINATION_ACTION_STEPS` step, and the Architect's closeout gates with its kept clause and clean-preview `commit-approval-pending`/`request_commit_approval` and `intent_note` clauses.
- **Positive obligations.** `test_every_role_organises_its_harness_work_with_seat_boundaries`,
  `test_leaf_roles_and_operations_deliver_their_own_positive_obligations` and
  `test_removing_each_affirmative_clause_is_detected_on_its_surface` require each surface to state its own
  obligation and prove deleting a clause fails on that surface; `test_equivalent_preserved_identity_and_no_role_boundaries_are_allowed`
  keeps an equivalent phrasing admissible.
- **Busy retry.** `test_busy_retry_keeps_each_refusal_duty_on_the_delivered_surface` requires every leaf surface
  to deliver each full-store busy-retry facet, with a deletion control per facet. The affirmative-clause removal
  case also proves that the Worker, Reviewer and Curator reach `reference/message-handover.md` only through their
  role trigger and detail pointer, the manifest's reference entry and their operation's full-store route.
- **The census.** `test_the_surfaces_are_the_router_seven_roles_and_their_eight_operations` fixes the
  delivered set, and `test_no_forbidden_host_string_is_left_and_the_packaged_copy_is_the_same_text` compares
  the packaged copy with the canonical text.
- **Tool names.** `test_every_passage_that_names_an_ar_tool_names_the_task_tool_server`,
  `test_the_router_names_the_host_the_two_tools_and_the_only_tool_server` and
  `test_the_orientation_says_where_the_tools_are_and_what_a_reply_is` keep every mention of an AR tool tied
  to the task tool server.
- **Reach and return.** `test_each_role_is_told_how_to_reach_agents_and_the_developer` and `test_the_capsules_send_a_return_and_never_point_at_the_agent_chat` keep `role_message` as the way handovers and leaf awaits travel, while the Manager notifies its reporting recipient on outside-authority blocks and records a working-child wait in its status file and a `WAITING FOR <child>:` end line without sending a message; `test_the_workers_report_names_its_agent_id` keeps the Worker's report naming its own agent.
- **Sync and repair.** `test_a_clean_sync_keeps_the_review_and_a_repair_stays_visible` pins the conditional clean-sync clauses (including the Manager obtaining the Curator's refreshed read for a changed pair before routine closeout), Manager precedent/case-reservation clauses, and visible direct-repair clauses at their delivered audiences.

### Conventions

Wording is checked through `capsule_wording` and `leaf_instruction_wording`, which read a facet on its real
role, stage or detail surface and apply a deletion control, so a passing case means the clause is load
bearing on that surface.

### Invariants And Boundaries

- The packaged copy is the same text as the canonical source.
- No surface names a forbidden host string or points a seat at the agent chat instead of `role_message`.

Named-section deletion and relocation controls cover construction-cost escalation, continuation, exact freeze/check identity and design-guideline duties. Coordination assertions preserve staged Manager seat creation, empty-seat recovery and scoped manual repair; message duties are checked at their actual shared delivery step. These are source assertions/support behavior, not a fresh invocation, host result or AR acceptance.

## Evidence



- Compiled parented handovers distinguish fixed starter identity from ordinary return role/task addresses; leaf returns name the current Manager. [3]




- Current instruction cases require staged individual Manager starts: Worker at build, Reviewer at freeze and Curator after code PASS. Handover tests keep agent-ID and recorded-reporting-recipient developer questions distinct from ordinary role/task returns and pin held-message ordering and permission boundaries. The tool-description census still covers role_start_set beside role_start and role_message; those source-text checks prove no live recipient or host consumption. [4]




- The current source declares positive instruction-clause deletion controls and task-tool-server/host naming assertions; source presence supplies no executed test result or acceptance. [5]


- The module checks the manifest-derived router/role/operation surface set, forbidden-host and package-copy equality, named task-server usage, parent/developer routing and compiled role returns, together with current coordination wording. [6]


- The wording support resolves each facet through its actual addressed role, stage or declared detail and generates nonvacuous deletion controls; the delivered handoff detail must state the Git comparison of the leaf's code trees and the knowledge files in both memory trees. Current Curator tests keep foundation intake, producer checks, correct-write refusal steps and the selected-runtime writer admission; the Curator role requires admitted records to be read back. [8]

- The conditional sync (including the Curator's refreshed read for a changed pair before routine closeout), Manager precedent and visible direct-repair clauses are pinned at their delivered audiences. [9]

- The Architect's flat-mode closeout gates, its kept clause, and the clean-preview `commit-approval-pending`/`request_commit_approval` and `intent_note` clauses stay pinned. [10]


- The protected Manager clause separates automatic stage publication and master-row mirroring at start/finalize/abandon from task_doc set_status for an explicit correction or organizational-master completion. [12]



- Named-section deletion and relocation controls cover construction-cost escalation, continuation, exact freeze/check identity and design-guideline duties. Coordination assertions preserve staged Manager seat creation, empty-seat recovery and scoped manual repair; message duties are checked at their actual shared delivery step. These are source assertions/support behavior, not a fresh invocation, host result or AR acceptance. [13]



### Repo-Internal References (renewed)


- Instruction cases assert Investigator scope/report/mutation boundaries, current coordination, positive leaf-seat obligations, the task-tool-server vocabulary and compiled return/await channels. Their assertions distinguish a stored file from an explicit handover and establish no fresh test run. [1]


- The Investigator wording case checks scoped concern intake, report and remediation authority, and the canonical investigator role; no system-specialist role file, manifest entry or router mention remains. [2]



- The census pins the router, the nine launcher role files and their ten operations in delivered order. Anchor: `InstructionFileWordingTests.test_the_surfaces_are_the_router_seven_roles_and_their_eight_operations` [11]
