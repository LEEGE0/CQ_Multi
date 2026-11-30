# CQ Multi 1.1.5 release verification

Version **1.1.5**, code **10105**, Build **20261113-R3**, original package and certificate.

## Observed failure and specific correction

The supplied1.1.4/R2 diagnostic shows5 eastern-card selections and5 RECOVERY-close decisions over20.583seconds. Four closes physically complete; the last is pending at capture. The correct eastern stage screen is rejected. Left reaches battle AutoON/NEXTWAVE; UNKNOWN/NONE there alone does not establish a failure. No retained shop execution evidence exists in this report.

On the exact new right image, original recognition returns RECOVERY/top-rightX670,20. All3stage labels match and align (.8362/.8502/.9304), and prepare_on matches (.97537). Only fixed-size east_stage_title misses the unchanged .84 threshold: best .817196, foreground .846369/background .773438. Original1.1.1 rejects the same new photo; this is an unhandled resampling variation in the stage addition, not a new shop rollback change. The prior screenshot controls did not cover it.

The existing bounded label-fitting fallback is enabled for east_stage_title as well as east_region_card. Existing fixed matching and card behavior are preserved, .84 acceptance stays unchanged, and fitted candidates retain foreground/background plus full-glyph checks. Three aligned stage names, prepare, and body-popup precedence remain required. No title-only authorization, scene fallback, lowered threshold or new input policy is added.

## Verification and limits

The exact supplied image is a hash-verified regression fixture with explicit derived scaling controls. It fails before the correction and passes afterward. Original core actions cover saved choices4/5/6. Title-specific missing/partial/altered evidence, rows, foreign regions, body popup, originalIDs1–3 and prior carousel controls remain tested. A separate original-core production-host replay exercises inspect/frameReady/PendingFarm on both panes for all3saved choices, expecting prepare/stage2/stage3 respectively; RED and GREEN logs are retained. Android capture/transport is doubled, so this does not prove physical phone input or live full-cycle completion.

A newly explored nearest-neighbor counterfactual still misses the first row because of separate pre-existing row aliasing. Production requests filtered resizing (true); this new counterfactual is recorded as a limitation rather than a required positive. All existing nearest controls remain required. Row matching was not broadened. Earlier exploratory logs retain that failed counterfactual; the final stage suite is395assertions.

All 35 canonical launchers completed. Initial failures: []. Logs are retained in summary.json. Any separate cache timing pair retains original thresholds.

Independent audit checks actual signed APK identity/certificate, DEX linkage, original50assets/13core, and exact shop runtime byte equality with1.1.4. PopoService, all Shop owners, TownMerchant, duel/quiz source modules, broker, geometry and existing purchase/scroll/close/timer policies remain unchanged. Source scope and every ZIP manifest hash are verified. No installation was performed.

APK SHA-256: `06f9d5b731afb8f4863700827194643344951f9fb552e6bf0aa19e676e72b206`.
