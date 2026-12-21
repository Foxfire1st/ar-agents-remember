# mcp/src/agents_remember/cli/role_activity.py

[governing overview](../../../overview.md)

## Purpose

Publish receipt-bound role identity before native start or resume can emit its first event.

## Commentary

`publish_receipt_role_agent` validates stored selection and agent/report identity, then publishes role, qualified task/master/sprint key (or Projects) and reportPath. `unpublish_receipt_role_agent` resolves `configured_paseo_runtime` and delegates best-effort removal of one retired or spawn-failed seat's `agent_id` from `role-agents.json` to `serving/paseo/paseo_plugin_files.unpublish_role_agent` without disturbing other seats or replacement generations. Missing runtime/report or config/filesystem failure is best effort; malformed selection validation can still raise. `resume_role_agent` publishes before native resume. Neither boundary proves plugin consumption or task acceptance.

Receipt identity construction is shared with dashboard registry recovery. Runtime, report, role and task facts must be usable before the receipt can publish a row.

## Evidence



- Publish receipt-bound role identity before native start or resume can emit its first event. [1]
