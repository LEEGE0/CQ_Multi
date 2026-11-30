# Multi 1.0.4 compact panel and device evidence

Goal: remove the overlay Settings row requested by the user and collect the missing device evidence for the persistent pane failures.

The supplied screenshot shows the upper waiting status and lower generic unknown-screen action. It does not supply runtime window/root/region geometry. Prior synthetic regressions do not establish the device cause. Do not change recognition thresholds, freshness limits, package binding, or gesture policies based on inferred device metadata.

- [x] Remove only the bottom Settings row; preserve settings in MultiActivity.
- [x] Add a bounded in-memory diagnostic trace (no network) and immutable latest analyzed frame per slot; test boundedness, copying, concurrency, and exported ZIP contents.
- [x] Record window metadata, root results, cover decisions, events, scan publication, screenshot crop, recognition and action outcomes. Keep expensive PNG encoding off capture/recognition and main paths.
- [x] Add one Save diagnostics button in MultiActivity using ACTION_CREATE_DOCUMENT, with background ZIP creation and visible failure feedback. Preserve evidence before the document picker changes windows.
- [x] Reproduce any independently confirmed production defect before changing its behavior. If no device cause is established, label deliverable as diagnostic, not a verified runtime fix.
- [x] Compile API35; run existing project regressions plus diagnostic tests; independently review; verify signature, package/version, unchanged business assets/core, and clean ZIP rebuild.

Review focus: bounded memory during repeated retries; no diagnostic latency consuming screenshot age; export while a new frame arrives; failed/cancelled save; preservation of no-input behavior for hidden or covered panes.
