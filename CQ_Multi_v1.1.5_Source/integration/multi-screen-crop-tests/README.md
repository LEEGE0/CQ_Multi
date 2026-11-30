# Real split-screen crop regression

Run `python3 tools/test_multi_screen_crop.py` from the source root. This test is
included in the normal `build.py --tests-only` suite and needs only Python 3 and
the existing JDK 17+ setup. Java ImageIO reads the fixture; no Pillow, NumPy,
Android device, network download, or previously generated test classes are used.

`fixtures/split-screen-4989.jpg` is the supplied 709×1536 screenshot: upper game
mode selector and lower town, with asymmetric system bars outside the game app
client areas. The window/root rectangles are explicit regression inputs. They
are plausible outer/client metadata for this image, not a claim that on-device
accessibility metadata was recorded.

The test compiles the actual `PaneGeometry.applicationBounds`, `PaneGeometry`,
`DuelSnapshot`, duel bridge/vision, `QuizSnapshot`, and quiz recognition. Existing
Android boundaries supply bitmap resampling, assets, and the service context.
The capture crop/padding sequence matches `MultiService.processScreenshot`.

The outer-bound control misses the upper mode screen and lower town marker.
Resolving the root/client bounds restores production `MODE_SELECT` recognition
and the retained town marker above its `.89` threshold. Quiz recognition must
remain absent. Farm `Recognizer` exists only as retained Smali, so this harness
independently translates its `town_start` Matcher gate; it does **not** claim to
execute the full farm recognizer or Android screenshot/accessibility APIs.

For a deliberate regression demonstration, run
`python3 tools/test_multi_screen_crop.py --legacy-outer`. It bypasses client-bound
resolution and must fail the restored town-recognition assertion.

`fixtures/split-screen-5024.jpg` adds the supplied upper portal selector and lower
town at the right end. With the same explicit test rectangles, outer bounds miss
the retained `challenge_footer` (.89), `town_start` (.89), and
`town_right_trophy` (.92) gates. Client bounds restore all three, without a false
quiz result or a portal/town marker cross-match. These are independent
translations of the retained matcher gates, not execution of the full farm
recognizer or evidence of the device's actual window/root rectangles. The image
supports the same content strips at y=214..612 and y=909..1307. This is a crop
recognition regression, separate from the OS touchable-region cover regression.

Use `python3 tools/test_multi_screen_crop.py --portals-only --legacy-outer` to
demonstrate the 5024 portal-recognition failure independently. It must fail the
restored portal-marker assertion. The test dependencies remain Python's standard
library and the existing JDK.

## Recorded device viewport regression (5053)

The runner also executes `DisplayViewportRegression`. Unlike the earlier fixture
root rectangles, its native 1080×2340 geometry is recorded device metadata from
the supplied 1.0.4 game diagnostic (Samsung SM-S948N, SDK 37):

| Item | Recorded screen bounds |
| --- | --- |
| Upper application task and root | `(0,0,1080,1147)` |
| Lower application task and root | `(0,1170,1080,2340)` |
| Visible status bar | `(0,0,1080,112)` |
| Visible navigation bar | `(0,2205,1080,2340)` |
| Lower crop used by 1.0.4 | `(0,1451,1080,2058)` |

The lower sampled frame was current, 77 ms old, with no quiz present and no
control-panel exclusion inside its crop. Its application root really filled the
task; a smaller root is not an available correction on this device. The fixture
package includes only the relevant screenshot and recognition frame, with no
full window/event log or unrelated application metadata.

`PaneGeometry.applicationBounds(task, root, displayClient)` intersects the
existing task/root result with a display client rectangle **before** the 16:9
fit. The recorded visible bars produce display client `(0,112,1080,2205)`:

| Pane | Resolved viewport | 16:9 content crop |
| --- | --- | --- |
| Upper | `(0,112,1080,1147)` | `(0,326,1080,933)` |
| Lower | `(0,1170,1080,2205)` | `(0,1384,1080,1991)` |

The lower crop moves up 67 screen pixels; the upper crop moves down 56 pixels.
Already inset roots remain unchanged, because this is an intersection rather
than subtracting inset sizes twice. A null display client preserves the existing
two-argument fallback. A known empty, malformed, or disjoint display client
returns an empty rectangle for the host to reject. Tests also cover missing,
malformed and disjoint roots, input immutability, invalid tasks, and rotated
displays with left/right insets.

`fixtures/diagnostic-5053-slot-2.png` is the actual 1170×540 recognition input.
Its retained `challenge_footer` score is `0.547195`, below the unchanged `.89`
gate. Reprojecting only its already captured footer pixels by the corrected
geometry moves them down `59.604613` canonical pixels and scores `0.952751`.
The unavailable top remains black; this does not reconstruct a full missing
native screenshot or execute the full retained Smali farm recognizer.

`fixtures/split-screen-5053.jpg` is the supplied 709×1536 screenshot. Its
coordinates use the recorded native y bounds scaled by `1536/2340` and rounded,
without marker fitting. The current crop misses both portal footer gates;
display-client clipping changes upper scores `0.741925 → 0.927070` and lower
scores `0.547985 → 0.946773`. Quiz recognition stays absent. The earlier 4989/5024
tests now use the same three-argument API and retain their passing mode, town,
portal and trophy results.

The red run used the current two-argument behavior and failed at the literal
lower viewport expectation: expected `(0,1170,1080,2205)`, actual
`(0,1170,1080,2340)`. The green run checks the new overload and its recognition
effects, without changing marker thresholds, search ranges, or gesture logic.

## Landscape visible-bar fallback (4949)

`LandscapeSystemBarsRegression` uses the uploaded 1536×709 screenshot already
preserved as `integration/multi-fixtures/landscape.jpg`. Its left stage-clear
game is wider than its right town game. Their literal content crops are
`(0,170,754,594)` and `(768,191,1448,573)`; both are centered at y=382 after the
55-pixel top system strip is excluded. The existing 16:9 geometry is correct.

The missing case is an edge-to-edge root with unavailable or zero service-context
insets. The old host used only its WindowMetrics client, so that metadata case
retained the top status strip (and potentially the right navigation strip).
`DisplayClientBounds` supplements the existing task/root/metrics intersection
using visible `TYPE_SYSTEM` windows titled exactly `StatusBar`, `NavigationBar`
or `NavigationBar` followed by digits. A recognized window must also be a thin
strip spanning an application edge. It is resolved separately for each app,
including split status windows and the navigation/status corner in either order.
Already inset clients stay unchanged. Unknown titles, ordinary app/overlay
windows, broad shades, partial controls and nonedge windows never become insets;
existing occlusion and input guards continue to handle them.

This screenshot did not include device window metadata. The edge-to-edge roots,
zero metrics insets, bar titles and strip rectangles are explicit regression
inputs derived from the visible layout, not recorded device API observations.
The test demonstrates that this missing-inset case reproduces the observed
recognition failure and that independent visible-bar metadata repairs it. Actual
Samsung title/inset reporting and touch delivery still require device checking.

The unchanged retained gates improve as follows:

| Uploaded landscape game | Service insets only | Visible bar fallback | Gate |
| --- | ---: | ---: | ---: |
| Left `stage_clear` | 0.556481 | 0.945234 | .90 |
| Right `town_start` | 0.812337 | 0.918696 | .89 |

The first red run delegated the new helper to the old geometry and failed at
expected client `(0,55,754,709)`, actual `(0,0,754,709)`. A source-extracted
`MultiService.scanWindows` test independently failed before integration. The
green tests execute the production helper and host bodies, assert the screenshot
scores and literal crops, retain inverse touch mappings, and verify that hiding
a bar changes geometry and invalidates pending coordinates. Portrait fixtures
and the recorded 5053 insets remain covered by the same runner.

`python3 tools/test_multi_screen_crop.py --legacy-service-insets` deliberately
bypasses the new fallback for this screenshot and must fail the restored
stage-clear marker assertion. This negative control leaves production sources
unchanged. `python3 tools/test_multi_window_capture.py landscape-bars` exercises
the live host integration, root-read isolation and unavailable-title fallback.

## Recorded landscape camera-safe-area regression (1251)

The later 1.0.8 diagnostic supplies actual 2340×1080 window/root/inset metadata
and both sampled canonical recognition frames. Its left task/root is
`(0,0,1147,1080)`; right task/root is `(1170,0,2340,1080)`. The old display client
was `(104,84,2205,1080)` because the inset query combined visible bars with the
physical camera cutout's 104-pixel left safe inset. Applying that safe strip to
the full-height game viewport reduced the left crop to
`(104,289,1147,875)`, zooming and clipping its top and bottom. The left frame was
fresh and repeatedly classified `UNKNOWN`; the working right frame was `TOWN`.

Visible status/navigation bars still determine the client rectangle. A physical
camera safe area no longer becomes a layout inset: the query requests only
`statusBars | navigationBars`, producing `(0,84,2205,1080)`. Existing root
intersection still respects an application that actually lays itself out inside
camera insets. The left content crop becomes `(0,259,1147,904)`; the working right
crop remains `(1170,291,2205,873)`. No dimensions or window IDs are hardcoded.

Each scan reads one `WindowMetrics` observation for both its bar client and
physical cutouts. A bar or cutout query failure suspends the scan; it cannot
fall through to an unclipped root or mix in a second rotation's metadata.
Physical `DisplayCutout.getBoundingRects()` regions are copied into a local scan
snapshot and passed into the existing exact occlusion masks and input guards.
They block their actual pixels without removing the rest of a safe-inset strip
from the game's coordinate system. A failed physical-cutout query cannot
authorize a new scan. Narrow system covers, transient overlays and the split
divider retain their existing exact masking behavior. The recorded Korean
navigation title and blank status title are not expanded into title heuristics;
the device's visible bar insets already identify their layout contribution.

`tools/test_multi_mask_host.py` reproduces the actual old combined-inset query
and fails before the fix, then asserts both corrected literal crops, retained
portrait geometry and independently copied physical cutout bounds. Its mutation
mode rejects reintroducing the camera safe inset and aliasing OS cutout bounds.
`tools/test_multi_window_capture.py camera-cutout` executes the real scan and
occlusion bodies with the recorded bar/window geometry plus an explicit local
camera bounding rectangle. The diagnostic did not record that physical rectangle;
the supplied test rectangle tests the mask contract rather than claiming a
measured device camera shape. Consecutive scans retain independent masks and
unavailable physical metadata suspends fresh input authorization.
`tools/test_multi_window_capture.py atomic-display` additionally supplies different
metrics on successive OS reads and requires exactly one read per scan, unchanged
right-pane geometry and a mask from that same observation. `bar-failure`
independently rejects falling through after a failed bar query even when a
second OS read would succeed. Both cases failed before the atomic snapshot fix.

The diagnostic contains clipped canonical frames, not a full native screenshot.
Reprojecting only retained left-frame pixels into the corrected crop aligns the
town marker but cannot reconstruct missing top/bottom/left pixels. A new device
capture is required to verify complete restored recognition and operation.
