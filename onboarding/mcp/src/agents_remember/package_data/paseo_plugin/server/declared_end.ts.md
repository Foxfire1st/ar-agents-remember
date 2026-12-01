# mcp/src/agents_remember/package_data/paseo_plugin/server/declared_end.ts

## Governing Overview

[Native Paseo plugin](../overview.md)

## Purpose

Decide one declaring turn end after its declaration is judged: keep the seat's run of answered checks, cap a helper or background wait at three, write the capped and unrequested rows, compose the parent's one marked line, and arm the check — all through ports the turn-end module hands in, so the module holds no timer, host read or tracker of its own.

## Code Commentary

`countWaitCheck` increments a seat's run only when the ended turn was opened by the plugin's own check and no hand-off reset it, and keeps the map bounded like the silent-end run (the oldest seat is evicted past the caller's limit). `noteDeclaredEnd` asks `holdsCheckedWait` whether the open declaration holds a helper or background wait; only then does a check count. At or past `DECLARED_WAIT_CHECK_LIMIT` the end is capped: it writes one `<wait>-wait-capped` row per checked wait, adds a capped mark, arms no check and sends the seat nothing.

An unrequested agent wait adds one `agent-wait-unrequested` row and its own mark. Both marks on one end are joined into one precomposed parent line, shortened so the marks stay whole; a turn that did not complete gives the parent the line, the plain one when it carries no mark, because such a turn cannot report itself; any other end without a mark gives the parent nothing, a hand-off included, and a hand-off's end writes a `left-alone` `hand-off` row with `parentLine: "none"` (`withoutParentLine`). The parent send may span a close, unload or replacement declaration: when the opening wait is no longer the tracker's, the function returns without arming or announcing. Otherwise it arms the check only for a checked, uncapped wait and announces the open wait to the host-activity signal.

## Relationships

`agent_wait.ts` supplies the limit and the marks; `background_wait.ts` names the rows; `declared_wait_state.ts` says whether a checked wait is open and announces the wait; `turn_log.ts` builds the rows and marks the no-line row. `turn_ended.ts` builds the ports (`incomplete`, `answeredCheck`, the base line, the line limit, the run limit, the parent send, the check arming and the obsolete guard) and keeps the tracker, timers and gates. `agent_wait.test.ts` exercises the capped end, its reset, the combined wait and the missing-request line through the decision.

## Evidence

- A check counts only when the turn it opened was the plugin's check, and the per-seat run is bounded like the silent-end run. [1]
- A declaring end past the third check writes one capped row per checked wait, adds the count mark and arms no check. [2]
- An unrequested agent wait writes one unrequested row and one mark on the same parent line. [3]
- A parent send crossed by a close or a newer declaration arms and announces nothing. [5]

- The parent line carries every mark of the end and is sent for a marked end or a turn that did not complete; a hand-off alone gives no line and writes its no-line row. [4]
