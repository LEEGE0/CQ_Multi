# Quiz lighting regressions

`python3 run.py --module /absolute/path/to/quiz-module --host-src /absolute/path/to/host-src`

The runner compiles product Java 8 sources and the actual unchanged FishingQuizAdapter. It checks three real screenshots and derived capture, brightness, one-pixel shift and mirrored-upper-portrait cases. Fixture expected ranks are visual correspondences rather than game-result-confirmed labels. Derived cases do not establish independent game accuracy.

Capture variants also combine the actual1280-pixel capture size with brightness factors0.9and1.1, guarding against a correction that works only at the original screenshot resolution.

No Fishing implementation is modified. The confidence thresholds remain score>=0.58 and margin>=0.10. Positive cases also traverse the existing confidence gate, fresh-frame confirmation, inverse button mapping, current-request guard and completion acknowledgement. Negative cases remove target/upper portraits or duplicate an upper hero.
