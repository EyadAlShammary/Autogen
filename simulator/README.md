# Simulator

Launch the toolkit with `--simulation` and select **Open simulator** on Overview. The simulator uses synthetic interactions and applications. It sends desktop input only to its in-memory desktop.

Choose a channel, then select **Send interaction**. One voice interaction and up to three other interactions can coexist. Configure custom types in Interaction Settings before opening the simulator. Use the existing synthetic lookup application to test voice workflows. For email and item follow-up examples, assign the matching imported workflow in Interaction Settings.

- Select **Accept selected manually** to emit a confirmed simulated acceptance. Select **End selected interaction** to end that identity.
- Select **Dismiss popups without accepting** to make pending interactions uncertain and cancel their workflows.
- Use **Move selected popup**, **Disable the Accept control**, and **Popup covered by another window** to exercise target resolution. Provider-default acceptance acts on the simulated interaction identity and is independent of target placement.
- The failure controls also cover duplicate arrivals, ambiguous labels, caller disconnect, missing synthetic identifier, clipboard contention, lookup delay and already-muted calls.

Use a separate local data directory with `--home` when you want to isolate settings and workflow history from another toolkit profile.
