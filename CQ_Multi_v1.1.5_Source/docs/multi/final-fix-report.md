# Final review fixes

Scope: the two Important findings in `final-review.md`, plus the obsolete own-activity class name. Changes are against pre-fix checkpoint `eaa28fa544dbe8c326d66d133d907b0900a30f3c`.

## Visible clone selection

Extracted the production PackageManager boundary into `VisibleApplicationPolicy`, called directly by `MultiService.manualApplication`. The caller still supplies only an already observed APPLICATION root package. Package exclusions still reject own/system/launcher identities; available FLAG_SYSTEM and FLAG_UPDATED_SYSTEM_APP metadata reject system applications. A NameNotFoundException now leaves that visible identity available for explicit manual selection, because Android package-visibility filtering can hide its metadata.

Automatic binding still uses only the exact known CQ package. An unknown visible package requires explicit approval and exact package plus window-ID binding. No QUERY_ALL_PACKAGES permission or broad enumeration was added.

RED command, before changing the extracted original boundary's behavior:

```
python tools/test_multi_visible_packages.py
```

It failed at the behavioral assertion that a visible unknown APPLICATION remains selectable when PackageManager throws NameNotFoundException.

GREEN: the same command passes **13 assertions**, including the actual production boundary call, unavailable metadata, both system flags, known-package system metadata, excluded identities, explicit approval and unknown-package non-autobinding.

## Capture-time overlay evidence

The host now passes `FrameRequest.controls` into the new duel capture overload. Each DuelSnapshot owns a defensive copy of those canonical capture-time bounds and returns copies through `overlayBounds()`. Existing constructors/capture overloads remain and default to empty bounds.

Duel refreshSecurity now reads the facade's canonicalOverlay instead of the null legacy panel view. A START attempt uses its source snapshot's overlay. A transition comparison excludes the source snapshot's panel, the latest snapshot's panel and the current live canonical panel. Geometry recovery also establishes its new baseline with that snapshot's bounds. Signature thresholds, paid admission, START actual acceptance, ticket behavior and business flow were not changed. The own-activity event check now names MultiActivity.

RED command with the new regression and a facade whose legacy access$2 returns null, matching production:

```
python tools/test_multi_adapters.py
```

It failed at: `accepted START plus only panel expansion over unchanged TEAM must not arm A/B`.

GREEN: the complete adapter runner passes **1490 assertions**, including:

- **30** new production bridge/input/FrameSignature assertions. Only panel pixels change over the same TEAM fixture after actual START acceptance; expansion, source-panel movement before delivery, and latest-panel movement before delivery all leave A/B idle. Broad game-pixel changes outside the masks then arm A/B from an UNKNOWN observation, without LOADING/BATTLE recognition. The real capture overload and defensive-copy behavior are checked.
- **681** retained duel bridge behavior assertions, covering paid START, acceptance/callback loss, unchanged TEAM, geometry recovery, results, continuous tickets and zero-ticket return.
- **68** retained quiz-host delivery assertions, plus all existing adapter and TouchController suites.

Two separately compiled behavioral mutants also fail at their intended assertions: replacing source-snapshot overlay evidence with the live panel fails the source-before-delivery case; replacing latest-snapshot evidence with only the live panel fails the latest-before-delivery case. Mutants were kept only under ignored build output.

## Additional checks and boundary

- `python tools/test_multi_host.py`: **38 checks** pass.
- All production Java, duel Java and compile-only core stubs compiled against Android35 with Java8 target: **exit0**, only deprecation notes.
- `git diff --check`: **exit0**.
- No farm-core Smali changes, generated-Smali regeneration, APK build/sign, commit or external artifact save was performed in this fix wave. Root owns final regeneration/build/sign and delivery.
- No physical device/emulator validation was available.
