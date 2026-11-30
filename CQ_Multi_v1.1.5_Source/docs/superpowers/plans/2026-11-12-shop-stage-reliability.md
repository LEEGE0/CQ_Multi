# CQ Multi 1.1.2 Implementation Plan

> For agentic workers: execute the independent tasks with tests before implementation, then review their integration.

**Goal:** Improve the reported shop scroll failure and observed eastern-card miss, then deliver version 1.1.2.

**Architecture:** Keep the original core and input broker. Add per-pane scroll verification/recovery to the existing farm pipeline, bounded text fitting to the eastern-stage adapter, and independent bounded shop evidence.

**Tech stack:** Existing Java Android adapters, original APK core JAR, Smali, Python launchers and apktool signing pipeline.

**Spec:** `docs/superpowers/specs/2026-11-12-shop-stage-reliability-design.md`.

## Constraints

- Version 1.1.2, code 10102, build 20261112-R1; original package/signature.
- Preserve existing core, app assets, stage IDs, purchase rules, timer waiting, duel/quiz and simultaneous input.
- No global confidence reduction, freshness-limit relaxation or performance-threshold changes.

## Review focus

- Genuine observed-motion shop boundaries still finish; never-moved ambiguous catalogs keep retrying without false completion or manual-resume requirements.
- Cancelled/stale or covered captures never count as verified motion.
- BUY transitions and peer-pane activity do not reset or share shop verification incorrectly.
- Other challenge cards and popup text never authorize eastern-card taps.
- Gesture churn cannot erase both slots' preceding shop evidence.

## Tasks

- [x] Shop: write original-core/production-host regressions for unmoving and moving rails, valid endpoints, short catalogs, cancellation and ownership; run red; implement a per-pane guard and existing-pipeline recovery; run green. Owners: ShopScrollGuard, PopoService, dedicated tests and farm-host launcher as needed.
- [x] Stages: retain the diagnostic and resampling/geometry controls; add red image regressions; implement bounded stroke fitting in ChallengeStageAdapter; verify popup/incorrect-card/legacy-route negatives and scan cost.
- [x] Diagnostics: add a red retention/export regression with independent slots and heavy gesture churn; retain bounded shop actions/frames/results; verify existing immutable snapshot and ZIP contracts.
- [x] Release: update version identities and export expectations, compile fresh Smali, restore unrelated compiler-only changes from P1, run every canonical launcher and report every failure. Retain known pre-existing shop performance failure if still present.
- [x] Verify the signed APK's package/version/certificate/assets/DEX links; compare every baseline source file, create and verify the complete source manifest and ZIP, persist both deliverables and provide direct APK/source links.

This is an isolated ZIP-based project without an external git checkout. Prior release archives provide the immutable baseline.
