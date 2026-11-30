# Implementation ledger
- Approved design is the supplied guide plus user amendments: preset goddess; ticket >=1/0 branching; both quiz and no-ticket branch are pending source hooks.
- Pre-flight: engine output Action is consumed by runtime; Vision supplies enum Screen and optional tickets. The ticket consensus filter is applied only in ENTRY. No interface conflict.
- Task1: CoreTest RED (missing engine classes) -> GREEN, 223 behavior assertions. Last-ticket case, no retry exhaustion, wrong foreground, quiz priority, viewport mapping covered.
- Ruling: Native Android API30+ uses accessibility screenshot API to avoid a separate screen projection session. Android10 and below are outside this initial build.
- Ruling: Independent offline vision subsystem delegated with exact interfaces; Android runtime implemented in parent concurrently. No shared file writes.
- Ruling: tap interval is configurable, initial 120ms with 35ms touch strokes; video did not establish an exact interval. User can adjust on device.

- Task2: VisionTest GREEN, 127 assertions across 42 real/synthetic fixtures; actual 10/9/8 OCR and strict invalid reads tested.
- Task3: TouchRuntimeTest GREEN, 12 behavior assertions for serialized gestures, stop/restart/cancellation, wrong app and dispatch retries. APK compile and signing passed.
- Additional last-ticket slow-admission regression reproduced RED then fixed GREEN; already consumed ticket never invokes the zero-ticket hook while opponent UI is delayed.
- Final review: independent read-only reviewer found two Important input freshness/capability issues; fixed in one pass with InputLeaseTest RED -> GREEN and full suite 379/379 assertions.
- Final: Ruling: overlay offscreen movement regraded Important because a usable stop control is an explicit requirement; clamp/rotation regressions added and stop acts on touch-down.
- Final: Ruling: actual hardware and unprovided screens remain unverified documented boundaries; no automated behavior is fabricated for missing source hooks or unknown defeat/promotion screens. See docs/verification.md for costs and all rulings.
- Final suite: Core224 + InputLease16 + Vision127 + Touch12 = 379 assertions PASS. APK compiled and signed after the fixes.
