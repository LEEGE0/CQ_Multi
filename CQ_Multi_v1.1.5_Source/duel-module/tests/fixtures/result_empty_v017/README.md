# Last-ticket result regression

`native_empty.jpg` is an unchanged copy of the user's attached
`1792895828311.jpeg` (1536×709). It visibly shows0/6, an enabled green
`마을 귀환` button on the left and disabled grey `결투 준비` on the right.
`empty.png` is its bilinear1170×540 normalization. `empty_q75.jpg` and
`empty_q90.jpg` are JPEG derivatives of that normalization.

These files are regression inputs, not image templates. ResultButtons uses
coarse color coverage only after the existing result-dialog recognizer passes.
EmptyResultTest also compares the independently held-out normal result_044,
whose left button is already green but whose right button is cyan. It erases
the HUD counter to prove that routing does not require exact ticket OCR.
Brightness, masked-button, and button-only negatives are synthetic test
variants, generated in memory; they are not additional real game captures.

A screen after the village-return click was not supplied. UNKNOWN therefore
cannot be treated as the village. The engine latches the return path, and only
recognized MAIN enters the reserved ticket-zero source. It never reopens the
duel menu while that latch remains active.
