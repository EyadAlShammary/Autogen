# Deploy Desktop Toolkit 1.1.0

## Choose an approved distribution

| Edition | Runtime | Use |
|---|---|---|
| `desktop_toolkit.py` | Existing Python 3.6+ with Tkinter, ctypes and zlib | One-file offline setup using the Python standard library |
| `desktop-toolkit-v1.1.0-portable.zip` | Same as the single file | Single file, a Windows launcher, documentation and generic simulator examples |
| Windows EXE | Built on Windows with maintained Python 3.11+ and PyInstaller 6 | Enterprise distribution after isolated validation and signing |

Python 3.6 has reached end of life. Use an already approved installation for the legacy edition. The bundled application runs locally without pip, an installer, network access, or administrator privileges. The standard-library edition uses Win32 access where supported. UI Automation selectors that require the optional `comtypes` dependency are available to the modern Windows edition after validation. The simulator does not require this dependency.

## Employee setup

1. Obtain the file or ZIP and its SHA-256 values through your approved software channel. Keep the name `desktop_toolkit.py`. If using the ZIP, extract it to a folder you can write to.
2. In a command prompt opened in that folder, check your interpreter with `python --version`. Run `python desktop_toolkit.py --selftest --simulation` for a local smoke check.
3. Run `python desktop_toolkit.py --simulation`. Use a clean data folder for any trial that shares a workstation with an existing installation. For example, add `--home "%LOCALAPPDATA%\DesktopToolkit-Sandbox"` to each command.
4. Open **Interaction Settings** and configure Call, Email, or Item. Start with one channel. Set its delay, test the detection rule, validate its Accept target, and optionally assign an approved workflow. Save settings before starting automation.
5. Use the simulator to generate an interaction and check the run in Activity. Test the Emergency Stop button and verify that the application stops or cancels the pending run. Reset Emergency Stop before resuming.
6. When testing a shared workflow, import a generic `.desktopflow` example or an approved package. Imports start disabled. Review the actions and conditions, calibrate targets on the local machine where needed, then run a dry run before activating it.

The WDE provider requires supported interaction identity and state evidence for live automated acceptance. This release can classify WDE popups with available evidence. Keep live handling manual where acceptance cannot be positively verified. The Genesys Cloud provider is a mock. See the verified and blocked checks in [Windows validation](WINDOWS_VALIDATION.md) and the [test report](../TEST_REPORT.md).

## Build and release

From the modular source tree, run:

```text
python build/build_single_file.py
python build/make_release.py
```

The single-file builder embeds the package's Python sources with the MIT license. It uses deterministic module ordering and has no download or extraction step at runtime. The release builder writes a portable ZIP, example packages and `SHA256SUMS.txt` to `release/`. Validate checksums against a copy obtained through an authenticated, approved source. A checksum checks content integrity. Publisher identity must come from the approved delivery channel or a verified digital signature.

The EXE build entry point is `build\build_windows.bat`. Run it on an approved, isolated Windows build host using approved dependency sources. The script runs automated tests and places the unsigned candidate under `dist\`. Validate the candidate against [Windows validation](WINDOWS_VALIDATION.md). Sign it with the organization's Authenticode certificate, use the approved timestamp service and independently verify the signature. Smoke-test the final signed binary on isolated Windows, then pass it to `python build/make_release.py --verified-exe PATH` to include its final bytes and hash. Have IT approve the software and any AppLocker or Windows Defender Application Control policy changes through the normal enterprise process.

## Rollback and removal

Close the application, then replace its file or folder with the prior approved version. Keep approved workflow exports from before the upgrade because older builds may refuse newer package formats. Use workflow history to restore a previous workflow revision. To remove the toolkit, close the tray application if it is running and delete the program files. The default Windows data directory is `%LOCALAPPDATA%\DesktopToolkit`. Retain or remove local data according to your organization's retention policy.

For support, check Activity for the failed step and reason. Review a sanitized Diagnostics export before sharing it. Emergency Stop is available in the app, with its global shortcut and tray entry where supported by the Windows provider.
