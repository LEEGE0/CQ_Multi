# CQ Multi 1.1.3 release verification

Version **1.1.3**, code **10103**, build **20261113-R1**; original package and signing certificate.

The new R1 diagnostic establishes: a delivered CONFIRM was followed by a 2122 ms capture rejection that discarded the shop transaction; a 1786 ms absent quiz observation blocked for freshness and was treated as quiz ownership; and the original recognizer repeatedly selected a visibly sold-out ticket without reaching BUY. Counters remained tickets3/keys5 in the retained right-shop history. The obscured battle image is correctly masked by the diagnostic Activity and does not justify changing geometry or battle recognition.

Read-only capture gaps now withhold input/counter progress while preserving the bounded shop transaction. Fresh coherent shop pixels must validate it before further decisions; the fixed 15-second decision-time deadline is never extended by repeated delays. Actual quiz, duel, window, geometry, scene and session revocation remain in charge. Small coherent return undershoots can receive at most two corrections; no fabricated movement or relaxed input freshness is used. Original rail and ignored-product reconciliation remain covered.

Positive same-card full-glyph sold-out evidence now filters both trusted original and supplemental ticket/key products after merge. BUY remains untouched. The mask is reproducible from the exact supplied photo; original template/assets remain unchanged. Earlier tests whose actual photos visibly contained sold-out labels now assert unavailable products; available full-frame/purchase controls are explicitly synthetic because no genuine available ticket/key photo was present in these inputs.

Actual quiz ownership is exposed separately from a freshness-only read-only wait. Existing quiz input limits, decisions and exclusive ownership for established quizzes remain unchanged.

The game diagnostic archive uses visible Activity or pending-export leases, preserves snapshots through rotation/picker completion, releases normal background freezes, fences late covered captures, and merges only a freshly analyzed slot so a masked peer cannot contaminate its previous good frame. Current diagnostics remain live.

Fresh canonical results: **35/35 passed**. Failed launchers: `[]`. All logs and supplemental results are retained. The first cold-search timing run overlapped compilation; the unchanged 650 ms assertion was additionally checked in an isolated sequential baseline/current pair, preserved in shop-cache-isolated-pair.json. No timing limit or recognition score was reduced to pass a check.

Target checks cover the actual delay sequence, original-core purchase/ignored state, actual sold-out pixels, explicitly synthetic available transactions, and lifecycle/archive contamination previously observed in independent RED probes. Tests use host/runtime boundaries and do not establish physical-device performance or success.

The original core, all 50 app assets, broker, geometry, duel/quiz modules, challenge logic and underlying ShopItemMatcher are unchanged. All 1343 prior manifested files are retained: 1286 unchanged, 57 scoped updates, no deletions. See source-scope.json and independent-apk-audit.json for the byte/linkage checks.

The existing conservative never-moved/single-page catalog policy still defers purchases/completion while automatically rechecking; this release does not claim that ambiguous case has independent endpoint evidence.

APK SHA-256: `0013427e6c6f92e2aaddeb2bf8befd480654d6d1be245198d768edbde3cf23a2`. No device installation was performed.
