# Partial repeat-count drag regression

Run `python3 tools/test_multi_delegate_count.py` from the source root.
The runtime uses the hash-verified original APK farm JAR. Signature stubs are
compiled separately and excluded from the runtime classpath. Source core Smali
hashes are also checked; the helper never changes those classes or immutable
action fields.

Synthetic observations reproduce the original one-shot failure: after a refused
or cancelled repeat-count swipe, the same unverified DELEGATE observation emits
START. The wrapper retries that managed input until one matching drag completes,
then allows START even without `maxOn`. Maximum count is not required.

Cases cover 100 cancelled retries, immutable swipe timing/coordinates, completion
identity and resets, independent instances, original checkbox order, already-max
behavior, other screens, stopped controllers, missing/nonfinite coordinates, and
paths entering the canonical padding or leaving the visible game. These are
business/input lifecycle tests, not evidence of actual slider movement in-game.
