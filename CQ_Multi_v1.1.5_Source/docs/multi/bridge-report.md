# Per-pane duel and quiz adapters

Owned production changes are limited to `PopoDuelBridge`, `PopoQuizBridge`, `QuizSnapshot`, `DuelSnapshot`, and `duel-module/.../TouchController.java`. All changes are in the separate Multi source project; the original 2.1.7 project was not edited.

## Host contract

- `PopoService` is the per-pane facade and supplies `windowVisible()`, `windowId()`, `quizCurrentBounds()` (canonical 1170×540), and `quizRecognition()`.
- `QuizSnapshot.Recognition` owns a separate `QuizVision` and `QuizCaptureSession`. Its public methods are `captureToken(int, Rect, Rect)`, `resetRecognition()`, and `capture(Bitmap, Rect, Rect, long, QuizCaptureSession.Token)`.
- `submitGesture(GestureDescription, GestureResultCallback, Handler, Runnable onActualAccepted, TouchController.Guard current, boolean repeat)` returns queue acceptance. The actual-acceptance callback alone records physical START acceptance and starts the local callback watchdog.
- `DuelSnapshot.capture(PopoService, Bitmap canonical, Bitmap nativeContent, int session, long capturedAt)` uses canonical pixels for screen templates and copies the top 48/540-height band from the unscaled raw 16:9 content for ticket OCR. The previous overload remains as a convenience.
- `PopoDuelBridge.onGeometryChanged()` revokes queued mapping commands while preserving paid admission and an authorized bout. It requires a fresh frame after verified geometry. An accepted START awaiting progress survives resize: unchanged TEAM does not arm A/B; a subsequent genuine transition does, and a fresh positive LOADING/BATTLE frame can recover directly.

## Behavior retained

The bridge still requires actual own START acceptance followed by scene progress before normal A/B input. A/B positions and 120ms cadence are unchanged. The cadence deadline starts at physical acceptance, so a delayed shared queue does not create catch-up bursts. Repeated A/B requests allow 2600ms for a shared continuation batch; menu/START callback watchdogs remain 1500ms. Once authorized, combat survives ordinary scene metadata/capture gaps until result or a safety/quiz revocation. Manual ENTRY/OPPONENT/TEAM takes ownership without the merchant timer. Ticket agreement, paid-admission protection, continuous matches, zero-ticket village return, selected team/goddess, ordinary 200–800ms delay, and bounded menu/quiz jitter remain covered by legacy runtime suites.

Foreground probes use only the selected facade's visible window identity; another pane may be focused. Real display dimensions no longer invalidate the canonical landscape geometry. Quiz taps carry a dynamic identity/freshness/question guard into the shared queue; reset, changed evidence, or a stale frame can revoke a queued answer before physical injection. Resetting one facade's quiz recognition leaves the other facade current, including equal session IDs.

The mode-select close target was moved inside the canonical 16:9 content: center (1025,31), retaining the old fixture's approximately 40px right margin from content edge 1065. The original x1130 target was outside content and would be rejected by the geometry broker.

## Verification

Run `python3 tools/test_multi_adapters.py`.

The private harness keeps all legacy fixture/source/stub files unchanged. It generates facade-compatible copies in `build/multi-adapter-tests` and runs the real changed production adapters. The legacy TouchClock repeat-watchdog timing is updated to2600ms. The legacy geometry assertion is updated to expect recovery of a paid accepted START after remapping; the system-metadata test retains the selected visible game while adding the system window.

Passing suites:

| Suite | Assertions |
|---|---:|
| TouchQueueAcceptanceTest | 11 |
| RecognitionIsolationTest | 4 |
| QuizQueueFreshnessTest | 5 |
| New binding / canonical geometry / native HUD cases | 23 |
| Complete QuizHostDeliveryTest | 68 |
| Complete DuelBridgeRuntimeTest | 681 |
| TouchDeliveryTest | 25 |
| TouchRuntimeTest | 19 |
| TouchClockTest | 91 |
| TouchOrderingTest | 25 |
| TapRandomizationTest | 230 |
| DelayedFlowTest | 51 |
| StartCompletionTest | 227 |
| **Total** | **1460** |

Observed RED failures before fixes included queued START being recorded as accepted, pane-A reset invalidating pane B, quiz answers dispatching before shared acceptance, and nonfocused selected games losing combat. Targeted regression checks also fail when accepted-START resize recovery is removed or when the native HUD argument is ignored (a canonical eight-ticket frame is paired with a raw six-ticket HUD).

Review found a broker acceptance/resize race: posting the physical-acceptance hook to the input Handler could let geometry invalidation erase proof before it was recorded. The broker owner now publishes this hook synchronously outside locks in the dispatch Handler turn and added a paused-input-Handler/geometry regression. The adapter hook is synchronized and supports this contract.

An initial standalone legacy-scenario batch exposed the old `loading-start` geometry expectation; this is the intentional paid-START recovery change described above, and the adapted full suite passes. During harness construction, a missing generated test import caused a compile failure; the final harness supplies the facade import and all seven touch suites pass.

## Limits

These are deterministic JVM boundary tests, not device input tests. Actual split-screen 16:9 menu-close placement and template recognition on the user's two game windows still need a real-device check. The existing raw-16:9 native six-ticket fixture is covered, but the source fixtures mostly originate from wider displays. SDK compilation, Smali regeneration, APK signing, app-ID separation, and final packaging are owned by the parent task.
