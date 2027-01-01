# dashboard/src/panels/settings/InstallationSection.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Strictly read-only Installation & Protection Settings section arranged in a 55/45 two-pane blueprint split displaying the allowlist-projected, secret-redacted `agents-remember-settings.json` summary alongside `settings.json` protection posture, honest loopback/dirfd trust-boundary guidance, and copyable open/close commands.

## Code Commentary

- `AppSettingsCard` and `PaseoRuntimeSummary` render `configPath`, `coordinationRoot`, `workspaceRoot`, registered `repositories`, `dashboard.{port,autoStart}`, `toolLog.{keepDays,maxBytes,enclosureMaxBytes}`, and `paseoRuntime.{listen,home,installPrefix,embed,providers}` where each provider lists only environment variable names (`envKeys`) beside a `redacted` badge — zero secret values, commands, or headers are rendered, and zero editable form inputs exist in this section.
- `InstallationSection` renders the `settings.json` path, file existence, file/folder protection modes (`444/555` closed-at-rest vs open), an explicit note covering the sole `POST /api/settings/user` dirfd transient unlock/relock carve-out, the loopback same-UID trust boundary, and `server_info.openUserSettings` crash recovery, plus `CopyCommandRow` controls for `closeCommand` and `editCommand`.

## Relationships

Rendered by `SettingsPanel.tsx` when `activeSection === 'installation'`, remaining readable even when `hostOnline === false`. Its read-only `installPrefix` and `listen` references are counted in `mcp/tests/paseo_allowance_table.py` (2 `ADDRESS` hits).

## Evidence

- `PaseoRuntimeSummary` and `AppSettingsCard` render allowlist-projected installation settings and provider `envKeys` with `Read-only`/`redacted` badges and zero editable inputs. [1]
- `InstallationSection` and `CopyCommandRow` display the 55/45 split, file/folder protection status, dirfd/loopback trust-boundary note, and copyable `closeCommand` and `editCommand` rows. [2]
