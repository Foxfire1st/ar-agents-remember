# mcp/tests/test_host_release_contract.py

## Governing Overview

[overview](overview.md)

## Purpose

Holds the release-side contract of the Paseo host: the shipped host contract, host manifest, lock and plugin
SDK pin name one release, the plugin pin and the lock entry or archive a release names must agree, a retired selector is announced once on each public command and the dashboard line, and a
whole-file upgrade preserves the historical host block and every other settings family as user-file bytes.
The user-settings location guard refuses an old location before parsing either old or existing new bytes.

## Code Commentary

### Logic

Cases drive the CLI, `install.runtime`, `paseo_provision`, `paseo_start` and the daemon, with
`_user_settings_guard` writing the settings tree through `user_settings_location`.

- **One host release in the packaged files.** `test_host_contract_manifest_lock_and_plugin_sdk_name_one_host_release`
  reads the shipped files directly. The contract names `@getpaseo/cli`, and the host manifest's only dependency
  and the lock root's dependency are that package at the contract's version. Every top-level
  `node_modules/@getpaseo/*` entry of the lock (at least `cli`, `server` and `plugin`) carries that same
  version, because Paseo publishes its packages together and the installed host is one release only when all
  of them are. The plugin's `@getpaseo/plugin` development dependency equals it, and the plugin manifest's
  `>=` minimum admits it. The case pins no version number, so a release bump that moves every file together
  keeps it green.
- **Release concordance.** `test_plugin_pin_drift_fails_release_concordance` runs
  `scripts/check-host-contract.py` on the checkout, which must report nothing (contract, host manifest, lock
  root, the CLI lock entry and the plugin SDK pin agree), and then fails a drift between the plugin pin and the
  release in a copied tree, and `test_release_concordance_rejects_mismatched_lock_entry_or_archive` rejects a
  mismatched lock entry or archive.
- **Sandbox ports.** `test_public_sandbox_ports_reach_the_command_with_defaults_preserved` keeps the defaults
  when no port is given, and `test_public_sandbox_ports_refuse_invalid_live_and_equal_values_before_actions`
  refuses an invalid, live or equal pair before anything acts.
- **One notice.** `test_retired_selector_notice_once_on_each_public_command_and_dashboard_line` prints the
  retired-selector notice once per public command and on the dashboard line.
- **Old location.** `test_host_and_all_standalone_starters_refuse_old_location_before_any_write` calls only
  `require_user_settings_path`: it refuses before parsing an old file or an existing user file, and preserves
  both byte sequences.
- **Upgrade.** `test_whole_file_upgrade_retains_configured_host_and_all_other_families` upgrades the settings
  file as a whole and retains the configured host and every other family.
- **Sandbox isolation.** `test_sandbox_environment_reads_only_its_own_user_settings` keeps a sandbox reading
  only its own settings.

### Conventions

Cases assert on the settings bytes after the command as well as on its answer, so an accidental rewrite is
visible.

### Invariants And Boundaries

- A release names one plugin pin, and the lock entry or archive must agree with it.
- The host contract, host manifest, lock root, every top-level `@getpaseo` lock entry and the plugin SDK pin
  name the same release; the cases read the files and assert no particular version.
- The user-settings location guard refuses an old location before parsing settings; it never migrates silently.

## Evidence

- The plugin pin drift case. [1]
- The lock and archive concordance case. [3]

- The notice-once case. [4]

- The packaged-files case: the host contract, host manifest, lock root and every top-level `@getpaseo` lock entry name one release, the plugin SDK pin equals it, and the plugin manifest's minimum admits it. [5]
