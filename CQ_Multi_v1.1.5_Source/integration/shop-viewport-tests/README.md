# Merchant viewport regression

Run `python3 integration/shop-viewport-tests/run.py` from the source directory.
`--unadapted` omits the production adapter and reproduces the original failure:
`real merchant must become SHOP; got RECOVERY`.

The runner executes the actual v1.0.5 APK's farm `Recognizer` and `Controller`,
converted from Dalvik by unmodified upstream Google Enjarify at commit
`f2db0563aa83885ce6e6acd5b7dc9a8a1a1e1987`. The 39 KB JAR contains all 13 original
farm classes, without Java reimplementations. It is included in `provenance/`.
The runner verifies its SHA-256 plus every current farm Smali and template against
the included extraction records before running. The original extraction compared
all method blocks against fresh APK disassembly; only field ordering differed
in `Observation.smali`. See the machine-readable provenance records.

Enjarify does not preserve Java inner-class metadata, so compilation uses the
existing signature-only stubs in a separate directory. That directory is absent
from the runtime classpath. Runtime class-source assertions identify the original
core JAR for both business classes, and `java -Xverify:all` validates execution.

The four real fixtures come from the v1.0.5 diagnostic `game-record`: slot 1 is
the merchant; slot 2 is arena entry. They are the canonical 1170×540 diagnostic
images resized to the host's 768×355 farm dimensions with Pillow bilinear and
nearest filters. Fixture hashes, canonical-input hashes and sampling details are
recorded in `provenance/fixture-provenance.json`. These filters are reproducible
robustness checks; they are not asserted to be bit-identical to Android Skia.

The real merchant reproduces RECOVERY before adaptation and SHOP after a 69-pixel
right translation, using every original recognition threshold unchanged. Original
rail and close actions remain in translated shop coordinates, with inverse
translation checked for both swipe endpoints and close. Both real arena fixtures
remain RECOVERY. Unrelated real goods yield no ticket/key products.

Synthetic tests are explicitly separate: production ticket/key icon templates are
pasted into the first card of a real merchant fixture to check the original
product matcher and product keys. Synthetic BUY observations then exercise the
original Controller through its public APIs: initial rail reset, product tap
cancellation, mismatched item rejection, matching price cancellation/retry, close,
and exactly one counter increment on return to SHOP. No real BUY screenshot was
available; these tests make no claim about live BUY recognition or device gesture
delivery. Spending, quantity and retry rules remain in the unchanged core.
