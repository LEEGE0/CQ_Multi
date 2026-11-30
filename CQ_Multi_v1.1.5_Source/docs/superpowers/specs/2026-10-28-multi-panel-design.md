# Multi panel v1.0.7

Approved by the user through the drawing discussion and request to patch and bump the version.

- Both collapsed and expanded panels are 220dp wide; retain existing height, drag/persist/clamp and close semantics.
- Remove the English STOP header button from both states. Preserve expanded pane-specific controls.
- Expand/collapse button has a fixed 48dp width (twice former 24dp), close stays 24dp.
- Collapsed header contains drag grip, two equal flexible-width pane buttons, +, close.
- Pane 1 and pane 2 buttons share exactly the corresponding expanded run toggle. Each changes only its pane.
- Labels report current state: stopped `1 ■` / `2 ■`, running `1 ▶` / `2 ▶`, including mixed states. Expanded and collapsed controls refresh together.
- Preserve automation, buying, recognition, scheduling and diagnostics behavior.
- Release 1.0.7 / versionCode 10009 using the existing package and signer, deliver APK and matching reproducible source.
