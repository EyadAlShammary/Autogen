# Security and privacy

Desktop Toolkit runs locally with the current user's privileges. Workflow actions come from a fixed catalog. The catalog and package validator provide no Python, shell, executable launch, URL opening, or remote code execution action. The application ships without telemetry, automatic updates, or a network service.

## Authorization and interaction safety

- Configure approved applications in **Settings → Authorized applications**. Windows input, recording, and target selection require an explicit, case-insensitive process name match. A window title pattern can further narrow the match. Process names and control selectors are lookup attributes. A local process may impersonate a process name or accessibility metadata. Use enterprise application allow-listing for publisher identity.
- Windows automation starts stopped. A user starts each session explicitly. Settings recovery disables Auto Accept and mute and switches to dry run. Workflows recovered from backup are disabled and require validation. Workflows restored from history stay disabled.
- Unknown or conflicting classifications have no automatic acceptance path. WDE popup disappearance produces uncertain state, which cancels the affected automation. The shipped WDE provider offers detection and leaves acceptance manual because there is no verified interaction identity or acceptance signal.
- Interaction-bound actions rely on the provider and engine's interaction checks. The simulator proves the behavior with synthetic evidence. Emergency Stop cancels active work and suppresses new automation. An action already delivered to another application may have taken effect.
- Use the picker to validate the actual control and its application. Coordinates are machine-specific and require fresh verification. Live application state can change between validation and OS input delivery.
- Mute requires explicit permission, a confirmed voice interaction, and a verified control state. Check with the contact-center owner for handling requirements.
- The recorder captures explicitly started mouse clicks in authorized windows. Pause or Stop ends capture until the user resumes or starts recording. Password targets are refused. The recorder collects no keystrokes.

## Workflow packages and local data

- Version 1 packages distributed with Desktop Toolkit 1.0.0 are supported. Version 2 adds portable classification rules, delays, and workflow assignments. Device-specific detection selectors and coordinate calibration stay local. The accept target may be shared as a workflow alias.
- Imports enforce bounded file and document sizes, schema and action validation, and case-insensitive identifier uniqueness. Workflows come in disabled and pending validation. The validation dialog requires current targets to resolve, and enabling is a separate user action. Imported assignments are disabled and fill unconfigured channels only.
- The package checksum detects damage. Publisher identity must be established separately through the enterprise distribution channel or a verified signature.
- Exports clear variable values, step notes, and edit history. Export checks block recognized credential field names, e-mail addresses, URLs, paths and long numeric identifiers. Names, selectors, detection phrases, and literal action values can contain organization-specific or personal text that pattern checks cannot recognize. Review these fields before confirming an export.
- Diagnostic archives include environment capabilities, counts, pass/fail checks, and run outcomes. They omit workflow names and IDs, paths, profile names, test messages, free-form errors, log tails, screenshots, and clipboard data.
- Analytics are local. Run durations are measured and time savings are estimates. Local activity can show workflow names. The aggregate CSV uses workflow IDs.
- Clipboard operations have bounded retries. Where the Windows provider supplies clipboard sequence tracking, restoration avoids overwriting intervening updates. Data may appear in OS clipboard history, synchronization, the receiving application, or other software that monitors the clipboard. Follow enterprise clipboard policy when processing caller data.

## Review and residual risks

| Area | Checked in source and local regressions | Residual risk or validation needed |
|---|---|---|
| Imported actions | Fixed catalog, disabled import, bounded regex backtracking, strict JSON, structural validation | Review the behavior of approved actions in authorized applications before enabling |
| Storage | Atomic file replacement, bounded reads, backup recovery, safe filenames and device-name checks | Anyone with write access to the local data directory can alter settings. A multi-workflow import can leave some disabled workflows saved if storage fails partway through |
| Unauthorized input | Application allow-list, selector and coordinate checks, guarded focus and clipboard | Win32, UI Automation and foreground behavior require Windows testing |
| Stale interactions | Interaction cancellation, duplicate suppression, positive confirmation gate | Production WDE identity and state evidence remain unverified |
| Sensitive data | Restricted recording, aggregate analytics, workflow export checks, allow-listed diagnostics | Local logs, workflow authoring fields, application names and the OS clipboard can contain sensitive text |
| Dependencies | PyPI advisory audit reported zero known vulnerabilities for 12 candidate Windows amd64 Python 3.12 package versions, including comtypes 1.5.0 and PyInstaller 6.22.3 | Audit covered the resolved Python packages. Python 3.6 is end of life. Native Windows components and a built executable require separate review |
| Distribution integrity | MIT license retained and SHA-256 manifest for local release | Enterprise review, signing, application control and authenticity verification remain deployment steps |

## Enterprise deployment

Use an approved software distribution channel. Verify release hashes against the manifest delivered through a trusted channel. For an approved Windows executable, apply the organization's Authenticode signing and timestamping process and enforce its normal AppLocker or WDAC rules. Preserve the source copyright and license. Approval to use the application internally does not establish authorization to publish organization-specific workflows, calibration or configuration.

Report suspected vulnerabilities to the approved IT security contact.
