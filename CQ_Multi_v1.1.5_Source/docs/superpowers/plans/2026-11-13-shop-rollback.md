# Restore working shop flow implementation plan

**Goal:** restore the 1.1.1 shop purchase/scan/close controller flow while preserving requested challenge stages and later independent regional merchant and diagnostic fixes.

**Architecture:** remove ShopScrollGuard interception from the production pane host. Keep the unchanged original Controller and ShopItemMatcher, original gesture coordinates/timings/cancellation, and existing shared input broker. Keep positive sold-out filtering because supplied right-hand photo is visibly sold out; it is not evidence of a recognition false negative. Historical guard sources remain unused.

**Evidence/spec:** latest supplied 1.1.3 diagnostic: left 84.907 s /32 SHOP swipes/18 recovery drags; right 61.179 s /20 SHOP swipes/6 recovery drags. Endpoint probes sometimes succeed, then restart; right known ticket waits about25.3 s before selection. Frozen replay through actual original core with no guard closes either catalog after finite scans; it does not simulate successful physical input.

## Constraints and review focus

- Preserve original core, 50 assets, challenge stage IDs1–6, TownMerchantAdapter, both-pane coordinate offset and gesture broker.
- Never claim physical phone validation from host replay.
- Empty/static/single-page catalogs must reach ordinary finite close; eligible products must enter original BUY/price/counter flow.
- Cancelled inputs must retry; true quiz/duel/window revocation must still stop stale input.
- Correct sold-out filter and original availability thresholds remain unchanged.
- Release version1.1.4/code10104/build20261113-R2, same package and certificate; deliver direct APK and source ZIP.

## Task1: restore compatibility (agent)

- [x] Add behavioral production-host regression using unchanged original APK core; observe failure before rollback.
- [x] Remove guard capture, overrides, planning, delivery/cancellation hooks from integration/java/com/cq/popo/PopoService.java; keep semantic diagnostic decision logging and quiz freshness ownership distinction.
- [x] Verify both-pane finite close, available ticket/key purchase/counters and cancellation. Relabel historical guard tests as inactive policy; canonical checks assert actual production behavior.

## Task2: release and independent verification (root/reviewer)

- [x] Update only version metadata and README; compile production Java with pinned JDK/Android toolchain; restore unrelated compiler-only Smali changes.
- [x] Run all canonical tools/test_multi*.py checks and record failures without changing thresholds; independent reviewer checks final diff.
- [x] Build signed APK, inspect actual APK identity, certificate, DEX linkage and unchanged core/assets.
- [x] Retain all existing source files, add scoped validation records, verify ZIP CRC and every source manifest hash, save both final files and return direct download links.
