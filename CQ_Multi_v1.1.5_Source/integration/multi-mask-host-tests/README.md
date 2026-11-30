# Source-derived masking and freshness integration tests

Run `python tools/test_multi_mask_host.py`; append `--mutations` to prove that representative broken production bodies are rejected.

The runner extracts the actual `MultiService.readDisplayGeometry`, `DisplayGeometry`, parameterized `readDisplayClientBounds` / `readDisplayCutoutBounds`, `liveOcclusion`, `frameMaskCurrent`, `pathAvoidsOcclusion`, `maskForeignPixels`, and `WindowScan` bodies, and the actual `PopoService.updateOcclusion`, `isSafePath`, `FrameRequest.current` and supporting getters. It compiles these with the unmodified production `PaneGeometry`, `PaneOcclusion`, `GameWindowPolicy` and `WindowMetadataCache`. The template implements no substitute mask/guard/reset policy. Android boundaries only provide observations, exact integer region/pixel storage and ownership instrumentation.

Coverage includes:

- The recorded Samsung 1080×2340 task/root geometry with visible status/navigation bars; the lower native crop becomes `(0,1384,1080,1991)`.
- The recorded 2340×1080 landscape diagnostic: physical camera safeInsetLeft104 is excluded from the viewport query; visible status84/navigation135 stay applied. The left crop is `(0,259,1147,904)` and the working right crop stays `(1170,291,2205,873)`. An actually inset application root remains authoritative.
- Exact physical `DisplayCutout.getBoundingRects` snapshots, copied independently from OS observations. Physical holes feed the per-scan occlusion mask rather than shrinking the game layout. Unavailable cutout metadata suspends the scan; absent hardware cutouts yield an explicit empty mask.
- The recorded upper system cover `(1033,516,1080,933)`, clipped to native content and blacked before any recognition.
- Every pixel of a nonzero-origin crop with disjoint mask pieces, an interior hole and out-of-content region bounds. Source and exported-region mutation cannot alter the capture mask.
- Clear-mask identity, independent ownership of copied pixels, and exactly-once disposal on draw/iterator/copy failure. The mask method leaves source disposal with its caller.
- Missing, invalidated, future-dated and expired metadata; changed selected ID/package/window geometry; changed, absent and fully covering masks; expired run token and hidden/stopped pane.
- Exact region holes for safe paths, conservative envelope rejection, nonfinite/empty/out-of-content paths and canonical-to-screen safety conversion.
- Mask A→B→A generation changes and broker/farm/quiz/town/duel/controller cancellation, so old matching-mask evidence cannot revive.

Mutation mode alters only generated test compilation inputs. It never writes production sources. It rejects camera safe-area viewport clipping, aliased physical-cutout observations, ignored bar insets, missing native translation, bounding-rectangle masking, failed-result leaks, freshness/identity/geometry/equality bypasses, unsafe live paths, missing generation increments and missing broker cancellation.

These are host integration checks and a regression reproduction derived from the supplied diagnostic. Android `RegionIterator` is represented by exact horizontal runs; real Android may coalesce them into taller rectangles. Bitmap/Canvas, window metrics/insets and reset targets are narrow doubles. Actual screenshot capture, system inset reporting, touch delivery and behavior on a physical Samsung device remain unverified by this harness.
