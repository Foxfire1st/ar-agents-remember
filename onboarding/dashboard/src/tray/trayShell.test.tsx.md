# dashboard/src/tray/trayShell.test.tsx

## Governing Overview

[Route overview](overview.md)

## Purpose

Checks shell tray composition and review-column first-target behavior.

## Code Commentary

### Logic

Tray button stays outside five radio views (`Chats`, `Operations`, `Knowledge`, `File Viewer`, `Settings`); dock is beside stable frame; river switches dock to corner without changing generation; Chats uses own column; review pick minimizes without opening column; explicit expansion opens column and resolves default; explicit choice and leaving cancel the pending default.

CockpitShell with stubbed review surface containing a real AddToTray and mocked frame/document-chat/seat reads.

### Invariants And Boundaries

Stand-in review does not establish full review surface behavior or browser geometry; source identity/generation assertions are DOM level.

## Evidence

- Checks shell tray composition and review-column first-target behavior. [2]
- Checks shell tray composition and review-column first-target behavior. [3]
- Checks shell tray composition and review-column first-target behavior. [4]

The review-column cases expect the explainer placeholder identity as the automatically published default. The separate explicit a-arch target remains untouched while the shown identity changes. The stand-in surface/frame setup proves shell composition and pending-default behavior rather than live host delivery.

- Checks shell tray composition (Tray button outside the five view tabs) and review-column first-target behavior. [1]
- The review-column cases expect the explainer placeholder identity as the automatically published default while keeping explicit targets untouched; asserts shell composition over five view tabs rather than live host delivery. [5]
