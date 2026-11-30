# Real left-pane UNKNOWN diagnostic

Run `python3 tools/test_multi_left_diagnostic.py` from the source root. This uses
the actual original APK `Recognizer` and `Matcher`, with the original core JAR,
core Smali, template assets and supplied diagnostic inputs hash-verified first.
Only Android geometry types are represented by existing boundary stubs.

The earlier supplied `game-record` was frozen on 2026-10-29 at 12:51:18 GMT+09:00
on a Samsung SM-S948N, SDK37. The original two PNGs and the later
`1310-slot-1.png`, recorded at 13:08:27, are exact canonical recognition inputs,
not full physical screenshots. `fixtures/provenance.json` records their hashes,
source report hashes, recorded crops and candidate corrected geometry.

The report gives left task/root x0..1147, but a display-wide client inset clips
the selected application to x104..1147. Its fitted crop is then
`(104,289)-(1147,875)`. Removing that left cutout inset from layout fitting gives
client `(0,84)-(1147,1080)` and candidate crop `(0,259)-(1147,904)`. The right crop
`(1170,291)-(2205,873)` is unchanged. Production `PaneGeometry` computes and checks
these literal expected rectangles here; host inset-policy behavior is tested
separately.

For each candidate canonical pixel center, the test projects through physical
coordinates into the old recorded crop and samples **only retained pixels**.
Newly exposed source strips stay black. No template is pasted into a frame;
missing HUD/footer or cutout/divider pixels are not reconstructed. Bilinear and
nearest variants are retained as explicit robustness trials, without claiming
bit-identical Android Skia sampling.

Both baseline variants reproduce left UNKNOWN and right TOWN. Correcting the
retained left geometry improves the genuine `town_start` match and aligns it at
the same `(619,312)` farm position as the right control. It still stays below the
unchanged .89 gate and remains UNKNOWN: the input already lost part of the
footer, and reprojection adds resampling. This is evidence for a crop/alignment
defect, **not proof of complete corrected capture or on-device TOWN recovery**.
Roof/trophy scores are recorded as supporting measurements; neither independently
authorizes TOWN in the original recognizer.

The runner writes `results.json` and two retained-pixel reprojection PNGs in
`build/left-diagnostic-tests`. The report shows repeated fresh left UNKNOWN/NONE
decisions and no slot1 broker submissions. The narrow divider mask and occasional
panel holds also exist, but do not explain the sustained left UNKNOWN state.

The later diagnostic retains the narrower left task/root `(0,0)-(1121,1080)`.
Production `PaneGeometry` must reproduce its recorded application
`(104,84)-(1121,1080)` and crop `(104,296)-(1121,868)`, then the candidate
application `(0,84)-(1121,1080)` and crop `(0,267)-(1121,897)`. The regression
asserts these literal rectangles and leaves every newly exposed
left89/top25/bottom25 canonical strip black.

For this later input, the original recognizer reports UNKNOWN with bilinear
`town_start` score `0.75691724` at `(619,318)`. Retained-pixel reprojection moves
the marker to `(619,312)` and reaches TOWN at `0.89690906`, through the unchanged
original `.89` gate. Its nearest variant reaches only `0.8699755` and remains
UNKNOWN. These are **offline retained-pixel sampling trials, not fresh corrected
capture, complete recovery or on-device proof**. No missing pixels are synthesized
and no recognizer threshold or template is changed. The earlier fixture still
remains UNKNOWN after both reprojection variants, as before.

The runner also writes `1310-slot-1-reprojected-{bilinear,nearest}.png` and stores
the later measurements in `results.json` under `latest_1310_trials`.
