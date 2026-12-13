# mcp/src/agents_remember/application/curation_pipeline/backends/host_seat_scratch.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Ensures the single fixed, owner-checked reusable per-user folder used by `HostSeatBackend` outside all forbidden repository/workspace/coordination roots, creates exclusive `0o600` per-seat prompt files, unlinks only a retiring seat's tracked prompt files, and sweeps stale `>24h` crash-leftover prompt files on open.

## Code Commentary

`ensure_scratch_root(parent=None, forbidden_roots=(), now=None)` resolves the parent directory (defaulting to `_default_scratch_parent()`, which uses absolute `$XDG_STATE_HOME/agents-remember` or `~/.local/state/agents-remember` and raises `CurationBackendError` if `XDG_STATE_HOME` is relative) and targets the single fixed folder `SCRATCH_FOLDER_NAME = "ar-curation-pipeline"`. Before any `mkdir`, it checks confinement of both resolved parent and candidate against every resolved forbidden root (`_check_not_forbidden`), then runs `_lstat_if_present` and `_verify_owned_private_dir` (before `resolve()`) to refuse symlinks (`S_ISLNK`), non-directories (`not S_ISDIR`), foreign UIDs (`st_uid != os.getuid()`), and loose modes (`(mode & 0o077) != 0`, refusing without calling `chmod`). When absent, it creates the folder with `os.mkdir(candidate, 0o700)` (tolerating concurrent `FileExistsError`), re-runs `_lstat_required` and `_verify_owned_private_dir`, re-checks resolved confinement, and calls `_sweep_stale_prompt_files` to unlink only regular `prompt-*.txt` files older than `STALE_PROMPT_MAX_AGE_SECONDS` (`24 * 60 * 60`). `write_prompt_file(scratch, seat_token, call_id, prompt)` sanitizes `seat_token` (max 40 chars) and `call_id` (max 80 chars) into `prompt-<seat_token>-<call_id>.txt` and creates the file via `os.open(..., O_WRONLY | O_CREAT | O_EXCL | O_NOFOLLOW, 0o600)` so concurrent seats never collide. `remove_prompt_files(paths)` unlinks only the tracked paths owned by a retiring seat, never globbing or removing the shared folder (`remove_scratch` and `SCRATCH_PREFIX` do not exist).

## Relationships

Called exclusively by `host_seat.py`; receives production `forbidden_roots` from `factory._forbidden_roots`.

## Evidence

- `ensure_scratch_root` enforces forbidden-root confinement and pre/post-mkdir `lstat` ownership/`0o700` checks on `<state>/agents-remember/ar-curation-pipeline` and sweeps `>24h` regular `prompt-*.txt` leftovers; `write_prompt_file` creates `O_CREAT\|O_EXCL\|O_NOFOLLOW` `0o600` per-seat files; `remove_prompt_files` unlinks only tracked seat files. [1]
