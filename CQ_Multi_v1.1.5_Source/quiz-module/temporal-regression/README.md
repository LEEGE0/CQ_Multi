# Quiz temporal regressions

Run `python3 run.py`. To verify a previous module with the same tests, use
`python3 run.py --module /absolute/path/to/quiz-module --host-src /absolute/path/to/host-src`.
`--controls` isolates safety and recovery checks; `--regressions` isolates the
continuous-frame starvation reproduction. Build output stays under this folder.

The tests compile the actual QuizEvidence, QuizGate, FishingQuizAdapter and
QuizIntegration Java8 sources. Synthetic immutable observations isolate timing
from portrait recognition and desktop CPU speed. They are not Android device or
game-accuracy tests.

Stable medium-confidence rank2 observations (score0.65, next0.20) must answer at
33/50/66/79/80/100/300ms cadence once at least80ms separates two consistent frames.
At33ms cadence the old implementation overwrote its evidence timestamp on every
frame and never reached80ms, so both adapter and standalone integration failed.

Safety controls cover one-frame waiting, immediate strong answers, ambiguous and
weak scores, missing rank/hash, conflicting rank, >10 changed hash bits, >5px
center changes, early conflicts,1500ms expiry, duplicate/out-of-order timestamps,
stale/future/inactive frames, the standalone600ms input guard and repeated9s
replays without guessed answers. Early incompatible frames must reset evidence.
The patch retains all existing score, identity, freshness and recovery limits.
