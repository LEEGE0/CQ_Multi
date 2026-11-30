# v0.1.8 START regression image

The supplied 1536x709 screenshot `1792898412399.jpeg` shows the GOLD league
TEAM screen with a cyan Start button and the app loading-input overlay.
`team_android.png` normalizes it to 1170x540 with explicit center-sampled
bilinear filtering, approximating Android Bitmap.createScaledBitmap.
`team_q75_android.png` first re-encodes that source as JPEG75, then applies
the same normalization. The normalization is a simulation, not an Android
render or device run. Neither image is used to train screen templates.

Both already classify TEAM in v0.1.7. Visible native Start button interior
is approximately x1088..1254, y605..669; the existing randomized target
projects to x1154..1183, y628..651 and is retained.

The production input defect is separately reproduced in StartCompletionTest:
accepting a START request is insufficient to authorize combat if delivery
is later cancelled or times out. This image alone cannot prove cancellation
happened on the device.
