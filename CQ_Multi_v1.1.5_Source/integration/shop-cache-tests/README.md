# Shop item cost and exact evidence

Run `python3 tools/test_multi_shop_cache.py` from the source root. The runner
verifies original core/template hashes and the two exact retained game inputs,
then runs production `ShopItemMatcher`/`ShopViewportAdapter` with the actual
original APK `Recognizer` and `Controller`, rather than compile-only stubs.

The real inputs were recorded on Samsung SM-S948N SDK37 at 2026-10-29 13:32:59
GMT+09:00, Build `20261029-L2`. They are canonical recognition inputs, not full
physical screenshots. Both report SHOP after the existing viewport translation,
but their device analyses exceeded the unchanged 1800ms freshness limit. The
original translated recognizer already supplies one ticket product per pane.

Before caching, the new regression failed because repeated identical ROI input
still took 1418ms/2164ms on the host. The cache stores only an immutable list of
supplemental detections and a copy of every pixel in the relevant search ROI.
It compares all pixels, screen, dimensions and ROI bounds before reuse. Every
call still merges into a fresh observation with current original anchors,
products, rail samples/signature and conflict policy. A changed ROI pixel,
scene or image dimensions triggers the original complete search. Scale coverage,
resampling variants, score thresholds and the service freshness deadline remain
unchanged.

The test covers both real inputs, cold miss/fresh hit timings, copied input and
detection snapshot alias safety, one-pixel ROI invalidation, an erased ROI,
outside-ROI mutations with fresh anchors/rail data, scene/dimension switches,
fresh SHOP product conflicts and fresh BUY type conflicts. BUY word imagery and
BUY observations are explicitly synthetic controls. The actual original
controller must continue from selection/purchase to the next goods swipe on
fresh cache hits, even with intervening unavailable notifications.

The later `afterbuy-slot-{1,2}.png` fixtures retain the S1 failure after goods
were bought. The first left card contains a character inside the true icon
search area. Exact whole-ROI reuse cannot help when that item changes. The new
test therefore changes one actual first-card ROI pixel on **every** fresh frame.
The original code fails with a 1213ms left median; the optimized full pipeline
measures 485ms left and 243ms right in the first green host run, below the
generous 650ms per-pane median regression bound.

The cold path now builds exact RGB distances to 16 foreground palette centers.
For each sample, `max(0, |pixel-center| - |template-center|)` is a conservative
RGB L1 error bound. Only a sum above the existing `25 * 3 * count` color-error
budget can reject a candidate. Every survivor uses the original exact prefix,
MAE, variance, correlation, edge, deduplication and conflict rules. Bright-first
bound traversal does not reorder the original exact scoring arrays. Cheap
anchors run before the unchanged uniform-window check, and luminance work runs
after exact color error passes. All .70..1.50 independent-axis sizes remain.

Run `python3 tools/test_multi_shop_cache.py --compare-controls` to compile the
hash-retained delivered S1 matcher in an isolated test class loader and compare
all 67 earlier independent image trials, plus synthetic color perturbations
that cross accepted/rejected score boundaries. It compares every accepted
detection, product coordinate and exact float bits for score, color error and
correlation. `ShopItemMatcher-S1.java.txt` is a test-only baseline and is never
packaged into the application. An all-background template also verifies safe
handling of an empty variant list.

Host timings are offline replay measurements, not device performance proof.
The 300ms identical-frame cache bound and 650ms changed-frame median bound catch
the prior repeated exhaustive work. Reuse never makes an old observation
eligible for input: recognition, frame generation and capture age checks still
run normally, with the unchanged service freshness deadline.
