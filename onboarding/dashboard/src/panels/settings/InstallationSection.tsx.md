# dashboard/src/panels/settings/InstallationSection.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Strictly read-only Installation & Protection Settings section arranged as one centered single column (`singleColumnStack`) of hairline-separated `flowSection` blocks displaying the allowlist-projected, secret-redacted `agents-remember-settings.json` summary above `settings.json` protection posture, honest loopback/dirfd trust-boundary guidance, and copyable open/close commands.

## Code Commentary

- `AppSettingsDetails`, `PaseoRuntimeSection`, and `ConfiguredProvidersSection` render `configPath`, `coordinationRoot`, `workspaceRoot`, registered `repositories`, `dashboard.{port,autoStart}`, `toolLog.{keepDays,maxBytes,enclosureMaxBytes}`, and `paseoRuntime.{listen,home,installPrefix,embed,providers}` using definition lists and hairline-separated blocks: `Read-only · Redacted` on the Installation header, `redacted` on Paseo Runtime, and a single quiet section-level `Redacted` badge on `Configured Providers` (each provider row lists its `providerId` and `envKeys` chips without repeating per-provider badges) — zero secret values, commands, or headers are rendered, and zero editable form inputs exist in this section.
- `InstallationSection` renders the `settings.json` path, file existence, file/folder protection modes (`444/555` closed-at-rest vs open), an explicit note covering the sole `POST /api/settings/user` dirfd transient unlock/relock carve-out, the loopback same-UID trust boundary, and `server_info.openUserSettings` crash recovery, plus `CopyCommandRow` controls for `closeCommand` and `editCommand`.

## Relationships

Rendered by `SettingsPanel.tsx` when `activeSection === 'installation'`, remaining readable even when `hostOnline === false`. Its read-only `installPrefix` and `listen` references are counted in `mcp/tests/paseo_allowance_table.py` (2 `ADDRESS` hits).

## Evidence

- `AppSettingsDetails`, `PaseoRuntimeSection`, and `ConfiguredProvidersSection` render allowlist-projected installation settings and provider `envKeys` with section-level `Read-only · Redacted` / `redacted` / `Redacted` badges and zero editable inputs. [1]
- `InstallationSection` and `CopyCommandRow` render the centered single-column read-only stack, file/folder protection status, dirfd/loopback trust-boundary note, and copyable `closeCommand` and `editCommand` rows. [2]
