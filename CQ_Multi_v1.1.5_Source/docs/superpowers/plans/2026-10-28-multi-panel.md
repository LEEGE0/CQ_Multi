# Multi Panel Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans for this concise change.

**Goal:** Ship the agreed compact pane controls in v1.0.7.
**Architecture:** Reuse one pane-specific toggle from both UI states; render each pane running flag directly. Keep Android view construction and position persistence in MultiService.
**Tech Stack:** Java, Android API35, existing Python/JDK/Smali build and signing.
**Spec:** docs/superpowers/specs/2026-10-28-multi-panel-design.md

## Global Constraints

220dp panel width, 48dp expand/collapse, 24dp close; independent pane state; no automation changes; original signer.

## Review Focus

- Mixed pane states and independent toggles through both UI states.
- Reopening/closing and detached controls.
- Narrow screens, restored position, both states same width.
- A physical press toggles once.
- Large UI must retain pane-specific controls and no STOP header.

### Task 1: Panel controls

Files: integration/java/com/cq/popo/MultiService.java, tools/test_multi_panel.py, tools/test_multi_panel_controls.py.
Consumes: PopoService.running/startRun/stopRun; produces shared togglePane(int).

- [x] Add executable regression using production panel methods; observe missing behavior fails on v1.0.6.
- [x] Add two compact run buttons; shared togglePane(int); fixed 48dp expand/collapse; remove STOP; same 220dp in creation/toggle/clamp; clear new view references on close.
- [x] Run panel tests covering all four pane state combinations, individual transitions, view modes, close and position restore.

### Task 2: Release

Files: build.py, app/apktool.yml, integration/java/com/cq/popo/MultiActivity.java, README_KO.md, docs/multi/verification.json, MANIFEST.sha256.

- [x] Bump version to 1.0.7 / 10009 and update current help/diagnostics version.
- [x] Run complete build.py --tests-only and API35 compile, independent source review, ABI and signature/package checks.
- [x] Package matching source ZIP excluding top-level dist/build but preserving quiz-module/dist. Verify source manifest and clean executable payload rebuild.
- [x] Save deliverables and provide direct APK link.
