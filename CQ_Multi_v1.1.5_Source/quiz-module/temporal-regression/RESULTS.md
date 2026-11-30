# Temporal confidence fix verification

The previous implementation updated its candidate timestamp after every accepted
medium-strength observation, including observations less than80ms apart. With
timestamps1000,1033,1066,1099,..., each comparison saw33ms instead of time since the
first qualifying frame. It continually restarted a one-frame streak. Desktop
tests using100/180/300ms observation spacing did not exercise this failure.

The local fix retains the qualifying anchor when an observation agrees with its
rank, nonzero target hash, at-most10 changed hash bits and at-most5px center drift,
but less than80ms has elapsed. It returns pending until80ms separation is met.
Incompatible observations still immediately replace the anchor; weak, ambiguous,
missing and result observations retain the existing reset behavior. The1500ms
expiry, score0.58/margin0.10, strong0.84/margin0.16 thresholds and host code are
unchanged.

Product file changed: `integration-example/src/main/java/example/quiz/QuizEvidence.java`.
SHA256: `7ab60319aaa25a6f3b6f0f14931acc4bda3b1668019170856a1f54b2b77dd0d2`.

Validation against previous0.1.18 sources:64 checks,7 failures, all expected
continuous-stream failures. Safety controls passed. Validation against the fixed
source:65 checks,0 failures. The extra successful-path check validates the adapter's
chosen rank after it emits an answer; that branch was absent in the failing run.

Existing module verification (`python3 ../build.py`) passed301 existing checks and
360 lighting-regression checks (27 positive cases). The unchanged host adapter's
suite passed48 checks. The compiler reports its existing unchecked-operation note
for QuizVision. Full outputs are included under `logs/`.

These tests use production Java on desktop and synthetic observation timing.
They prove the cadence bug and its correction; they do not establish actual
Android frame timing, on-device matching speed, or game-result-confirmed accuracy.
Hash/center changes beyond the existing guards continue to reject medium answers.
