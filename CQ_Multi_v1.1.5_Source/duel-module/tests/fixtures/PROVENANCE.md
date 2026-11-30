# Screenshot fixture provenance

All real screenshots are the user's supplied game pixels. No OCR engine,
network service, generated character, or installed/system font is used.
`frame_NNN.jpg` means a frame sampled from `4753.mp4` at approximately
`NNN - 1` seconds. The video was normalized to 1170 × 540 before sampling.

## Real held-out screenshots

These screenshots are not the screenshots used to train screen templates.
Literal expected labels were checked against their visible titles/buttons.

| Fixture | Source | Expected screen / counter |
| --- | --- | --- |
| main_001.jpg | video frame001 | MAIN |
| mode_002.jpg, mode_003.jpg | video frames002/003 | MODE_SELECT |
| entry_10_image.png | 03-4751.jpg, bilinear resize from 1536 × 709 | ENTRY, 10/6 |
| entry_9_045.jpg, entry_9_046.jpg, entry_9_047.jpg | video frames045/046/047 | ENTRY, 9/6 |
| opponent_010.jpg | video frame010 | OPPONENT; counter intentionally not exposed |
| counter_8_47_25.png | video 47.25 seconds, fresh FFmpeg extraction and scale1170:540 | OPPONENT; real 8/6 verified separately with TicketReader |
| team_014.jpg, team_019.jpg, team_050.jpg | video frames014/019/050 | TEAM |
| loading_027.jpg, loading_029.jpg, loading_051.jpg, loading_055.jpg | video frames027/029/051/055 | LOADING, including late character arrival/title slide |
| battle_035.jpg, battle_039.jpg, battle_057.jpg, battle_063.jpg | video frames035/039/057/063 | BATTLE |
| win_041.jpg, win_042.jpg, win_064.jpg, win_066.jpg | video frames041/042/064/066 | WIN, including glow and animated title |
| result_044.jpg | video frame044 | RESULT |
| quiz_007.jpg | video frame007 | QUIZ |
| goddess_016.jpg, goddess_018.jpg | video frames016/018 | UNKNOWN; goddess selector must never trigger team start |

Frame047 is visibly **9/6**, despite an admission/loading spinner. Its
numerator was initially mislabeled 8 during setup and corrected after
inspecting an enlarged pixel crop, before changing recognition code.
The first observed real 8/6 is on the opponent screen. No real ENTRY8
screenshot exists in the original video inputs; the v0.1.1 regression below adds the user's real ENTRY8 screenshot. The 47.25-second frame differs from
frame048 used to obtain the 8 glyph.

## Explicitly synthetic fixtures

`synthetic_entry_0.png` through `synthetic_entry_8.png` copy the real
ENTRY frame004 and replace only the numerator. Replacement characters
are **genuine copied game HUD glyphs**, right aligned immediately before
the original `/6` context. Their purpose is sequence/boundary coverage;
they are not evidence of real in-game zero/one counts.

| Digit | Real glyph source, 1170 × 540 coordinates (exclusive right/bottom) |
| --- | --- |
| 0 | frame004, (1091,19)–(1102,30), actual 10/6 counter |
| 1 | frame004, (1084,19)–(1088,30), actual 10/6 counter |
| 2 | frame004, (804,19)–(815,30), actual 163,642 amount |
| 3 | frame004, (761,19)–(772,30), actual 163,642 amount |
| 4 | frame004, (791,19)–(802,30), actual 163,642 amount |
| 5 | frame004, (938,19)–(949,30), actual 35,147 amount |
| 6 | frame004, (778,19)–(789,30), actual 163,642 amount |
| 7 | frame004, (976,19)–(987,30), actual 35,147 amount |
| 8 | frame048, (990,20)–(1001,31), actual 8/6 counter |

`synthetic_blank_numerator.png` erases the numerator only;
`synthetic_missing_context.png` erases the `/6` only;
`synthetic_garbage_numerator.png` replaces the numerator with a solid white
rectangle. All remain recognizable ENTRY screens but must return null
counts. `synthetic_black.png` and `synthetic_yellow.png` are uniform-color
negative screens; neither may trigger any state.

Screen training sources and every original crop are recorded in
`app/src/main/assets/vision/provenance.json`; the prep script uses only
original files, never this held-out screenshot directory.

## Verification and practical limits

Run `python tools/test.py` from the project folder. It compiles with Java8
language/API compatibility and exercises real assets via the same public
Vision and TicketReader APIs used on Android.

Templates target the supplied Korean game build, HUD font, and 1170 × 540
normalization. They tolerate JPEG/scaling noise, small alignment changes,
the loading title movement, and the provided victory animation. Unsupported
layouts, occlusion, a different localization/UI/font, or a substantially
different aspect ratio can conservatively yield UNKNOWN/null and retry.
Confidence is a template similarity score, not a calibrated probability.
No on-device game validation has been performed.

## v0.1.1 ticket regression

`entry_8_user_4767.png` is the user's newly supplied 4767.jpg (1536×709), normalized to1170×540 using bilinear resampling. It includes the real overlay and the real8/6 counter and is a held-out regression image, not a new digit template. `entry_8_user_4767_q75.jpg`/`q90.jpg` are JPEG derivatives. The synthetic0/1 q75/q90 fixtures are recompressed versions of the earlier genuine-glyph synthetic fixtures; they are not new real captures. These derivatives test the same antialias/compression failure and the entry boundary.


## v0.1.4 native ticket regression

`entry_6_user_4793.png` is the newly supplied `01-4793.jpg`, bilinearly resized
from1536×709 to1170×540. The unmodified native6/8/10 inputs and independent
in-memory variant matrix are documented in `ticket_v014/README.md`.
`TicketReaderRegressionTest` is included in the normal test runner. Its severe
stress cases permit null, but never a different quantity; ordinary variants
require exact readings. VisionTest also exercises the service's separate
normalized-classification and native48/540-height HUD-band API and admission
consensus for all three supplied native screenshots.

Native training glyphs are independent of those reported screenshots:
`tools/source/ticket_hud_004.png`, `_043.png`, `_048.png` are unscaled2340×80
strips extracted at3,42,47 seconds from the original video. Digit boxes are
twice the original normalized coordinates in prepare_assets.py. They supply
an additional real raster per digit; the reported6 and8 files remain tests.
Runtime uses no network, font, OCR library, or training on the regression images.


## v0.1.6 input regression

`win_user_4803.png` is a bilinear1170×540 resize of the supplied1536×709
4803.jpg. Its recognized state isWIN and must preserve an alreadyarmedcombat
session. The image is heldout, never used as a recognition template. Coordinates
in CoreTest are compared with its visible goddess gauge and last block.
The timed runtime tests model the public Android input request lifecycle and
AOSP pointer ordering; they do not assert ondevice game handling.


## v0.1.7 empty result

See `result_empty_v017/README.md` for the supplied zero-ticket result screenshot,
its normalized/JPEG variants, and explicitly synthetic button-state controls.
The image is a regression input, not a screen-template training source.
ResultButtons runs only after the existing result-dialog context is recognized.

## v0.1.8 START delivery

See `team_start_v018/README.md` for the reported TEAM screenshot and Android-style
normalization variants. These remain held-out regression inputs. The existing
classifier and START target pass; no recognition templates or coordinates changed.
StartCompletionTest separately reproduces accepted-but-cancelled START requests
and verifies successful-completion handoff and automatic retry through the
timed Android boundary model, rather than claiming an on-device diagnosis.


`entry_empty_v110/actual.png` is the user's unmodified R1 diagnostic `game-record/slot-1.png`, recorded 2026-10-29 14:46:02 GMT+09:00. It visibly shows a disabled gray ENTRY button, the no-ticket warning, and `0/6`. Its SHA-256 and capture details are in `entry_empty_v110/provenance.json`. This retained regression is also the explicit source of the new `ENTRY_DISABLED` patches; it is not an independent held-out recognition sample. The new template additionally requires independent native-HUD `ZERO`, and the regression removes individual markers and supplies contradictory/unreadable HUDs as negatives. Original enabled ENTRY templates are unchanged. `tools/add_disabled_entry_asset.py` regenerates only this appended variant and synchronizes the app asset copies.
