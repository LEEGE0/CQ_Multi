# R1 runtime regression repair plan

> **For agentic workers:** Use systematic debugging, test-driven-development and verification-before-completion. Implementation is authorized by the user's continuing repair request.

**Goal:** Restore the missing disabled arena entry recognition, preserve running farm combat, and preserve actual input time while allowing simultaneous pane gestures.

**Architecture:** Retain the original farm core and existing bridge safety policies. Repair recognition at the adapter/vision boundary and physical callback timing at the shared gesture broker boundary. Use the supplied R1 frames as regression evidence.

**Tech stack:** Java 8 source, Android API 30+, Python/JDK17 offline regression launchers, generated Smali and signed APK.

**Spec:** R1 diagnostics at 2026-10-29 14:46:02 KST: left is disabled arena ENTRY with 0/6 tickets but UNKNOWN; right is running farm combat with generic RECOVERY close attempts; 90ms stationary inputs complete in 31–41ms.

## Global constraints

- Preserve package com.cq.popo.multi and existing signing certificate.
- Preserve original farm core bytecode, settings, gameplay coordinates and ticket admission guards.
- Reject ambiguous ticket evidence and stale/foreign window input.
- Deliver version 1.0.10, versionCode 10012, build 20261029-R2 with source and direct APK link.
- Tests must first reproduce the production failure; host tests do not establish full device success.

## Review focus

- Disabled entry is recognized only with independent arena and zero-ticket evidence; a generic gray button cannot authorize admission.
- Farm battle protection must not hide a real menu or dismissable pause dialog.
- Early stationary callbacks cannot shorten a logical hold or eliminate the peer join window.
- Stationary continuation with no generated events must not repeatedly cancel the source.
- Source stop, stale window, duplicate callback and canceled batch still revoke input promptly.

### Task 1: Arena entry

- [x] Add exact R1 left image and reproduce UNKNOWN while direct TicketReader proves ZERO.
- [x] Add minimal disabled-entry recognition in duel-module Vision with actual image and negative controls.
- [x] Verify bridge reaches existing zero-ticket return flow without ENTER; run arena/ticket/adapter regressions.

### Task 2: Farm battle

- [x] Replay R1 right image through original farm recognizer and characterize missing running-battle branch.
- [x] Add narrow positive battle evidence before generic RECOVERY handling in the multi adapter; retain original core.
- [x] Test actual frame, popup/blank/merchant/arena controls, masking and Controller behavior.

### Task 3: Physical input timing

- [x] Reproduce early stationary segment callback and no-event continuation at the Android boundary.
- [x] Preserve source elapsed time and valid continuation events without changing original contact counts or paths.
- [x] Verify late peer overlap, holds, swipes, repeats, stop, canceled/duplicate callbacks and contact-free tails.

### Task 4: Release

- [x] Independently review changes and run all canonical multi launchers.
- [x] Set metadata, regenerate production Smali, build and verify version/signature/source fingerprint.
- [x] Package manifest-verified source and save APK/source deliverables.
