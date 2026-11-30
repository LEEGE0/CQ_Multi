# CQ Multi 1.1.2 release verification

Version **1.1.2**, code **10102**, build **20261112-R1**. Same package and signing certificate as the preceding 1.1.1 P1 release.

The user reported right-pane shop scrolling failure. The supplied S1 diagnostic retained only the later eastern-card search loop; it does not identify the exact cause of the physical shop drag failing. Original-core replay established that unchanged shop observations can produce four swipes followed by a false completed scan.

The new per-pane guard verifies coherent horizontal translation in the product-card region. A candidate boundary needs an actual move away, translated return matching that candidate, and stable confirmation before the unchanged Controller may count its normal stable boundary checks. This applies to initial reset and final scan directions. Missed, stale, cancelled, overshot or ownership-revoked probes do not authorize completion. Recovery uses the existing pending-input/broker path with bounded travel and memory; it does not pause the pane or require manual restart. A never-moved single-page/empty catalog cannot independently establish an endpoint and remains pending automatic rechecks, including deferred purchases during the unverified initial reset. No claim of finite completion for that ambiguous case is made.

The eastern card matcher fits only a bounded range of text crop size/sampling phases with full-glyph, foreground and background gates. The .84 card acceptance remains. Verified body-close evidence outranks eastern promotion; the normal top-right carousel close remains usable. Existing stage IDs and row selection remain unchanged.

Independent bounded shop histories retain up to 200 semantic entries per pane, separately from rapid physical gesture logging. Records include actions, source ages/offsets, verification/recovery and purchase counters. Snapshots remain immutable and bounded.

Fresh canonical results: **34/34 passed**. Failed launchers: `[]`. Every result and raw log is in this directory. The known existing `test_multi_shop_cache.py` 650 ms host cold-search performance assertion is not relaxed; its retained behavior checks are additionally run through `ShopCacheBehaviorRemainder` when that budget fails. Physical-device timing is not established by host timings.

Original core, app assets, broker, duel and quiz sources remain byte-identical to P1. Every prior manifested source file is retained; 1252 are byte-identical and 31 contain scoped updates. Compiler-only changes outside the allowed generated owners were restored to P1. Actual signed APK binary linkage/signature/asset checks are in independent-apk-audit.json.

APK SHA-256: `cbb100a7904aac253c93e4dce5ef73df8b97dd0516ec6af3cf388201f992c404`.

Screenshot, original-core and production-host verification does not establish success on the physical Galaxy S26 Ultra. No automatic installation was performed.
