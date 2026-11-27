# Changelog

## 1.1.0

- Added per-channel interaction settings and acceptance routing for Call, Email, Item and custom types.
- Replaced inferred WDE acceptance with terminal uncertainty. Live WDE remains detection-only.
- Expanded simulation, local aggregate analytics and workflow package sharing.
- Hardened interaction identity checks, target validation, recovery and diagnostic export.
- Added reproducible standalone Python and portable ZIP builds. Native Windows and EXE validation require a Windows workstation.

## 1.0.0 - 2026-11-26
Initial release (Priority 0 complete in simulation; Windows/Genesys providers unverified).
- Workflow engine: 22 actions, 11 triggers, conditions, variables, sub-workflows, retries, timeouts, verification, cancellation, resource locks, circuit breaker, dry run / shadow / safe mode, step debugger with breakpoints.
- Target detection: UIA selectors, Win32 properties, validated normalized coordinates; picker with highlight; repair wizard; per-profile calibration.
- Interaction state machine with per-interaction cancellation; simulated, WDE legacy and Genesys Cloud mock providers; capability registry.
- Recorder (authorized apps, clicks only). Import/export `.desktopflow` (schema v2, migration from v1, checksum, sanitization). Version history and rollback.
- Tk desktop UI with 11 pages, light/dark theme, Windows tray and global hotkeys, simulator with failure injection.
- Local aggregate analytics with CSV export and retention; diagnostics with sanitized export.
