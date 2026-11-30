# Shop SOLD OUT exclusion

Run `python3 integration/shop-availability-tests/run.py` with a JDK on PATH.
Add `--cost` for an offline filter-only overhead report. Run
`python3 integration/shop-availability-tests/run_host.py` for actual production
PopoService → Controller → PendingFarm delivery and purchase-policy coverage.

The unchanged 1170×540 fixture is the user-supplied latest diagnostic
`game-record/slot-2.png`. Its middle ticket card visibly says `품절입니다.`.
Production-size replay (768×355) reproduces raw RECOVERY, then translated SHOP
with an original-core ticket at (588,138.5). ShopItemMatcher contributes no
fallback detection on that image. The false selectable product therefore
originates in the original core's retained title match, not the supplement.

ShopViewportAdapter applies availability only after merging both product
sources, in the same translated image coordinates. The static 105×24 glyph mask
is derived from the exact photo rectangle (734,219)–(839,243); provenance records
the screenshot SHA and derivation. The runner reconstructs the mask from those
raw pixels and checks it against the embedded production strings. Original APK
core Smali, core runtime JAR, template images and catalog hashes are verified.
There is no new APK asset or asset-loader/service change.

A full dark-glyph/bright-background pattern, strong contrast, whole-word and
five syllable-region correlation, a bounded scale search and a local same-card
position must all agree. Gray icon/background color alone, an erased/covered
word, text on another card or text outside the known merchant region cannot
remove a product. An unmatched label remains unclassified. Price and close
anchors, rail pixels/signature and BUY recognition remain owned by the original
code. Shape samples precompute on the existing template-loading warmup path.

Tests include the actual latest photo with both nearest and bilinear sampling,
bounded frame scales, original and supplemental products, actual legacy SOLD
OUT ticket/key labels, neighboring/partly clipped cards, moving cards, currency,
gray backgrounds and partial occlusion. The host test verifies the original
controller's forward-scan state before replaying the real SOLD OUT frame: no
product or price tap is queued and existing ticket/key counts remain 3/5.
Available icon cards and BUY observations are explicitly synthetic controls;
these verify original selection, cancellation, retry and exactly-once counting.
No real available full-card photo or live BUY photo is claimed.

The older shop-cache `slot-1.png` and `slot-2.png` also visibly say SOLD OUT;
their old adapter/business assertions were false positives. Their expected
merged product list is now empty, while direct matcher/cache evidence tests
retain their prior word/type/detection contracts. The purchase/cache continuation
test now uses an explicitly synthetic available original icon on a real merchant
background.

All runtime tests put the unchanged converted APK JAR before generated classes,
so production Recognizer and Controller execute instead of compile-only APIs.
Offline host timings are not a device latency or successful live purchase claim.
