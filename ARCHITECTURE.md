# Architecture

## Layers

```
 Desktop UI (Tk/ttk)          ui/app.py, designer.py, pages.py, simulator.py, picker.py
   │  (Tk thread; worker events arrive through an EventBus queue drained every 100 ms)
 Runtime (wiring)             runtime.py
   ├─ Workflow Library        storage/library.py      one JSON per workflow + version history
   ├─ Configuration Manager   storage/config.py       validated settings, atomic writes
   ├─ Calibration Engine      storage/calibration.py  per-profile, never exported
   ├─ Import/Export Manager   storage/package.py      .desktopflow, checksum, sanitization
   ├─ Local Analytics         analytics.py            aggregate daily buckets, retention
   ├─ Diagnostics             diagnostics.py          self-test, sanitized export
   ├─ Recorder                recorder.py             clicks in authorized apps only
   │
   ├─ Automation Core
   │   ├─ Workflow Engine     core/engine.py          step pipeline, modes, debugger
   │   ├─ Action catalogue    core/actions.py         the ONLY executable actions
   │   ├─ Condition Engine    core/conditions.py      structured JSON conditions, ${var}
   │   ├─ Validation          core/schema.py          limits, migration, semantics
   │   ├─ Trigger Engine      core/triggers.py        generic + telephony triggers
   │   ├─ Interaction SM      core/state_machine.py   lifecycle + per-interaction tokens
   │   ├─ Clipboard Manager   core/clipboard.py
   │   └─ Locks/cancellation  core/locks.py, core/cancel.py
   │
   ├─ Target Detection        targets/resolver.py     layered selectors + safety checks
   │
   └─ Providers (capability registry: providers/registry.py, providers/base.py)
       ├─ DesktopProvider      simulation.SimulatedDesktop | win32.Win32Desktop
       └─ InteractionProvider  simulation | genesys_wde (legacy adapter) | genesys_cloud (mock) | none
```

Workflow definitions only reference **action names, target aliases, variables and
conditions**. They never reference Win32, UIA, Genesys or coordinates directly, so the same
workflow runs against the simulator, a Windows desktop or a future cloud provider.

## Step execution pipeline (`Engine._exec_step`)

1. Disabled → skipped. Step budget (1000 per run) guards against runaway loops.
2. Cancellation check (emergency stop ∪ interaction token ∪ run token ∪ max runtime).
3. Pause gate, then debugger gate (step mode or breakpoint).
4. Capability check against the active providers. A clear compatibility message if unsupported.
5. Interaction still live (for side-effect steps of interaction-bound runs).
6. Preconditions (structured conditions).
7. Delay (cancellable sleep).
8. Up to 1 + retries (max 5) attempts, each under resource locks (`input`, `clipboard`) and the
   step timeout. Targets are **resolved and validated immediately before** input is sent.
9. Post-execution verification (polled until the timeout).
10. On failure: `stop` (default) or `continue`. Repeated workflow failures open the circuit
    breaker, which blocks the workflow until a manual reset.

Modes: **normal**, **dry run** (targets resolved, no input sent), **shadow** (triggers run dry
runs), and **Safe Mode** (global: everything is a dry run).

## Target detection

Priority: UIA selector → window/control properties → local visual (reserved provider capability) → validated normalized coordinates (only if `allow_coordinates`).

Validation before any input: session interactive; window matches the pattern, process and class;
the app is in the **authorized list**; window unique (or the unique foreground one); not
minimized; point inside the window; on a connected monitor; topmost at that point (not
covered). For coordinates, also: same process/class fingerprint as calibration, aspect within
35 %, scale 0.5–2×, and the element type/name at the point matches (when UIA is available).
DPI: the Windows provider declares per-monitor-v2 awareness, so every coordinate is in physical
pixels. Multi-monitor input uses `MOUSEEVENTF_VIRTUALDESK`.

The picker stores **portable selectors** in the workflow and **calibration** (normalized
coordinates, window size and fingerprint, element type) in the local profile. It never stores
the names of text/edit controls, because those are content such as caller names.

## Triggers and the interaction lifecycle

Generic triggers (manual, hotkey, app opened, window detected, element appeared/disappeared,
app state changed, approved schedule) are polled adaptively (250 ms when active, 1.5 s when
idle). They are edge-triggered with a baseline on startup (nothing fires on launch), and each
has a per-workflow cooldown.

Telephony triggers come from the `InteractionTracker`. States: Unknown, Idle, Incoming,
Answering, Connected, Muted, OnHold, Transferring, Ending, Ended, Failed, Uncertain, with an explicit
transition table. Duplicate events are ignored. Invalid transitions are rejected and counted.
Ended/Failed/Uncertain cancels the interaction's token, which cancels every bound run. Provider loss
fails all live interactions. One run per (workflow, interaction).

WDE polls title and available static control text. Rules normalize case and whitespace
before matching. Unmatched or conflicting labels resolve to Unknown. A window observation has
a local identity for deduplication. WDE does not currently provide authoritative Genesys
identity or state to the toolkit, so its acceptance capability is withheld. Disappearance or
loss of the candidate emits terminal Uncertain and cancels work bound to the observation.

Interaction Settings routes each enabled channel independently and supplies its acceptance
delay, target and optional follow-up workflow. The simulator supplies authoritative synthetic
identity and state. Follow-up input depends on positive acceptance. Unknown classifications are
manual. The engine applies identity and state checks around interaction-sensitive input and
revalidates a popup candidate within the input lock.

## Persistence and recovery

All JSON writes go through a temp file, fsync, `os.replace`, with the previous copy kept as
`.bak`. A corrupt file falls back to `.bak`, and corrupt settings fall back to defaults, with a
note shown on the Overview. Workflow edits archive the previous version (last 20 kept) for
rollback. The runtime starts with automation stopped. Runs in flight are discarded on restart.

## Runtime targets

- **Legacy:** Python 3.6 with Tkinter, standard library only. Win32 properties are
  available on Windows. Modern COM-based UI Automation is optional and absent from the
  supported single-file configuration. Local visual recognition has no shipping provider.
- **Modern Windows:** Packaging uses a maintained Python runtime. Optional UI Automation
  uses comtypes. Native availability is reported in the provider capability table.
- **Standalone:** The build embeds sorted modular source in one Python script with a
  standard-library import loader. It launches without a network connection or source tree.

## Extending

- New action: add to `core/actions.py` (spec), implement `Engine._a_<name>`, add tests.
  Imported packages can only use catalogued actions.
- New provider: implement `DesktopProvider` / `InteractionProvider`, declare capabilities,
  register in `providers/registry.py`.
