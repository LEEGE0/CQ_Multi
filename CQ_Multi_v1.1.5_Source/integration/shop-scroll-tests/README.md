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
