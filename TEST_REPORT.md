# Desktop Toolkit 1.1.0 validation

Run on 2026-11-27 on Linux x86-64, kernel 6.18.57, glibc 2.41. GUI tests ran under Debian Xvfb with synthetic data. The original archive is recoverable as the local Git tag `v1.0.0-baseline`.

| Scope | Runtime and result |
|---|---|
| Supplied 1.0.0 automated baseline | CPython 3.12.14, pytest 9.2.0. 114 passed and 1 skipped in 30.86 s. The optional Vermin linter was unavailable during this run. |
| Supplied 1.0.0 GUI baseline | 18 passed on Linux/Xvfb. |
| 1.1.0 automated suite | CPython 3.12.14, pytest 9.2.0 and Vermin 1.9.2. **165 passed in 33.86 s.** |
| 1.1.0 automated legacy suite | CPython 3.6.15, pytest 6.2.5. **163 passed and 2 skipped in 33.44 s.** The skips were a Python 3.10+ standard-library enumeration check and optional Vermin detection. |
| 1.1.0 GUI | CPython 3.12.14 on Linux/Xvfb. **25 light-mode and 12 dark-mode checks passed.** All 12 pages rendered. |
| 1.1.0 legacy GUI | CPython 3.6.15 with Tcl/Tk 8.6.16 on Linux/Xvfb. **25 light-mode checks passed.** Tk clipboard round trip and ctypes import passed. |
| Standalone `desktop_toolkit.py` | Built from the modular tree on 3.12 and 3.6 and compared byte-for-byte. Copied into an empty directory and run using `-I -S`. All eight CLI self-tests passed on both runtimes. The 3.6 simulator GUI opened at 1280 × 800, and `--demo` completed the synthetic voice lookup. |

The legacy validation interpreter was compiled locally from official CPython 3.6.15 source using Linux-only build adjustments for glibc and GCC compatibility. This exercises the actual Python 3.6 runtime, Tk and ctypes on Linux. A corporate Windows Python 3.6 installation still needs the native checklist.

## Coverage

- Separate channel enablement, delays, follow-up routing and target calibration. Tests include two simultaneous arrivals of the same media and concurrent voice, email and item.
- Duplicate claims, stale actions, unknown and conflicting classifications, positive acceptance, manual acceptance, caller cancellation, and popup disappearance. A legacy assertion that expected inferred Connected from disappearance now asserts terminal Uncertain.
- Call-to-email isolation, mute permissions and current mute state, Stop and Emergency Stop, clipboard contention, focus guards, and authorized-target validation.
- Version 1 package compatibility and version 2 disabled routing import, bounded schema validation, paths, package integrity, local calibration, configuration recovery, and sanitized diagnostics.
- Tk page rendering, designer save and reorder, picker capture without clicking, native simulated and calibrated Accept actions, and the designer at a 1024 × 640 minimum. GUI checks interact with the toolkit and simulated desktop using the Tk driver.

[GUI results](docs/screenshots/gui_results.txt) · [Dark-mode results](docs/screenshots/gui_results_dark.txt) · [Screenshots](docs/screenshots)

## Performance

The benchmark samples startup, 20 seconds of idle CPU, and 20 simulated call-and-lookup runs on CPython 3.12.14. The configured answer delay is zero for this measurement. Run time includes the template's 0.30 s lookup wait and the 0.15 s clipboard settle. CPU is reported as a fraction of one core. The JSON contains the measurements and process peak RSS. Analytics time saved is a separate estimate based on configured values. [Benchmark results](docs/benchmark_results.json)

## Security and distribution

The source review and regressions cover import validation, authorization, race and cancellation handling, bounded storage and diagnostics. A PyPI advisory scan reported zero known vulnerabilities for the 12 resolved Windows amd64 candidate dependencies, including comtypes 1.5.0 and PyInstaller 6.22.3. That scan covers the candidate dependency set. The Linux legacy interpreter is end-of-life. [Security review](SECURITY.md)

## Blocked and unverified

| Area | Remaining validation |
|---|---|
| Windows startup, Win32, native clipboard, SendInput, UI Automation, picker, DPI and multi-monitor, tray, hotkeys, lock/recovery and single-instance behavior | An authorized Windows workstation was unavailable. Follow the [Windows checklist](docs/WINDOWS_VALIDATION.md). |
| WDE production | Popup classification uses synthetic evidence in the tests. Native popup structure, an authoritative interaction identity and state source, routing policy, and live behavior require an authorized test environment. WDE ships as detection-only. |
| Genesys Cloud production | The provider is an offline mock. Native Auto Answer, permission scopes, notification contracts, reconnect and handling policies need validation in an approved organization. [Migration plan](CLOUD_MIGRATION.md) |
| Visual recognition | The provider capability is reserved. The supported editions have no visual recognition implementation. |
| Windows EXE and publication | A Windows build and validation host was unavailable. The local release contains the standalone file and portable ZIP. GitHub CLI authentication failed and the repository has no approved remote. |

The evidence supports offline trial and enterprise review. Production approval requires the organization's validation and distribution process.
