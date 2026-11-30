# Multi-window host implementation report

Implemented only in `work_multi/CQ_Multi_v1.0.0_Source`. The original `work_v217` tree was not edited.

## Production ownership

- `MultiService` is the single Android AccessibilityService. It owns screenshot requests, serialized bitmap recognition work, window discovery, the shared gesture broker, and the accessibility overlay.
- `PopoService` is a `ContextWrapper` facade for one pane. Each owns a separate original Controller, Recognizer, SessionGate, quiz Recognition, duel bridge, town gesture watchdog, action ownership epoch, preferences and counters. It is not an Android service.
- `MultiActivity` exposes each slot's stage choices using the unchanged `Controller.stageName(1..3)`, independent duel switches, window selection, counters, per-slot stop and global STOP.
- Added compile-only exact core API stubs for Recognizer/RgbImage and expanded existing Controller/SessionGate/Action API declarations. The production core Smali files were not modified. Stubs must be excluded from the generated production JAR; `compile_multi.py` owns that exclusion.

## Window routing and safety

Automatic pairing accepts exactly two visible APPLICATION windows whose Android root package is the known CQ package `com.nhnent.SKQUEST`. Focus/active flags do not participate, so two windows with that same package remain distinct by window ID.

The explicit window selector also lists non-system APPLICATION packages that Android's PackageManager confirms are user apps. Selecting one records session-local approval for that package and binds the exact selected package plus window ID. This permits manually identified clones. Unknown packages are never automatically paired, even after a manual approval or service reconnect. Own/system/launcher windows are excluded. Pixels never establish package identity.

Each selected identity survives geometry/order changes. Missing windows stay missing instead of silently rebinding. A bounds or visibility change increments pane generation, cancels queued gestures, resets quiz recognition, and invalidates the duel geometry without resetting paid-bout ownership. Foreign/system windows above and overlapping that pane's content revoke its input independently of the other pane.

Immediately before physical dispatch, facade eligibility reads an immutable Android window snapshot no older than1200ms and compares package, window ID and bounds. A dedicated single metadata worker performs all getWindows/getRoot and PackageManager calls; the350ms pulse and window events refresh it without putting Binder/root queries on the capture or input clocks. O(1) window-ID lookup and precomputed foreground-cover membership feed the input guard. Cache epochs reject late workers after reconnect, global STOP, destruction or explicit package approval. Same-bounds metadata updates do not revoke combat. It checks screen interactivity and keyguard state. Canonical paths must stay within the centered content rectangle and avoid the actual overlay. STOP invalidates session/generation and cancels queued input. Old callbacks cannot roll back a new run, new geometry, quiz ownership or armed duel. The facade exposes the broker’s raw cleanup transport only for releasing broker-tracked continued contacts at their existing endpoints. An explicit start attempts broker recovery only when the broker is suspended; normal in-flight work in the other pane does not prevent starting a slot.

## Capture and coordinate contract

A shared pulse starts at most one screenshot request every350ms; a6s watchdog releases a missing callback. A returned HardwareBuffer is converted once to an ARGB bitmap. The single worker crops both panes using their respective centered16:9 content bounds, preserves a raw content crop for native HUD/ticket recognition, and places scaled960x540 content inside1170x540 canonical frames at x105..1065.

The original farm normalization deliberately preserves the exact legacy formula: `round(width *354.5f /height)` by355px. For the canonical1170x540 frame this gives768x355, matching the original `PopoService$2.smali` literal354.5f rather than replacing it with355. Farm actions invert through their observed dimensions into the same1170x540 canonical space. The shared broker alone maps canonical paths back into each real window.

Each pane captures quiz tokens from its own Recognition object. Quiz precedes duel, which precedes the unchanged original `Controller.next`. Ordinary farm actions wait200..800ms and add bounded +/-2 canonical pixels of jitter. Fresh captures continue every350ms while an ordinary action is delayed, queued or in flight. Quiz and duel observations are handled before the pending-farm check; ordinary observations revoke the queued action permanently if its source screen changes, without calling Controller.next twice. A later return to the old scene cannot revive that old action. Session/generation/ownership/freshness guards are checked again at dispatch. The town swipe owns a dynamic broker guard containing pending identity, session, geometry generation and input ownership epoch. Reset/quiz/duel takeover makes queued town input ineligible; stale town callbacks cannot roll back, reschedule or overwrite the new owner. The watchdog bounds queue waiting and restarts its delivery deadline only after actual Android acceptance. Fresh town frames do not advance Controller.next during an active swipe. Capture failures retain an armed duel when the selected game remains visible; stale menu actions are revoked.

## Overlay

The expanded260dp setup panel has per-pane status/counters, start/stop, duel toggles and explicit window selection. Its always-visible header contains STOP and collapse/expand. Starting automation automatically collapses it to a132dp strip with both run states, expand and STOP; the user may expand it during a run. The strip and expanded panel can both be dragged using their handle. Buttons act on touch-down so repeating combat packets cannot swallow the button-up required by ordinary click handling. Dragging temporarily blocks physical input. The selector dialog blocks both slots until dismissal plus350ms, so game gestures cannot operate its rows. Panel coordinates are clamped to the current display after drag, expand/collapse and window/rotation updates, keeping the STOP header reachable. Actual overlay bounds are masked from recognition and excluded from gesture paths.

Repeated `onServiceConnected` calls close previous pane bridges/input threads, cancel old capture generations and broker requests, remove the old pulse, and reuse the existing overlay. This avoids duplicate hosts or input clocks.

## Verification

- `tools/test_multi_host.py`:23 game-window policy checks and15 action-fence checks pass. They cover same-package distinct IDs, missing-window non-rebinding, exact package identity, both layout labels, foreign covers, independent pane covers, own-overlay exclusion, manual approval/system exclusions, automatic-pairing scope, and stale callback/freshness/scene-change fencing, plus panel rotation clamping.
- `tools/test_multi_town.py`:72 assertions pass, including queued reset, scene/duel/quiz ownership, geometry/bounds changes, rejected input, accepted-vs-queued watchdog deadlines and stale-callback non-mutation. A mutation removing the dynamic guard fails the stale physical-dispatch test.
- `tools/test_multi_metadata.py`:1019 assertions pass, including1000 cached lookups without another fake-reader query, freshness boundaries, invalid/future timestamps, epoch invalidation and concurrent late publication.
- The action-fence tests were run before the helper existed and failed at compilation, then passed after implementation and production integration.
- Compiled all production integration Java, duel Java, and compile-only core API stubs against Android35 and the existing quiz core JAR with Java8 target. Latest result after metadata/dialog/town/pending-frame changes: exit0; only deprecation notes. This check did not regenerate Smali or build/sign an APK.
- No attached Android device/emulator was available. Actual two-window discovery, vendor screenshot behavior, accessibility overlay sizing and physical gesture delivery still require device validation.
