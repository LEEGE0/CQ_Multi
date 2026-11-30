# Independent multi-window progress implementation plan

> For agentic workers: use subagent-driven development for independent helpers and native integration/review for the host.

**Goal:** Prevent peer-window bounding boxes and one pane's slow verification/recognition from repeatedly blocking the other pane.

**Architecture:** Retain the shared physical gesture broker and all farm/duel business rules. Use current OS touchable regions for cover intersection. Separate slow root/package discovery from fast live-window checks, and dispatch bounded recognition independently per pane; preserve exact window identity, current geometry, capture age and external-cover guards.

**Tech Stack:** Existing Android API30+ Java8 source, JDK17/Python3 build and source-derived host regressions.

**Spec:** User reports one pane repeatedly rechecks while the other waits for activation; both games are visible in app-clone split screen. No additional screenshot is required to accept that report. Runtime metadata is unobserved, so source reproduction does not establish the phone's cause.

## Global constraints

- Keep package com.cq.popo.multi, existing signing identity, ticket icons, per-slot preferences and gesture broker.
- Do not require either pane to be focused or active.
- Do not widen 1200ms live-metadata or 1800ms screenshot freshness limits or relabel old snapshots with completion time.
- Slow/unreadable roots must not block the other known pane's live-window scan.
- At most one recognition job per pane; no unbounded screenshot/bitmap queue.
- Preserve conservative blocking when real region overlap or current window identity/geometry is unavailable.

## Review focus

- Full enclosing bounds with disjoint region pieces must not create false peer cover; actual overlap must block.
- Removed or reused window IDs and changed bounds must revoke cached identity/geometry before input.
- A slow pane cannot consume the other pane's capture age; own stale results remain rejected.
- STOP/reconnect/destroy must invalidate callbacks and release queued frame resources.
- First discovery and clone manual approval must still work; no automatic approval of arbitrary packages.

## Tasks

1. Add region-based cover intersection with Android30 Region observations, preserving fallback on missing geometry. Reproduce rectangular false cover before implementing; test layer flips, real overlap, own overlay and unavailable region.
2. Move root and package discovery off the current-window scan. Cache only an identity attached to an uninterrupted live window ID; invalidate on disappearance, type/bounds change and reconnect. Verify a delayed discovery does not age the other pane's fast snapshot or reinstate removed windows.
3. Dispatch one owned frame to each pane's serial analysis worker independently. Reserve/release slots by immutable request identity; reject late/stale frames and clean buffers on failure/STOP/destroy. Reproduce old serial starvation, then verify independence and bounded work.
4. Integrate helpers, separate rejection status messages, update version1.0.3/code10005, run focused and full checks, review, compile/sign, compare independent source rebuild, package and save APK+source.
