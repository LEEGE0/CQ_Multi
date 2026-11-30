# v0.1.0 verification

2026-10-25

- `python3 tools/test.py`: PASS.
- CoreTest: 224 assertions. Includes ticket1/0/unknown, delayed paid admission, unlimited retries, wrong-app suppression, loading input, result transition, coordinate mapping, and ticket consensus.
- InputLeaseTest: 16 assertions. Old screenshot rejection, capture failure revocation, generation tokens for repeated module activation, frame expiry, and overlay screen bounds.
- VisionTest: 127 assertions over 42 fixtures (28 real held-out screenshots and 14 explicitly synthetic cases using real game-font glyphs). Real ticket10,9 and8 examined; genuine source provenance in tests/fixtures/PROVENANCE.md.
- TouchRuntimeTest: 12 assertions using a deterministic host adapter around the real TouchController. Stop/restart, cancellation, foreground guard, serialized two-point gestures, and dispatch rejection retries. This is not a substitute for Android OS/device testing.
- Android platform35 build tools and JDK17 compiled and packaged the APK, minimum API30, target API35.
- apksigner: signature verification successful; one debug signer; v3 signing.
- zipalign: verification successful. Final delivery uses a separate `build/final-verified` output after the packaging check rejected an incomplete default-path APK; the complete final ZIP and signature were checked before delivery.
- Required APK entries verified: AndroidManifest.xml, classes.dex, resources.arsc, vision/screens.bin, vision/tickets.bin, crossed-sword launcher assets.

## Independent review and fixes

Two important findings: capture timestamps were incorrectly refreshed after analysis, and old asynchronous hook callbacks could survive failure/rotation or same-object branch re-entry. Fixed by using ScreenshotResult.getTimestamp() with uptimeMillis, rejecting expired frames before engine decisions, and using expiring per-activation input capabilities invalidated at all exit/failure/rotation boundaries. Regression tests were added before implementing the new lease component and passed with the full suite.

Overlay offscreen dragging was regraded as important because the design promises a visible stop control. Its entire bounds are clamped after dragging and rotation; the stop control acts on touch-down so repeated game gestures cannot require a long successful click.

## Review rulings and practical limits

- No physical device/emulator/game was connected. Actual OS gesture injection and phone screen recognition remain unverified; on-device calibration may be needed.
- Unprovided defeat/promotion/other layouts remain UNKNOWN and are reread without blindly clicking. Cost: automatic progression can wait at those screens until recognition is extended from new evidence.
- Quiz and no-ticket branch are deliberately unconnected, per user request. Both source adapters and exit contracts are present. Cost: those branches perform no automatic task until sources are supplied.
- 120ms repeated simultaneous two-point input is an adjustable initial proposal, not a measured exact video interval. Cost: the device may need a different interval.
- Minimum Android11/API30 is the selected first-build platform because screenshot capture uses the accessibility screenshot API. Older Android versions cannot install this build.

No unresolved Critical or Important review finding remains in the examined code. No claim of on-device success is made.

# v0.1.1 ticket8 regression verification

- User screenshot4767.jpg shows real8/6 on ENTRY with a null quantity in the overlay. Added a normalized held-out fixture; v0.1.0 reproduces ENTRY,null (RED).
- The /6 location is correct at normalized1104,19, error0.0139. At the old numerator cutoff150, glyph8 error0.15254 is too close to glyph2 error0.18269 for the existing0.045 margin, so the entire count is rejected.
- Fix: keep suffix checks and digit segmentation at the existing strict cutoff, and read each fixed digit box with cutoffs100/125/150; accept only when at least2 complete counts agree. Existing ambiguity thresholds and temporal2-frame confirmation are unchanged.
- Real8 and its JPEG75/90 derivatives read8. Recompressed genuine-glyph synthetic0 and1 remain0 and1. The real8 image passes the actual Vision -> TicketConsensus -> DuelEngine chain: first read waits, second read requests admission.
- Full suite PASS: Core224 + InputLease16 + Vision150 + Touch12 =402 assertions. Vision fixtures: original42 plus real user screenshot1 and derived compression cases6.
- Focused independent read-only review: no material findings in the OCR change.
- Same signing key and package, versionCode2/versionName0.1.1, for update installation. APK compile, signature, zip alignment, and archive CRCs checked.
- No physical phone/game is connected here. This is verified against the supplied screenshot and test fixtures; on-device continuation must still be checked after updating.


# v0.1.2 continuous combat input verification

- Reproduced RED: LOADING -> UNKNOWN immediately returned NONE and stopped the repeat controller. A separate deterministic runtime regression reproduced a permanently stranded controller when the guard passed in loop() and failed in send().
- Engine keeps battle intent after recognized LOADING/BATTLE, including UNKNOWN and WIN. All recognized menu/result/quiz exits clear intent before ticket/cooldown early returns. Startup UNKNOWN/WIN remains inactive.
- The controller clears its active flag on the second guard denial so a fresh COMBAT decision can rearm the loop. Physical input is still withheld when the selected game, display orientation or capture lease is invalid; intent survives for automatic recovery.
- Configuration changes increment the capture session and explicitly schedule fresh capture. Old callbacks cannot restore pre-rotation dimensions. This lifecycle wiring was compiled and independently reviewed; no real Android rotation test was available.
- GREEN full suite: Core224 + CombatContinuity101 + InputLease16 + Vision150 + TouchRuntime20 =511 assertions. Runtime integration exercises the actual engine and repeat controller through LOADING/UNKNOWN/BATTLE/WIN/UNKNOWN and stops at RESULT. Existing actual8 OCR regression remains green.
- Independent read-only audit and final diff review found no material issue in the changed paths. No unknown-screen timeout or retry exhaustion was added.
- APK v0.1.2/versionCode3 compiled, aligned and signature verified with the same debug signing certificate for upgrade installation. Source archive contains the regression tests.
- The user did not supply a new recording of the observed phone stop. The described code paths were reproduced and corrected; actual on-phone continuity still requires confirmation after installing this build.


# v0.1.3 loading-to-first-block handoff

The user's clarification is pre-tapping before the first blocks appear. The earlier v0.1.2 engine latch did not decouple physical input from screenshot freshness, per-tap accessibility root Binder calls, capture errors or completion callbacks.

- Added a synchronized combat-specific gate. Fresh recognized LOADING/BATTLE plus previously verified game foreground and landscape geometry can arm. Missing root evidence does not mean a confirmed app departure. Unknown frame or WIN cannot create a new arm. Menus/hooks still require the separate screenshot lease and current foreground confirmation.
- Input runs on a dedicated HandlerThread. Each normal tick queues the next tick at the configured interval without awaiting completion/cancellation callbacks. 35ms strokes are shorter than the minimum80ms interval. Request IDs prevent delayed callbacks from altering newer work. Config values are copied under the same lock.
- Foreground queries run on their own worker, with generation-checked results. Main callbacks and the input clock do not query root nodes. Own overlay ambiguity is UNKNOWN.
- Capture failure, expiry and same-size configuration updates revoke commands but preserve the already armed combat clock. Known exits and actual geometry/foreground changes end combat.
- Independent review found two Important lifecycle races: pre-departure capture could be accepted after return, and a destroyed service could retry on its closed executor when a new service was running. Added an asynchronous evidence fence and instance ownership/open checks, then verified the real gate effects in tests.
- RED: the old clock dispatched only once without a completion callback. GREEN: ticks continue with all callbacks withheld, with expired screenshot lease, with missing roots, and across the first BATTLE frame, with one existing timer job and no rearm. Menu input remains denied under an expired lease.
- Full suite PASS: Core224 + AsyncFrameGate7 + CombatContinuity101 + CombatInputGate82 + InputLease16 + Vision150 + TouchRuntime20 + TouchClock57 =657 assertions. Existing actual8/6 ticket regression remains green.
- Final APK compiles for minAPI30/targetAPI35 and verifies with the same signing certificate; versionCode4/versionName0.1.3. ZIP contents and CRCs verified before delivery.
- No Android phone/game is connected. The code paths and scheduling contract are verified; actual OS/game first-block latency is not measured or guaranteed as0ms.
