# Window metadata cache checks

`python3 tools/test_multi_metadata.py` compiles the production Android-free `WindowMetadataCache<T>` and runs **1019 assertions**.

The first test run, before production code was created, failed with `WindowMetadataCache public production contract is missing`. The production implementation then passed. The small reflective test adapter allows that initial red run to assert an absent implementation rather than fail Java compilation; all subsequent reads/writes invoke the real production methods.

Checks cover 1000 cached reads without another fake metadata query, inclusive 1200ms freshness, stale/future/zero/negative stamps, immediate invalidation, old worker rejection, new epoch publication, and a deterministic concurrent invalidation/late-publish interleaving. The cache holds immutable-or-worker-owned metadata supplied by its caller; it makes no Android/Binder queries itself.
