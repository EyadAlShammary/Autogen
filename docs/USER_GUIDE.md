# User guide

## Configure Auto Accept

In **Interaction Settings**, select Call, Email or Item. Turn on **Enable Auto Accept** for that
channel and enter its delay. Choose **Accept only** or select an enabled workflow that starts
with its follow-up actions. Acceptance and confirmation are added by the engine. Select
**Save Settings** and **Start**, then send an interaction from the simulator. Use **Disable All**
and **Save Settings** to return every channel to manual handling. Saving interaction
settings cancels queued automated work. Select **Start** when you are ready to resume.

**Advanced settings** exposes custom types and detection rules. Prefer distinctive static
labels. Use **Test Detection** with a synthetic label or a visible WDE popup. Conflicting
matches and unmatched labels remain manual. To use a visible Accept control instead of the
provider default, select **Configure Targets** and pick the accessible button. Validate it
in simulation before you enable the channel.

WDE can classify visible popup labels. Confirmed lifecycle evidence from a supported WDE
interface is required before the toolkit can automate acceptance. Consult your administrator
about native Genesys handling.

## Pages

- **Overview:** automation state, today's counts, recent runs, warnings (Safe Mode, blocked workflows, recovery notes). Shadow Mode toggle.
- **Workflows:** create, rename, duplicate, delete, enable/disable, run, dry run, export (one or many → bundle; sub-workflows are added automatically), import, validate & activate imports, history/rollback, reset failures.
- **Workflow Designer:**
  - Left: *Actions* toolbox (double-click to add), *Trigger*, *Vars*, *Targets* (pick/test/recalibrate), *Settings* (name, cooldown, max runtime, estimated time saved, sub-workflow approval).
  - Centre: ordered steps. *If* steps show *Then/Else* branches. Select a branch and add actions to fill it. Drag to reorder, or use Up/Down, Alt+↑/↓.
  - Right: properties (target, parameters, delay, timeout, retries, failure handling, preconditions, verification, note) → **Apply changes**.
  - Bottom: Validation, Execution output, Debugger (Step / Continue / Stop; *Breakpoint* toggles a breakpoint on the selected step).
  - Toolbar: Save (keeps version history), Validate, Test run, Dry run, Debug, Run step.
- **Recorder:** Start / Pause / Resume / Stop, remove unwanted clicks, save as workflow (targets are created automatically).
- **Targets:** per workflow, with status, Test (highlight), Recalibrate, coordinate fallback on/off, remove calibration, Repair wizard. Switch calibration profile.
- **Integrations:** choose providers, see the capability registry.
- **Templates:** create local copies of built-in or master templates.
- **Activity:** aggregates, action failure rates, run timeline with step details, CSV export, retention.
- **Diagnostics:** self-test, environment, sanitized export, log, Safe Mode, reset failure blocks.
- **Settings:** theme, mute permission, emergency shortcut, polling, circuit breaker, tray, **authorized applications**.

## Variables and text
Use `${name}` in *Paste text*, *Type text*, *Set variable* and *Notify*. Define variables on the *Vars* tab. Values are never exported.

## Conditions
Built with a dialog (no code): variable comparisons (equals, contains, matches regex, empty, …), UI element state (exists, visible, enabled, gone, toggled on/off), interaction state, the *allow mute* setting, and AND / OR / NOT combinations.

## Sharing workflows
Export → send the `.desktopflow` file → the recipient clicks Import. The workflow arrives disabled. The recipient clicks Validate & activate, recalibrates only the targets marked missing, runs a dry run, then enables it.

## Stop and recover

Use **Stop** to stop automated workflows. Use **EMERGENCY STOP** when something is unexpected.
Check Activity and calibrate the affected target before resetting the stop. Use Diagnostics
to export aggregate troubleshooting information. Start automation explicitly after reopening.
