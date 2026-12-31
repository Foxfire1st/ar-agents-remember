# mcp/src/agents_remember/application/settings/app_projection.py

## Governing Overview

See [`mcp/src/agents_remember/application/overview.md`](../overview.md).

## Purpose

Project only explicitly allowlisted installation settings keys so provider `env` values, commands, headers, and arbitrary extra fields never leave the backend.

## Code Commentary

`project_app_settings(config)` reads raw installation JSON via `_read_raw_app_json`, which returns `{}` when the config path is missing or raises `OSError`, `UnicodeDecodeError`, or `ValueError`, and also when the decoded value is not a dict. `coordinationRoot` and `workspaceRoot` fall back to the runtime config paths; `repositories` is a sorted list of repo ids when the raw value is a dict, otherwise the configured `allowed_repo_ids`. `_project_dashboard` and `_project_tool_log` accept only correctly typed scalars (`_int_or` rejects `bool`) and otherwise fall back to `McpRuntimeConfig` defaults such as `DEFAULT_DASHBOARD_PORT` and the tool-log defaults. `_project_paseo_runtime` returns `None` for a non-dict block, keeps only embed entries with both string `dashboardOrigin` and `frameBaseUrl`, and reduces each provider to sorted environment variable names with `redacted=True`; command, headers, and secret values are never copied. Every emitted DTO carries `redacted=True`.

## Relationships

Uses `kernel.primitives.runtime_config` (`McpRuntimeConfig`, dashboard and tool-log defaults) and the `models.settings.responses` projection DTOs; called by `application/settings/service.py` `get_settings_state` to populate the `appSettings` field.

## Evidence

- The projection emits only allowlisted keys and marks every section redacted, so provider commands, headers, and env values stay inside the backend.
- Type-guarded helpers fall back to runtime-config defaults instead of trusting raw JSON shapes.
- project_app_settings reads raw installation JSON defensively and emits only allowlisted dashboard, tool-log, and Paseo runtime keys with provider env names only and redacted flags set. [1]
