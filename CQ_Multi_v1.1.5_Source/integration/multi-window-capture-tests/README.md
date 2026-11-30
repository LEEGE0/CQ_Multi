# Host window capture regression

Run `python tools/test_multi_window_capture.py`. Optional selectors `own-overlay`,
`root-bounds`, `start-intent`, `fast-snapshot`, `manual-clone`, and `peer-regions`
isolate behaviors. `event-revocation` checks geometry invalidation.

The runner extracts the current production `MultiService` window record/scan,
scanner, asynchronous identity discovery, foreground-cover policy, and own-overlay bounds fallback. It also extracts
`PopoService.bind`, `startRun`, and its run/visibility/capture/input predicates.
`GameWindowPolicy`, `PaneGeometry`, `WindowIdentityCache`, and `WindowRegionPolicy`
compile directly from production sources. Discovery runs through a deterministic
two-slot executor boundary; `settledScan` explicitly completes those jobs before
checking the existing crop and binding behaviors.
Only Android observations and unrelated controller/broker dependencies are doubled.
Generated harness/classes stay under `build/multi-window-capture-tests`.

The checks cover:

- A rootless own accessibility overlay identified by its known local window ID,
  despite bounds from before panel expansion. Foreign rootless overlays and
  non-overlay windows remain blockers, including a foreign overlay sharing the
  known own panel's bounds. Existing package/bounds fallbacks remain available
  when local window identity is unavailable.
- A lower window spanning y768..1536 whose application root stops at y1448.
  The discovered candidate and real bind use root bounds, yielding content
  y909..1307. Cover detection uses observed regions and conservatively falls back
  to outer window bounds. Empty root bounds
  fall back to outer bounds. A transient one-pixel root intersection must not
  abort the metadata scan.
- An explicitly started, bound pane retains its run intent while hidden, without
  capture/input eligibility, then resumes when visible. An unbound pane remains
  stopped.
- A live scan reads no roots. One window's discovery remains blocked while the
  other becomes a usable candidate; 100 subsequent fast scans reuse the known
  identity without another root query.
- First discovery keeps an arbitrary clone in manual choices until explicit
  approval. Approval never makes the clone part of automatic pairing.
- Full enclosing peer bounds with disjoint actual regions allow both games
  through layer flips. Real peer overlap, unavailable regions, and unknown
  foreign overlays remain conservative blockers.
- A state/bounds event revokes the affected cached client even when its outer
  bounds remain unchanged. The peer remains discoverable immediately; added,
  removed, and unknown-window events reject stale mappings, while pure
  focus/active/layer changes require no new root lookup. Every window event
  revokes live input authorization until a new fast scan; an earlier pending
  publication cannot restore the old authorization epoch.

The new `fast-snapshot` regression failed on the old synchronous root read before
the discovery split. The full current harness runs 157 assertions. These are
source-level Android-boundary regressions; they do not establish a particular
device's window observations or app-cloning behavior.
