# dashboard/src/cockpit/paseoPluginBridge.test.ts

## Governing Overview

[Route overview](../overview.md)

## Purpose

Owns the real plugin control-channel fixture cases extracted from the client-part suite, including native display confirmation and capability-gated early/failure reports.

## Code Commentary

The cases retain exact parent/origin admission, current-generation navigation, route/store/visible-chat confirmation, compact-layout fail-closed checks, teardown and SDK identity controls. Negotiated on-chat and load-failed cases distinguish being on the selected native screen from drawing its messages or reporting the application's failure pane. A dashboard without the advertised ability receives no new answer kind. Page/SDK/DOM fixtures do not certify actual native host timing, installation framing or post-release message delivery.

The `showing` cases observe the chat chosen through Paseo’s own navigation. No report or observation timer is started for a dashboard that has not advertised `showing`. After hello, the compact fixture reports the routed workspace’s stored focused chat even when its native `selection` is empty; a later focus change reports the new chat once, and not-found or terminal focus reports null. The wide/split fixture follows the focused one of the visible chats. None of these observations calls `openScreen`.

The `split-pane focused display confirmation` describe block exercises real `ar.open` confirmation across 2-pane (both focus directions), 3-pane (middle focused), and same-agent-in-two-panes layouts with unfocused load-error isolation. Its cases verify that a sibling's drawn chat never satisfies a loading or empty focused pane until the focused pane mounts (via DOM mutation or 250 ms timer alone), that sibling loading/error/not-found markers stay isolated while focused `load-failed` settles cleanly with zero residual timers, that mixed-width split panes (wide sibling + compact focused) and focused terminals prevent sibling identity bleed, that stale/terminal/unselected tab lag logs once-per-generation diagnostics (`no-focused-pane`, `tab-disagrees`, `pane-not-found`, `ambiguous-panes`, `scope-read-failed`) and settles on storage-only 250 ms ticks, that hidden cached duplicates and unknown `workspace-pane-chrome` elements do not stall confirmation while mid-wait duplicate visibility fails closed until cleared before emitting `shown` or `load-failed`, and that unwrapped flat-DOM multi-tab refusal, compact 2-pane stored layout confirmation, and plural `selection` are preserved. [5]

The compact fixture models display signs attributed to the pinned `@getpaseo/server 0.16.2` web build; the split-pane fixture models `workspace-pane-*` wrappers, desktop tab strips with `aria-selected`, compact switcher triggers, and inline loading/error/not-found/scroll markers from `@getpaseo/server 0.17.4` package and source inspection. Its DOM and timer cases exercise the control bridge against jsdom fixtures without establishing live browser execution.

## Evidence

- The extracted suite retains channel/native-display safety and checks capability-gated on-chat and native failure completion. [1]
- Showing is opt-in, follows compact native focus, suppresses duplicate reports, reports null for non-chat screens and navigates nothing. [2]
- The wide and split-pane showing fixture follows the stored focus among visible chats. [3]
- The compact DOM fixture names the pinned @getpaseo/server 0.16.2 release. [4]

- Split-pane display confirmation cases verify focused-pane scoping, cross-pane error/loading isolation, mixed-width and terminal focus, rate-limited diagnostics, mid-wait cached-pane uniqueness reconfirmation, and unwrapped fallback. [5]
