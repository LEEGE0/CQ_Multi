# Whole-app final source review

Reviewed 2026-10-28 against the design, implementation plan, progress ledger, owner reports, original v2.1.7 source, and completed multi-window production wiring. This is a read-only review except for this report. No device or emulator validation was performed. Root reports the fresh full test run and APK build/sign passed; those runs were not repeated here.

## Verdict

**Spec compliance: substantially implemented, with two Important integration defects to fix before delivery. Quality: request changes.** No Critical finding was established. The architecture, package separation, independently owned business state, canonical mapping, actual-acceptance proof, and shared physical input ownership are present in production code, rather than existing only in test helpers. The outstanding defects affect manual clone selection and the distinction between game transition evidence and the app's own panel.

## Important findings

### 1. Package visibility can remove the cloned game from manual selection

`integration/java/com/cq/popo/MultiService.java:192` admits manual candidates only through `manualApplication`. At lines218–222, that method calls `PackageManager.getApplicationInfo` for every unknown package and treats `NameNotFoundException` as exclusion. `app/AndroidManifest.xml:2` has no package visibility declarations, while `app/apktool.yml` targets SDK34.

On Android11+, a separately installed cloned package need not be visible through PackageManager just because its window/root is available to the accessibility service. The package-info query can therefore report it unavailable, and the selector omits exactly the second game the manual-approval path is intended to support. The known exact CQ package bypasses this query and is unaffected. This is a concrete integration gap, not a request for broad package enumeration.

Recommended correction: retain the explicit visible-window identity and manual package exclusions; reject known system apps when their metadata is available, but do not equate visibility-filtered metadata lookup failure with an invalid visible application window. Alternatively use appropriately scoped visibility declarations for a supported finite set. Do not add broad QUERY_ALL_PACKAGES merely for this selector.

Regression needed: a visible unknown APPLICATION window whose metadata lookup throws `NameNotFoundException` remains an explicit selectable candidate, while known system packages and automatic unknown binding remain excluded. Current host tests compile `GameWindowPolicy` and `PaneActionFence`, not this production PackageManager boundary.

Platform references: https://developer.android.com/training/package-visibility/declaring and https://developer.android.com/training/package-visibility/automatic . Android's documented visibility declarations apply to accessibility apps too; accessibility is listed as a possible broad-visibility use case, not an automatic exemption.

### 2. Own panel pixels can incorrectly authorize A/B after an accepted START

`integration/java/com/cq/popo/PopoService.java:224` returns null from `access$2`. Consequently `PopoDuelBridge.refreshSecurity` at lines524–527 always replaces `overlay` with an empty rectangle. `PopoService.inspect` passes the unmasked canonical bitmap into duel capture at line161. `DuelSnapshot.FrameSignature.changedFrom` at lines48–59 relies on the before/after overlay rectangles to exclude control-panel pixels, and `PopoDuelBridge.observeStartLoading` at lines416–429 treats its positive result as the genuine transition authorizing combat.

The user can expand or drag the panel after START is accepted but before the game actually transitions. On these small panes the expanded panel occupies a large fraction of the canonical game image. With empty overlay exclusions, that panel change can cross the transition threshold and arm A/B while TEAM itself remains unchanged. For scale, a canonical rectangle105,0..650,420 covers292 of the770 eligible signature samples across7 tiles, exceeding the30%/4-tile threshold. The physical broker correctly avoids tapping the panel, but that does not prevent incorrect transition proof outside it.

Recommended correction: supply canonical per-pane overlay bounds to the duel bridge, and preserve the overlay belonging to the captured source frame when constructing START evidence. Exclude both source and current panel areas from transition comparison. A physical-coordinate panel view cannot be reused directly after canonical normalization.

Regression needed: accepted START plus only a panel expansion/move over otherwise identical TEAM pixels does not arm combat; a real transition outside the excluded rectangles still does. The facade adapter harness returning no old-style panel hides this integration gap.

## Minor

No separate Minor defect warrants blocking or expanding the fix scope. The obsolete own-activity class-name check in `PopoDuelBridge.onAccessibilityEvent` still names `com.cq.popo.MainActivity`; the new activity is `MultiActivity`. This is redundant now because cached foreign-window coverage and the physical broker reject input over the activity, so it was not promoted to an Important finding.

## Confirmed implementation and verification evidence

- Manifest declares separate `com.cq.popo.multi`, Korean display label, one `MultiService`, and the new activity. API30 minimum matches screenshot/continuation usage. Packaging points to the ticket icon.
- Two `PopoService` facades independently own Controller, Recognizer, SessionGate, quiz recognition, duel bridge, town state, pending farm actions, preferences and counters. Exact package plus window ID is retained, and missing windows are not silently rebound.
- Geometry places960x540 content at canonical x105..1065 and maps input inversely to each centered16:9 pane crop. Portrait display orientation does not reject each pane's landscape content.
- The shared screenshot owner rate limits requests to350ms, checks callback generation and screenshot age, and serially processes both panes. Metadata discovery is isolated on its own worker and cached for physical checks.
- Shared broker retains one physical flight, fair lanes, continuation boundaries, delayed new pointers after the first held-pointer sample, actual acceptance callbacks outside its locks, and release-only cleanup for continued contacts. Town's1200ms source path is preserved. Callback identities and watchdogs fence obsolete completions.
- START proof comes from real Android acceptance. The retained bridge keeps authorized A/B through ordinary recognition gaps until actionable results, retains paid admission across geometry changes, adopts manual duel UI, and uses ticket agreement for normal zero-ticket return. The two findings above do not negate these implemented mechanisms.
- Independently checked all13 production farm-core Smali files against the original tree: byte-identical. Inspected the regenerated `build/multi-compile/multi.jar`: no `com/cq/popo/core/` compile-only classes. Independently checked generated-source fingerprint: matches current Java and quiz core JAR.
- The compile script excludes stubs before D8 and retains original core Smali. Root's fresh SDK compilation/build/sign result is separate evidence; this review does not claim device installation or gameplay.

## Considered and set aside

- **Ordinary foreign overlay/window obstruction:** source visibility, cached unobscured membership, generation fencing and broker guards protect each pane separately. No additional defect established.
- **Old facade `access$2` returns null for quiz/farm tap safety:** physical broker checks actual mapped panel bounds, and quiz/farm recognition receives canonical controls. The actionable gap is specifically duel transition evidence as reported above.
- **Screen/keyguard calls on physical input checks:** metadata Binder calls moved off the input clock; retained security-state checks still query framework services. No measured new functional failure supports treating this as a release blocker.
- **STOP waits for a current gesture chunk:** documented bounded chunk/continuation cleanup is the implemented design; it does not enqueue arbitrary cancellation taps. No claim of instantaneous physical release is made.
- **Stationary long held strokes:** not a current production source action; the source long action is the moving town swipe. Do not expand scope to hypothetical new input types.
- **Runtime timing and vendor split-screen behavior:** source-time cadence and deterministic tests do not establish real device timing, window bounds or continuation delivery. This is an explicitly acknowledged validation limit, not evidence of an additional code defect.
- **Source stubs overwriting original core, duplicate Android services, shared static quiz reset, or stale Java packaging:** examined and ruled out in the current generated output and wiring.

The final verdict should be updated after the two targeted fixes and regressions, regeneration, and fresh package verification.
