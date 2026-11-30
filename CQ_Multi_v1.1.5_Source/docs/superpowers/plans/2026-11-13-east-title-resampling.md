# Eastern stage title resampling correction

**Goal:** recognize the supplied valid eastern stage screenshot without closing it, preserving all other game flows.

**Evidence:** actual1.1.4 Build20261113-R2 right screenshot rawRECOVERY, topX670/20. Stage rows match .8362/.8502/.9304 aligned; prepare_on .97537. Fixed title best .817196 below unchanged .84 threshold. Original1.1.1 adapter also rejects the same new photo. Existing bounded label fit on the title obtains .952264 with foreground/background and all-glyph evidence. Report has5close decisions/4completed, not6completed loops; left reachesbattleAutoON/NEXTWAVE. No shop execution evidence exists in this retained report.

**Architecture:** apply the existing bounded fitting fallback to east_stage_title, keeping existing card behavior and fixed label paths. Preserve .84 acceptance and bounded dimensions/phase, title ROI, full-glyph/foreground/background gates, all3alignedrow names, prepare and body-popup precedence. Do not add a title-only fallback or weaken input protections.

- [x] Add hash-verified actual-photo fixture/derivatives; reproduce rejection before fix; test original-core targets4/5/6 and production host path.
- [x] Enable existing bounded fit for title; verify old card/stage, partialtitle, missingrow, foreignregion, bodypopup and oldIDs1–3 controls.
- [x] Compile and retain only ChallengeStageAdapter +3version-metadata owners in generated Smali changes. PopoService, shop, assets, core, quiz/duel and geometry/broker remain byte-identical.
- [x] Run canonical35checks; independently review actual signed APK identity1.1.5/code10105/Build20261113-R3, signer and linkage.
- [x] Verify source archive CRC/allmanifesthashes, retain priorfiles, save APK andsource and return direct filenames. No livephoneverification claim.
