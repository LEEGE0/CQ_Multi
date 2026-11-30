# Partially covered pane safety regression

Run `python3 tools/test_multi_occlusion.py` from the source root. It compiles the
production `PaneOcclusion` helper with small Android boundaries; JDK Area owns
exact integer Region union, intersection and difference operations.

The real-device upper window is 25258, application `(0,0)-(1080,1147)`, centered
content `(0,270)-(1080,877)`. Foreign window 8827 occupies
`(1033,516)-(1080,933)`: exactly 16,967 of 655,560 content pixels are covered.
Remaining content may be analyzed while every gesture whose conservative
one-pixel-inflated bounding envelope intersects the exact foreign Region is
refused. Full cover, including the union of several windows, blocks analysis.
No package or window type exception is part of this helper.

Tests cover exact clipping, holes and separated pieces, thin one-pixel covers,
move-only taps (including the origin), crossing paths and contours, defensive
copies, changed mask/content, null/unreadable regions and failed Region
operations. A path with nonfinite geometry is rejected even when the native
Skia bounds behavior returns `(0,0,0,0)`; a translated defensive path copy must
translate its bounds. No point sampling authorizes a path. A curved or bent
path can be conservatively refused when its enclosing rectangle crosses a
cover even though the actual curve avoids it.

The host separately owns fresh metadata, exact selected package plus window
ID, layer order, unreadable OS-region fallback, current own-panel rectangle,
source-image masking and age/generation checks. These tests do not claim to
exercise an Android device or those host integration boundaries.
