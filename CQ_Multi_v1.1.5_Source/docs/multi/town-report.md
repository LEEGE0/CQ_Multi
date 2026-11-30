# Town adapter verification

Owned additions: `integration/multi-town-tests/`, `tools/test_multi_town.py`. No production classes, existing stubs, build scripts, Smali, or APKs were edited by this test task.

- `python3 tools/test_multi_town.py`: **72 assertions passed** against production `PopoTownGesture.java` and private Android/facade boundary doubles.
- `python3 tools/test_multi_town.py --unguarded-mutation --scenario reset`: **expected failure**, `reset queued swipe must never reach physical dispatch`.
- Normal test command rerun after mutation: **72 assertions passed**.

The production adapter was already being changed by its owner when this test task began; the mutation run is a sensitivity check, not a claimed test-first implementation run. The source owner extended watchdogs to distinguish queue wait from actual acceptance; tests verify a 1500ms wait behind the other pane does not consume the accepted swipe's 2200ms callback grace. An abandoned queued swipe relinquishes ownership after its 4200ms deadline.

Coverage includes reset/scene/duel invalidation while queued, geometry generation, farm ownership generation, canonical bounds, physical eligibility, session revocation, independent panes, duplicate observations/results, lost callbacks, queue rejection/exception, timing, coordinates, and unchanged ordinary-action passthrough. Stale ownership results cannot roll back counters or schedule the new owner.

These tests exercise the real adapter and model only its Android/queue boundary. Shared broker behavior and real split-screen device behavior need their separate checks.

Verified source SHA-256: `7ace1f559f5c5d5004afe263caaf6e1a6eaee617f1d7facc96515f7c883ec667`.
