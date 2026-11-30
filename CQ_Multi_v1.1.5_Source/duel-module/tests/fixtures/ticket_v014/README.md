# Ticket v0.1.4 regression inputs

These are unchanged copies of the user's supplied 1536 × 709 JPEG files:

| Fixture | Attached source | Visible ticket count |
| --- | --- | --- |
| native_6.jpg | 01-4793.jpg | 6/6, centered battle HUD behind the entry popup |
| native_8.jpg | 01-4767.jpg | 8/6, right aligned lobby HUD |
| native_10.jpg | 03-4751.jpg | 10/6, right aligned lobby HUD |

`TicketReaderRegressionTest.java` reads these native images through the public
TicketReader API. It generates deterministic bilinear resize, JPEG, brightness,
and blur variants in memory. It also moves the complete ticket panel between
both observed positions, and crops the centered 16:9 viewport as a distinct
aspect-ratio check. Ordinary cases require the exact count; degraded stress
cases may return null, but may never return a different number.

Number-sequence and zero/one boundary fixtures are explicitly synthetic. The
Java test copies each entire genuine game glyph from the existing documented
synthetic_entry_0..8 screenshots and the held-out real entry_9_045 screenshot.
It uses neither a system font nor the binary OCR templates to draw digits.
Clipped glyph, missing-context, blank-numerator and garbage cases are rejection
checks, not evidence of a supported damaged layout.
