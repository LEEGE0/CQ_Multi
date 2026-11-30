# v2.1.6 loading-trigger contract

Latest user-confirmed sequence: START -> positive black VS loading -> fixed A/B -> actionable result. START delivery alone cannot start A/B in the actual4896TEAM screenshot. BATTLE, UNKNOWN, a blank capture, elapsed time, or an unaccepted START cannot establish loading.

The bridge retains the last physically accepted START until a newer START is actually accepted, so a queued or busy-rejected retry cannot erase the prior request. Fresh loading timestamps must be strictly after acceptance. Positive loading authorizes bout intent; the existing TouchController serializes the actual first A/B behind the in-flight START callback, cancellation retry, or existing1500ms callback watchdog. A missing completion callback with positive game loading cannot hold the bout forever. No loading still means no A/B.

After loading, the separate input clock persists through BATTLE, UNKNOWN, WIN, RESULT_WAIT, capture gaps and unchanged viewport events. Once armed, the bridge does not retry START or require battle classification. Actionable RESULT/RESULT_EMPTY, explicit stop, quiz and existing foreground/lock/geometry restrictions fence stale work.

Loading recognition checks a black upper field plus the existing positive VS marker. The variable league title is not a prerequisite. Four original loading fixtures and test-only removal of their league titles pass; grey/TEAM/BATTLE/quiz/plain-black controls do not authorize loading. Removing the label is a test mutation, not an actual MASTER loading screenshot.

Pending screenshot polling is350ms; fixed A/B cadence remains120ms. The production host uses takeScreenshot; Android rejects display screenshot requests spaced333ms or less. The existing host maps error3 to1800ms retry, so faster polling would add delay. Primary source references:

- https://android.googlesource.com/platform/frameworks/base/+/refs/heads/main/core/java/android/accessibilityservice/AccessibilityService.java (ACCESSIBILITY_TAKE_SCREENSHOT_REQUEST_INTERVAL_TIMES_MS)
- https://android.googlesource.com/platform/frameworks/base/+/refs/heads/main/services/accessibility/java/com/android/server/accessibility/AbstractAccessibilityServiceConnection.java (takeScreenshot timestamp check)

All timing and failure injection checks are deterministic desktop boundary tests. Actual Android device timing and game input acceptance have not been measured.
