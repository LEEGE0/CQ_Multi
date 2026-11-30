# CQ Multi 1.1.2 reliability update

The user authorized improving the diagnosed right-pane shop scrolling and eastern challenge-card selection, increasing the version and delivering an APK. Existing purchases, counters, timer waiting, stages, quiz, duel and simultaneous-input rules must remain intact.

The prior diagnostic records S1 and shows 35 search swipes despite the visible eastern card. The shop malfunction is directly reported by the user; its earlier frames were evicted by gesture logging. Original-core replay proves that unchanged shop observations can yield four swipes followed by close. This establishes a false-completion path, not the precise cause of the physical right-pane drag failing.

Use a dedicated per-pane shop movement guard integrated into the existing guarded farm pipeline. Recover missed drags using fresh observations and safer rail probes before accepting scan completion. Preserve valid reset, observed-motion true boundaries, purchase-dialog and cancellation behavior. A never-moved short/empty catalog is observationally indistinguishable from a missed drag without independent endpoint evidence: retain the open shop and automatically recheck with bounded cadence, without pausing the pane or fabricating movement. Keep the original compiled core unchanged. The implementation must explicitly test the distinction between an unmoving rail and a completed scan.

For eastern card text, use bounded fitting of the existing template strokes rather than reducing global recognition thresholds. Keep the original card identity, popup priority and stage settings. Retain the real diagnostic and clearly label synthetic resampling controls and negatives.

Preserve meaningful shop actions in bounded per-pane diagnostic history so later rapid gesture logging cannot evict the entire preceding shop sequence. Record recognition/dispatch/verification evidence without changing gameplay timing or freshness limits.

Version: 1.1.2; code: 10102; build: 20261112-R1. Package and signing certificate remain unchanged. Deliver a directly downloadable APK and source ZIP. The physical device remains unavailable; distinguish screenshot/host evidence from live success.

Alternatives considered: globally reducing recognition thresholds risks unrelated false taps; trusting callback completion alone leaves the observed completion weakness; changing global geometry/input timing lacks evidence and risks duel and simultaneous input. The scoped adapters and retained evidence are the chosen engineering approach under the user's fix authorization.
