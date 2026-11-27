# Desktop Toolkit 1.1.0

Desktop Toolkit is a no-code desktop workflow editor and simulator for Windows automation. Configure separate acceptance delays and follow-up workflows for calls, emails, items and custom interaction types. Use the Workflow Designer to compose approved actions, conditions and sub-workflows.

| Component | Validation |
|---|---|
| Workflow engine, Tk interface, import/export, target resolution and Emergency Stop | Automated tests and Linux GUI checks using the simulator. See [TEST_REPORT.md](TEST_REPORT.md). |
| Genesys WDE | Popup classification and terminal uncertainty covered by synthetic tests. Live WDE is detection-only pending verified interaction identity and lifecycle evidence. |
| Genesys Cloud CX | Offline mock and documented integration design. See [CLOUD_MIGRATION.md](CLOUD_MIGRATION.md). |
| Windows desktop provider and EXE | Native validation requires an approved Windows workstation. See [WINDOWS_VALIDATION.md](docs/WINDOWS_VALIDATION.md). |

## Employee setup

1. Save the approved `desktop_toolkit.py` in a local folder. Python with Tkinter is required. The single-file legacy edition uses the standard library.
2. Open Command Prompt in that folder and run the self-test. Use the second command to open an isolated simulation profile.

   ```bat
   python desktop_toolkit.py --selftest --simulation --home "%TEMP%\DesktopToolkit-Simulation"
   python desktop_toolkit.py --simulation --home "%TEMP%\DesktopToolkit-Simulation"
   ```

3. Open **Interaction Settings**. Select **Inbound Call**, **Inbound Email** or **Inbound Item**, enable **Auto Accept** and enter the delay. Choose **Accept only** for basic use, or select an enabled workflow for follow-up actions. Save the settings and select **Start**.
4. Open the simulator from **Overview**. Choose the channel and select **Send interaction**. Review the outcome in **Activity**. Try **Dismiss popups without accepting** during a delay.
5. Use **Stop** to stop automation or **EMERGENCY STOP** to halt and cancel active runs. Start the toolkit again in simulation if you want to use the same isolated settings.

On an approved Windows workstation, use administrator-approved native Genesys handling where available. Toolkit WDE popup labels support classification only. Keep production acceptance manual unless your Genesys administrator configures a supported native feature. Windows input requires locally authorized applications and tested calibration.

## Workflows and local data

- **Workflow Designer** supports action properties, ordering, conditions, variables, sub-workflows, dry runs and debugging.
- **Configure Targets** captures visible controls. Target resolution checks application identity, selector uniqueness and visibility before input. Device-specific calibration stays in the local profile.
- **Workflows** imports and exports `.desktopflow` packages. Imports arrive disabled until reviewed, validated and enabled.
- Analytics and diagnostic exports use local aggregate data. Estimated time saved comes from workflow settings. Measured elapsed execution time is reported separately.
- Mute is off by default and requires a voice interaction with confirmed acceptance and a verified control state.

## Source and release

Run `run_desktop_toolkit.bat --simulation`, or run `PYTHONPATH=src python -m desktop_toolkit --simulation` from a Unix shell. Use `python build/build_single_file.py` to generate the standalone file from the modular source. See [DEPLOYMENT.md](docs/DEPLOYMENT.md) for the separate modern Windows build, checksums and signing.

[User guide](docs/USER_GUIDE.md) · [Architecture](ARCHITECTURE.md) · [Security](SECURITY.md) · [Simulator](simulator/README.md) · [Screenshots](docs/screenshots) · [Changelog](CHANGELOG.md)

Licensed under [MIT](LICENSE). The initial supplied source is preserved in Git under `v1.0.0-baseline`.
