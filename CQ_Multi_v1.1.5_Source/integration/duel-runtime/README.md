# Popo duel bridge runtime boundary checks

`python3 tools/test_duel_bridge.py` uses `JAVA_HOME` or the JDK on `PATH`;
no Android SDK or Android stub JAR is needed. It compiles the production bridge, snapshot,
wait policy, vision and touch controller against deterministic Android boundary
models and a minimal farm host. The test-only `DuelSettings`, farm API and Android
classes in this directory must never be packaged in the APK.

The host model supplies the original boolean merchant-timer wait and confirms
which frame is yielded to its existing controller. It does not invent a timer
deadline or simulate the entire original Smali controller. Screen recognition
uses the provided real game fixtures. Handler queues honor actual deadlines;
gesture completion and cancellation are explicit, and overlapping injections
are recorded.

A controllable executor holds foreground-window queries independently of both
Handler queues. Calls to foreground Binder boundaries outside that executor
fail the tests. Delayed and obsolete query results must not interrupt the
authorized loading clock or cross a new host session.

These are desktop regressions, not Android device or game input acceptance
measurements. The production settings UI is compiled separately against the
Android SDK rather than rendered by these models.
