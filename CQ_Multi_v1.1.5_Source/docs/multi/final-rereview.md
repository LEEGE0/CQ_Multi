# Scoped final fix re-review

Reviewed 2026-10-28: `tmp/multi_final_fix.diff`, `docs/multi/final-fix-report.md`, the prior `final-review.md`, and the corresponding production call sites. Scope is the two prior Important findings and regressions introduced by this fix wave; the entire branch was not re-reviewed.

**Verdict: both prior Important findings ADDRESSED. No open Critical or Important finding in the reviewed fix scope. Source review approves proceeding with final regeneration, tests and package verification.** Those final pipeline results remain root-owned; this report does not claim they completed or imply device validation.

## Finding status

### 1. Visibility-filtered cloned packages — ADDRESSED

`VisibleApplicationPolicy.manualApplication` checks package exclusions first, rejects available system/update-system metadata, and admits the already-observed visible APPLICATION identity when `getApplicationInfo` throws `NameNotFoundException`. `MultiService` calls this production boundary from its existing APPLICATION-window scan. Unknown package approval and automatic binding remain separate: the former is explicit and the latter remains exact-CQ-only.

The added test invokes the real production boundary through a PackageManager double and covers the relevant exception, system flags, excluded packages and continued prohibition on unknown automatic binding. No broad enumeration or QUERY_ALL_PACKAGES permission was added. The reported13 passing assertions are appropriate evidence for this correction.

### 2. Own panel pixels incorrectly authorizing A/B — ADDRESSED

Verified the complete wiring: `PopoService.inspect` passes `FrameRequest.controls` into duel capture; `DuelSnapshot` stores a defensive copy and returns defensive copies; START uses `snapshot.overlayBounds()`; geometry recovery uses that same snapshot's bounds; transition comparison excludes source-snapshot, latest-snapshot and live canonical panel bounds. The bridge obtains live geometry from `service.canonicalOverlay()`, eliminating the null legacy-view dependency.

The new production bridge/signature regression includes accepted START followed by unchanged TEAM with panel expansion, source-panel movement before delivery and latest-panel movement before delivery. It also proves genuine changed pixels outside the excluded areas still authorize A/B from UNKNOWN, preserving the requested absence of a LOADING/BATTLE classification prerequisite. The capture overload and defensive-copy checks cover the evidence plumbing. The reported source-mask and latest-mask mutation failures target the two subtle wiring mistakes rather than merely matching the new implementation.

The30 new assertions and retained adapter suites reported in `final-fix-report.md` are appropriate to this change. Source thresholds, actual-acceptance requirement and paid-bout behavior are unchanged.

## Regression assessment

No new Important or Critical regression identified in the fix diff. The corrected `MultiActivity` name matches the declared activity. Existing capture overloads retain compatibility with callers that supply no panel bounds. The added policy is reached only after observing an APPLICATION root and does not expand automatic approval.

No additional product change is requested by this re-review. Final regeneration/build/sign verification and the previously stated absence of physical-device validation remain unchanged delivery boundaries. Tests were not rerun concurrently with root's full pipeline; this review inspected the new tests, reported results, and actual production wiring.
