These are exact archived pre-fix Smali files from CQ Popo v2.1.1, captured before
adding town gesture delivery recovery. They are test evidence and are never
packaged into the APK.

`python tools/reproduce_town_stall.py` intentionally fails. It executes the
original `PopoService.gesture`, `PopoService$3` completion/cancellation methods,
`PopoService.schedule` and `Controller.onActionCancelled` instructions. Android
platform objects, foreground lookup and unrelated bridge/status calls are
boundary doubles. A deterministic Handler runs scheduled capture tasks.

The controls demonstrate that completed, cancelled and rejected swipes recover
in both directions, including the original Controller's scan-counter rollback.
An accepted swipe with no GestureResultCallback leaves zero scheduled tasks and
zero fresh captures after 60 simulated seconds. This proves the code-level
liveness hole; it does not prove how frequently an Android device loses that
callback. No connected-device run was available.

`python tools/reproduce_town_stall.py --expect-stall` verifies the same known
failure without a deliberate nonzero exit. The fixed Java helper has separate
runtime regressions; these archived files must remain unchanged to preserve the
before/after evidence.
