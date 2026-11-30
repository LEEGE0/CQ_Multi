# Merchant compatibility regression

Run `python tools/test_multi_shop_scroll.py` with a JDK on PATH.

The default launcher verifies original-core provenance and executes released
`PopoService.inspect`, `frameReady`, `PendingFarm`, and the unchanged converted
APK `Controller`. It does not compile or execute `ShopScrollGuard`.

Both panes must close an unchanged actual merchant catalog within six fresh,
delivered observations. Original reset swipes must allow available ticket/key
pixels to reach product selection after two reset swipes. Available controls
paste original icon assets into a real merchant photograph. Synthetic BUY
observations cover price cancellation, retry, close, once-only purchase counting,
and separate counters in both panes. Source freshness, post-input settle,
physical ownership, pane generations, and late callbacks retain coverage.
Android capture/gesture transport is doubled; these tests do not establish
live device delivery, live BUY recognition, or performance.

The v1.1.2/v1.1.3 away/return/confirm policy is retired from production. It could
hold both initial product selection and catalog completion indefinitely. The
previous host-policy source is preserved as
`historical/ShopScrollHostTest-v113.java.txt`, and `ShopScrollDeferredTest.java`
records the old capture-delay policy; neither is run by the production launcher.
The retained guard class has no production reference. Its isolated synthetic
core-state checks can still be run with
`python integration/shop-scroll-tests/run.py --retired-guard`; passing them
makes no claim about the released runtime.

## Merchant visits must end (`ShopScanGuardHostTest`)

`ShopScanGuard` sits between production `PopoService` and the unchanged
original `Controller`:

- The original core treats the list as "not moved" only when its narrow rail
  band is almost pixel-identical. Animated card effects (glow, rays) defeat
  that, so the left reset or the final right scan could repeat forever. The
  guard compares a wider card sample by horizontal translation; when the cards
  did not translate it hands the core the previous rail pixels, so the core's
  own end-of-list logic proceeds.
- The core's short retry swipe after one unchanged rail is replaced by a
  full-length swipe on a second lane.
- Every visit is bounded: reset swipes, scan swipes, consecutive cancelled
  swipes and total time. Past a bound, rail swipes are not dispatched and the
  core is fed a stable rail, so it closes through its normal path and enters
  its timer wait.
- Unreadable frames inside a visit for 20 s press the merchant X (last
  recognized position). If the core reopens that merchant, the next visit is
  bounded from the start.

The test uses the actual merchant photograph with synthetic glow and
translation of its cards. It does not prove live device scrolling.
