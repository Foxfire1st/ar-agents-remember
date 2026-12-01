# mcp/tests/test_paseo_agent_tools.py

## Governing Overview

[Route overview](overview.md)

## Purpose and current source account

The suite checks the same-build tool definition and returned binding, a compact launch instruction, bounded regular handover artifacts, exclusive writers and exact retry refusal/reuse. New leaf launches use a real `role-reports` access folder and the canonical artifact path; retry restores a missing folder, refuses altered artifact bytes until deletion, and reuses the saved receipt/message without adding a link. Pre-existing alias receipts retain separate link-restoration and disagreement controls. The two storage generations are not interchangeable. These are dispatch/tool/artifact contracts, not proof that every provider uses the offered server correctly.

## Locator path beside the stored artifact

The hand-over cases read the written file through `canonicalPath`, which is the artifact beside the report, while the reference's `path` is the request's locator: the path the recovery note and the first message give the agent. The leaf retry that restores a removed report folder brings the same locator back, so the path the agent was given opens the restored bytes; the retry of a saved receipt compares `canonicalPath`, and the conflicting complete hand-over control passes a request id so publication settles a locator before writing. The recovery-note cases assert both the stored assignment beside the report and the reachable locator path, keep the receipt fields apart, and verify exact 600 acceptance and 601 refusal both outside `HOME` and under a 300-character `HOME` where the home folder counts as one character (`RecoveryNoteTests.test_the_limit_and_the_shortest_form_are_exact`).

The binding cases also accept the sprint-less shape for a manager, worker, reviewer or curator and a master-only Investigator, while a sprint-bound orchestrator without its sprint is refused.

The launch-definition case pins `AR_PLAYWRIGHT` in the explicit carried-environment register and checks that the host's module path appears unchanged in the tool-server definition. This is a definition-level environment assertion, not a browser load or page-publication result.

## The seat's tool-server definition

`ToolServerDefinitionTests` requires one exact definition from `tool_server_definition`: the launching interpreter runs this build's `mcp/seat/forwarder.py` isolated with `-I -S`, followed only by `--seat <agent id>` and `--config <settings file>`. The environment carries `PYTHONPATH` (the source tree, or empty for a package inside the interpreter), the write-location variables the launching process has, and the seat's binding variables. The case checks this for both package placements and three sets of launching variables, and refuses an empty interpreter. A held seat's receipt names the same forwarder command and `plannedServing` `seat server`, as a started seat's receipt does. These are definition and receipt assertions; the processes the definition starts are the subject of `test_paseo_tool_server_start.py`.

## Evidence

- The scoped current source carries the module/document behavior described above. [1]
- New real report folders and retained alias receipts have distinct retry controls. [2]
- The launch-definition case pins `AR_PLAYWRIGHT` in the explicit carried-environment register and checks that the host's module path appears unchanged in the tool-server definition. This is a definition-level environment assertion, not a browser load or page-publication result. [3]
- Exact recovery-note limit case verifies 600 acceptance and 601 refusal both outside `HOME` and under a 300-character `HOME` counting the home folder as one character. [6]

- The definition runs this build's forwarder isolated with only `--seat` and `--config`, and carries the source path, the launching write-location variables and the binding. [4]
- A held seat's receipt names the forwarder command and `plannedServing` `seat server`. [5]
