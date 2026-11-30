# CQ Multi 1.1.4 release verification

Version **1.1.4**, code **10104**, build **20261113-R2**, original package and certificate.

## Cause and minimum correction

The supplied 1.1.3 report shows repeated extra endpoint/reverse/return probes: left retained history contains32 SHOP swipes and18 recovery drags over84.907s; right contains20 SHOP swipes and6 recovery drags over61.179s. Counters do not progress. Some endpoints verify successfully, then further probing resumes; the right known ticket waits about25.3s before selection. It would be inaccurate to say no products or no endpoints were ever recognized.

ShopScrollGuard runtime interception, capture, override, replacement swipe geometry/duration/settle, and delivery/cancellation hooks are removed from PopoService. The unchanged original Controller again owns initial reset, product selection, BUY price/type validation, once-only accounting, scanning, closing, and timer wait. Original PendingFarm coordinates, duration, cancellation and settle are restored. No retry timeout, lowered recognition threshold or new shop policy replaces the removed guard.

The latest right photo visibly says sold out. The positive same-card availability filter is therefore retained; this evidence does not establish an available-item false negative. ShopItemMatcher, viewport translation, original core13 files and all50 assets remain byte-identical. Challenge stages, regional timer recognition, shared gesture broker, duel/quiz modules, quiz ownership distinction and diagnostic archive remain unchanged. Historical ShopScrollGuard sources and direct unit tests are retained as inactive code; their old conservative policy is not production behavior.

## Verification and limits

The new production-host regression failed against1.1.3 before rollback and passes with the restored flow. Checks use actual PopoService inspect/frameReady/PendingFarm and the verified original APK core. Both panes close a stable actual-photo catalog in bounded frames and return to timer wait. A separate production-host replay of both latest supplied diagnostic photos queues four original swipes then close on the fifth fresh observation in each pane; the right sold-out ticket is correctly excluded. Frozen pixels and doubled callbacks do not prove physical motion. Explicit synthetic available ticket/key overlays test image-to-selection; controlled BUY observations test cancelled price retry and exactly-once counters. Existing input freshness, stop, masking, geometry, quiz, duel and shared input tests remain required. These tests do not simulate a physical phone completing a live game shop.

Canonical launchers: 35; first-run failures: []. Every result and log is retained in summary.json. Any isolated cache timing comparison is recorded separately without changing the650ms threshold.

Independent audit verifies the signed APK identity, certificate, unchanged assets/core, actual decoded internal method/field references and absence of ShopScrollGuard references from production PopoService classes. Prior source files are retained, with only scoped edits and new validation records. No installation was performed.

APK SHA-256: `32d72a427a1c7eed6d8ed599db3bf07f9f56a5daf17fc5a468feabc6412becc1`.
