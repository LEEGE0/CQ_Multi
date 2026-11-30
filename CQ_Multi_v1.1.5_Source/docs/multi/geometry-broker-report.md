# Pane geometry and shared gesture broker

Scope: the separate CQ Multi source tree only. Original v2.1.7 source and outputs were not edited by this task.

## Geometry

`PaneGeometry` copies its input window rectangle and returns defensive rectangle copies. It extracts the largest centered16:9 integer crop, allowing at most one pixel of centering/rounding asymmetry. The canonical1170×540 frame contains game content at x105..1065 and y0..540. Input excludes the right/bottom boundary and the canonical margins. Both point and path transforms use the same crop mapping; inverse point transforms round-trip.

Tests include representative side-by-side and stacked window rectangles and the four approximate content rectangles observed in the two supplied screenshots. Those screenshot rectangles are pixel observations, not verified Android accessibility window bounds. Actual routing uses the host's selected package/window identity and runtime bounds.

Public helpers: `windowBounds()`, `contentBounds()`, `screenX/Y`, `canonicalX/Y`, `canonicalToScreenX/Y`, `screenToCanonicalX/Y`, `canonicalToScreenMatrix()`, `canonicalToScreen(Path)`, and `containsCanonicalPath(Path)`.

## Broker behavior

`MultiGestureBroker.submit` receives canonical paths. True means queued. It snapshots pane generation and geometry, then checks current guard, physical permission, content containment and canonical `pane.isSafePath` immediately before physical transmission and before every continuation. The host supplies `dispatchPhysicalGesture` for normal input and `dispatchPhysicalCleanupGesture` for ending only a known held contact.

The queue has two fair pane lanes, a32-request per-pane bound, and an8ms initial coalescing window. Requests from different panes can share one Android gesture. At most one physical batch is outstanding; the broker keeps ownership through continuation and cleanup. Each batch respects the Android maximum and an additional ten-stroke cap.

Source gestures up to1500ms are accepted, preserving the original core's1200ms town drag. A long swipe is split into source-time chunks up to360ms with `PathMeasure.getSegment`. Each accepted chunk's latest `StrokeDescription` becomes the next chunk's continuation parent. Only the final chunk lifts the finger. Path state commits only after Android returns true, so rejection cleanup uses the last accepted continuation ID rather than a rejected ID.

A merged repeating A/B request supplies pairs every nominal120 source milliseconds where a complete pair fits. A continuation gesture starts existing held pointers at local0; fresh A/B pointers start after that first sample, at least1ms later, as required by Android's continuation pointer contract. A request arriving after initial coalescing may join the other pane at a continuation boundary. The1200ms regression preserves one full path across360/360/360/120ms chunks and includes A/B in every chunk.

`onActualAccepted` runs once, synchronously outside all broker/transport locks, after the first real Android acceptance. This records START proof before a subsequent geometry event can run. Result callbacks remain on the supplied callback Handler and are delivered once per source; completion waits for all required source chunks. Distinct batch identities prevent old callbacks or watchdogs from advancing a newer batch. Each batch has a duration+1000ms watchdog.

STOP cancels logical requests immediately. A physically accepted current chunk can finish, then any held continued finger is ended with the latest stroke's `continueStroke` at its existing endpoint for1ms with `willContinue=false`. This adds no arbitrary tap. Cancellation, geometry invalidation, rejection and missing callbacks use the same cleanup. Cleanup bypasses normal pane geometry/lock guards because it only ends the old contact. If Android rejects cleanup, queued requests are canceled and the broker suspends further input. `ready()` reports that fault; an explicit new start may call `reset()` after the old flight has ended.

Guard/client callbacks never run under broker state or transport locks. A separate transport boundary orders cancellation against the Android call. The real-thread regression exercises the client-monitor → submit / main → guard order to detect lock inversion.

## Evidence

- RED observed before implementation: centered16:9 crop assertion, then queue/actual-acceptance assertion.
- Additional RED regressions: cancellation while a request was being validated; original1200ms town drag rejected by the initial520ms bound; missing continuation chunking; acceptance not recorded before an undrained input Handler.
- `python3 tools/test_multi_geometry_broker.py`: **PASS116 checks**, using the actual production geometry/broker classes and private deterministic Android boundaries. Continuation stubs validate latest IDs, matching endpoints, retained held pointers, no new pointer at a continuation's first sample, stale callbacks, and same-point cleanup.
- `python3 build.py --tests-only`: **PASS**, including all registered multi tests and existing bridge/core/quiz/touch/vision/ticket suites.
- All production Java sources compiled against the actual Android35 `android.jar` with Java8 target: **PASS**, with existing deprecation notes only. `continueStroke`, `PathMeasure`, `Matrix`, and actual gesture APIs are checked against the SDK.
- Independent final continuation review: **no Important/Critical finding for current production inputs**, including the moving1200ms town swipe and short A/B presses.

## Limits

No Android device or emulator was available for runtime input validation. Source-time120ms pair spacing and1200ms path motion do not guarantee exact wall-clock timing: Binder, Handler and Android callback gaps can extend contact/cadence at chunk boundaries. STOP's physical release can wait for the current bounded chunk and Android callback; a missing callback uses the watchdog. Host tests model lines and multi-point paths; actual Android handles curve segmentation through its own `PathMeasure` implementation. Long stationary holds are not current production inputs; Android can complete a stationary held-pointer batch differently from a moving swipe, so those need separate runtime validation before being added. Device testing must confirm split-screen window metadata, continuation injection, game recognition, and real touch timing.
