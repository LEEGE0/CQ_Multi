# Exact window-region cover regression

Run `python3 tools/test_multi_regions.py` from the source root. The test uses
Python's standard library and the existing JDK only; JDK `java.awt.geom.Area`
provides the Android Region boundary, with integer rectangular shapes.

The production `WindowRegionPolicy` must preserve holes and disjoint pieces in
a reported nonempty OS touchable region. A full enclosing rectangle around two
pieces must not suspend content in the gap. A real one-pixel overlap must still
intersect. Missing, empty or unreadable regions fall back to the outer window
rectangle; absent fallback geometry blocks a nonempty target conservatively.

The harness checks nonmutation, failures reading/copying/intersecting a region,
and retained higher/lower-layer, selected-identity and own-overlay behavior in
the unchanged production `GameWindowPolicy`. No active/focus state is required.
Host collection of actual OS regions remains a separate integration boundary.

Run `python3 tools/test_multi_regions.py --legacy-rect` to deliberately reproduce
the old rectangular false cover. It must fail the region-hole assertion.
