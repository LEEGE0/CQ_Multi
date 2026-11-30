# Running farm battle recognition

Run `python3 tools/test_multi_farm_battle.py`. The actual original APK farm
`Recognizer` and `Controller` execute from the hash-verified core JAR. Original
Smali and template hashes are verified too. The two exact retained canonical
images and source-report hash are recorded in `fixtures/provenance.json`.

The supplied R1 right frame visibly contains Auto, the running repeat counter,
pause bars and eight skill blocks. The original farm recognizer reports UNKNOWN
for this frame under both bilinear and nearest farm resizing. Its sole COMBAT
branch recognizes the separate `stopped` message; it has no running-battle HUD
branch. A later broad generic close-template search can instead classify battle
effects as RECOVERY. The retained frame is UNKNOWN, so its pixels alone do not
reproduce the earlier animated RECOVERY frames from the diagnostic trace.

`FarmBattleAdapter` supplements only UNKNOWN/RECOVERY with simultaneous positive
pause, Auto and skill-tray evidence. The canonical rectangles used for this
evidence are recorded with the fixture. On the real bilinear farm frame, the
orange pause occupies about 54% of its box, the two white bars about 35% and 65%,
and green Auto about 51%. Actual arena and merchant negatives lack the required
conjunction. No text counter value, history or UNKNOWN memory is used.

The effective COMBAT observation carries no stopped flag. The actual original
Controller returns NONE and waits. Known screens, including the original
stopped COMBAT, remain the same objects. A real gold X at the recovery close
point has foreground color and diagonal/background contrast priority even when
battle HUD remains visible behind a popup. This prevents the HUD supplement
from swallowing a genuine recovery close.

Tests distinguish exact real inputs from synthetic controls: gold-X popup
positions, .9/1/1.1 scales, full/80%/55% brightness, masked critical HUD regions,
flat backgrounds and a literal stopped marker. The original recognizer also
detects the full-size pasted X in the independent popup controls. Source and
compiled-class fingerprints are written to `build/farm-battle-tests/compiled-inputs.json`.

`python3 tools/test_multi_farm_host.py` additionally executes the production
`PopoService.inspect` and `frameReady` wiring on three fresh real battle frames.
It verifies honest raw UNKNOWN diagnostics, effective COMBAT, the original wait
status, no pending recovery action, no broker input and unchanged purchase/duel
settings. Host replay is not fresh on-device behavior proof.
