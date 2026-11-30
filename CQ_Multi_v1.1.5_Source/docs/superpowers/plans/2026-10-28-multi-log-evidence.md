# Multi1.0.5 device-evidence fixes

User authorized diagnosing persistent split-pane stalls from CQ_Multi_v1.0.4_Diagnostics.zip and retaining the panel position.

Measured device:1080x2340. Upper root/task0,0,1080,1147; lower1170..2340. Visible system bars top112,bottom135. Exact upper blocker system8827 region1033,516,1080,933. Only lower captured; its canonical footer was displaced by67 native pixels and farm UNKNOWN with quiz=false, image age77ms.

- Restore/persist service-level panel x/y on drag release; initialize collapsed148dp before restoring to preserve right edge positions.
- Clip intersected task/root to visible display status/nav/cutout insets before centering16:9; preserve existing inset roots and use no hardcoded device dimensions.
- Preserve strict unobscured diagnostics and add exact immutable foreign-cover masks. Capture partially visible content, reject fully covered content. Mask native pixels before every recognition path, and reject all gestures whose conservative envelope intersects a fresh cover region.
- Invalidate pane generation and recognition on effective mask changes; require fresh unchanged mask on every frame, preventing stale and ABA evidence.
- Reproduce actual logs in source-derived host tests; verify native pixel masking, display insets boundary, stale identity/metadata and mask changes.
- Compile, existing full suite, independent review, signature and isolated-source rebuild; do not claim physical-phone success before retest.
