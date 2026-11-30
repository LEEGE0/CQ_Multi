# Regional town merchant regression

Run from the source root with a full JDK on PATH:

```
python tools/test_multi_town_merchant.py
```

The suite verifies provenance, compiles Java signatures and the production adapter, and runs the unchanged converted original APK Recognizer and Controller under `-Xverify:all`. Compile-only stubs never enter the runtime classpath. `--unadapted` omits the adapter and reproduces the failing direct-nearest photo behavior.

`fixtures/01-6543.jpg` is the exact user-supplied 1536×709 photo. Four retained Pillow derivatives use the documented direct 1170×540 projection or source compressed to 960×540 and pasted at x105 in 1170×540, then farm 768×355. Four `host-*` derivatives retain the actual host test pipeline's ImageIO/Java2D and Android Bitmap-runtime sampling, including the distinct nearest-source/bilinear-farm boundary. SHA-256 hashes and transformations are recorded in `provenance/fixtures.json`.

The suite checks countdown detection, the original two-capture stability gate and a TAP inside the large NPC on both derivative families. It checks unchanged five-second timer-disappearance behavior and rejects the remaining EVENT banners and bakery timer after merchant-clock removal. Changed clock digits, nearby text, timer removal, a second countdown, flat-red controls and seeded completed-purchase state are explicitly synthetic. The four `synthetic-*-actual-font-2m27s-*` images remove the photographed leading digit and padding to check centered and narrower M:SS layouts; they are not additional real screenshots. Legacy-skin preservation uses a synthetic original TOWN observation because no second regional town screenshot was supplied.

The adapter does not perform general OCR. Its additional evidence is a red pill, digit-like stroke slots, and a two-lobed colon with descending local brightness and a dark middle gap. Three-digit layouts use fields tied to that same colon. Original global face/pack thresholds, core Smali and template assets are provenance-checked and unchanged.
