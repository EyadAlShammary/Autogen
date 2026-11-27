# Windows validation for v1.1.0

The Codex validation host ran Linux. No authorized Windows workstation, Windows VM, or Genesys Workspace Desktop Edition (WDE) test environment was available. Win32, UI Automation, native clipboard and input, global hotkeys, system tray, multi-monitor behavior, and the Windows EXE are unverified. The simulated provider exercises shared workflow code and synthetic desktop behavior.

Run the following on an authorized Windows test workstation with synthetic data and local test apps. Start with `python desktop_toolkit.py --simulation --selftest`, then run `python desktop_toolkit.py --selftest` and launch the application. Repeat using the modern Windows build and record the OS build, architecture, runtime, display setup, exact application version, and result for each row.

| Check | Expected result | Native validation |
| --- | --- | --- |
| Launch and resize the GUI | Opens with the installed Tk runtime. Setup, targets, and workflow designer stay usable at minimum size and at each display scale. | Blocked |
| Launch twice and restart | The duplicate exits without running workflows. Restart leaves automation stopped. | Blocked |
| Tray menu | Open, Start, Pause, Stop, Emergency Stop, and Exit operate on the current instance. | Blocked |
| Global Emergency Stop | Ctrl+Shift+F12 cancels pending workflow actions with a test app focused. Break-on-failure and cancel behavior remain visible in the app. | Blocked |
| Window enumeration and identity | Finds authorized windows by executable, class, and title. An overlapping or similarly named unauthorized application receives no input. | Blocked |
| Target picker and highlight | Ctrl captures the verified control and Esc cancels. A second window or overlapping control blocks input. The picker excludes password fields. | Blocked |
| UI Automation | Modern runtime identifies a supported control through Automation ID or corroborating properties. Legacy runtime uses available native control properties. | Blocked |
| DPI, monitor changes, movement, and resizing | Test 100%, 125%, and 150%, including a display left or above the primary. A reliable selector follows the control. Coordinate fallback requires the calibrated control to remain identifiable. | Blocked |
| Clipboard contention and privacy | A local test app holds the clipboard to exercise bounded retries. Manual changes survive restoration. Clipboard formats the toolkit cannot preserve stop the action. | Blocked |
| Native keyboard and mouse input | Authorized test windows receive intended clicks and keystrokes. Unexpected focus changes, secure desktops, and elevated targets fail safely. | Blocked |
| Lock, reconnect, and sleep | Lock or disconnect during pending input. Upon reconnect, a stale action cannot operate on a newer interaction. | Blocked |
| Recorder | Explicitly start, pause, resume, and stop. Capture authorized click targets only. Validate and preview recorded targets before activating the workflow. | Blocked |
| Desktop recovery | Close or crash the application during the delay, restart, and confirm that pending actions do not resume. | Blocked |
| WDE | Use a test agent and synthetic inbound call, email, and item. Observe title and control evidence without recording identifiers. Popup disappearance must not yield confirmed acceptance. Real automatic acceptance stays disabled until an authoritative provider contract is verified. | Blocked |
| Enterprise EXE | Build with a supported Python on Windows, sign under the approved organizational process, and run the full checklist under ordinary application-control and antivirus settings. | Blocked |
| Idle performance | Record sampling method, idle CPU, memory, and active poll CPU over ten minutes on the named test workstation. | Blocked |
