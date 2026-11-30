# Live-window identity discovery regression

Run `python3 tools/test_multi_identity.py` (32 assertions).

The production Android-free `WindowIdentityCache<T>` associates a discovered
package/root client with an uninterrupted `(window ID, type, outer bounds)` key.
It does not supply input freshness. Every input still needs the separate live
`WindowMetadataCache`, whose 1200ms request-start limit is unchanged.

Tests cover separate per-window discovery reservations, one unread root alongside
a completed peer, no repeat lookup for a known live window, bounds/type changes,
disappearance/reappearance, reconnect epoch rejection, delayed obsolete completion,
conservative unreadable roots, bounded retry cadence, rejected executor submission,
replacement job ownership, and physical in-flight reservations surviving a logical
key change or reconnect until the original work actually exits.

Before implementation the runner failed with `WindowIdentityCache production
contract is missing`. The source-derived host regression separately failed at
`fast live-window snapshot must not synchronously read any root` on v1.0.2.
The host now uses two root workers with a `SynchronousQueue`: no queued backlog,
at most one reservation per current window, and a blocked root cannot serialize
the other window behind it. A new live scan must still confirm the window before
its discovered identity can authorize input.

`invalidateWindow(id)` revokes only the changed window's logical mapping and job
publication rights. It retains any still-running physical discovery reservation;
repeated bounds/state events cannot fill both discovery workers with the same
blocked window ID. The source-derived host checks exercise state changes and
added/removed/bounds events; focus/active/layer-only events preserve known roots.
