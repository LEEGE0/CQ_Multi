# Multi town adapter checks

Run `python3 tools/test_multi_town.py` from the fork root.

This private harness compiles the **production** `PopoTownGesture.java` with deterministic Android/facade boundary doubles. Submit admission enqueues work. A separate drain models shared-input delivery and rechecks the supplied dynamic guard before any observed physical dispatch.

Coverage: queued reset, duel takeover, pane generation, farm ownership, canonical bounds, physical eligibility, session revocation, unchanged town capture, scene change, duplicate capture, successful and duplicate Android results, missing callbacks, queue rejection/exception, queue deadline, accepted deadline after another pane's wait, and independent pane completion. Original 1200ms swipe timing, coordinates, and 1500ms successful capture delay are checked.

`python3 tools/test_multi_town.py --unguarded-mutation --scenario reset` must fail with `reset queued swipe must never reach physical dispatch`. It compiles a temporary source mutant that removes the adapter guard; production files are never changed. Rerun the normal command afterward.

The harness does not replace the shared broker's own behavioral tests or real Android/device validation. It specifically proves the adapter supplies a guard that remains current at delayed delivery and settles results once.
