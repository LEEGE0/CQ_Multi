# Independent shop item image trials

Run `python3 tools/test_multi_shop_item_integration.py` from the source root.
This executes the production viewport adapter and item matcher with the unchanged
original APK farm classes, and verifies the original JAR and all eight original
item-asset hashes against the retained extraction records.

The real merchant and arena resamplings are retained unmodified. Positive item
and BUY images are **synthetic test imagery**, generated independently from eight
original shop/BUY word/icon assets. Foreground masks replace template card
backgrounds with solid blue, light, dark or patterned backgrounds. The finite
trials include 0.8x, 1x, 1.25x uniform scaling and independent-axis aspect changes
(1.2x0.85 and 0.85x1.15), with nearest and bilinear resampling. These do not prove
recognition of arbitrary backgrounds, sizes, occlusion, or real purchase dialogs.

The adapter must retain SHOP inverse coordinates, BUY close/price points, and
non-shop screen evidence. Blank backgrounds, unrelated merchant goods, real
arena images and mixed ticket/key BUY evidence cannot authorize a purchase.
Unknown/ambiguous BUY output is passed to the original Controller to verify that
it closes the dialog instead of pressing its price target. Explicit synthetic
trusted-state controls reject opposite new BUY evidence, and exact original word
matches prevent a new opposite class being appended to the same merchant card.
Three actual non-target merchant goods are also cropped and composed into the
SHOP and BUY item regions as separately labeled synthetic negative controls.

The runner writes case PNGs, `trial-provenance.json`, `results.json`, and the
original/updated `shop-item-comparison.png` to `build/shop-item-integration-tests`.
Original template SHA-256s are included in the trial record. The original result
uses the unchanged core on the same old merchant translation, so the comparison
isolates item matching from the earlier viewport correction.

Each result records actual accepted matcher rectangles and scores in `detections`.
These are full scaled-template rectangles, not silhouettes. Subtract the row's
`canvasOffsetX` from a detection x when drawing on its unshifted trial PNG. No
rectangle is generated for absent or rejected evidence. `compiled-inputs.json`
records source/class hashes for the evaluated production snapshot.

`originalMillis` and `updatedMillis` measure each adapter phase on the host JVM,
after the common initial core inspection. One adapter is reused to reflect the
production per-pane cache, and calls the adapter's warmup hook before frame
timing when that hook exists. `warmupMillis` records this separate preparation.
These observations are diagnostic timings, not Android latency guarantees or
timing assertions.
