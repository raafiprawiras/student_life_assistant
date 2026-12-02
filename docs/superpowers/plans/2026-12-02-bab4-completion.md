# Bab 4 Completion Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Complete Student Life Assistant Bab 4 app flow, add Bab 4 answers in emulator, and prepare evidence documentation.

**Architecture:** Keep existing models, sample data, screens, and responsive dashboard. Add one static answer screen and route it from Home. Change app entry point from the old Bab 3 profile demo to HomeScreen.

**Tech Stack:** Flutter, Dart, Material 3, existing project dependencies only.

**Spec:** `docs/superpowers/specs/2026-12-02-bab4-completion-design.md` (grounded in `bab4.md`)

## Global Constraints

- Preserve Tugas, Jadwal, Profil, and static local data.
- Use available space for responsive decisions.
- Keep navigation based on `Navigator` and `MaterialPageRoute`.
- Keep Bab 5 state management, async, persistence, and API work out of scope.
- Verify with `flutter analyze`, `flutter test`, and emulator run.

## Review Focus

- App startup must show HomeScreen, not the old profile demo.
- Compact dashboard must remain scrollable and readable.
- Wide dashboard must use three columns without unbounded content width.
- Task and schedule details must display the tapped object.
- Answer screen must remain readable on narrow windows.

### Task 1: Connect Bab 4 app entry

**Files:** Modify `lib/main.dart`; Test `test/widget_test.dart`.

- [ ] Repair stale test setup: current tests call nonexistent `StudentLifeApp`; use existing app entry API.
- [ ] Run `flutter test test/widget_test.dart` and confirm expected startup assertion fails.
- [ ] Replace old profile demo entry with `MaterialApp(home: const HomeScreen())`.
- [ ] Run widget test and full `flutter test`.

### Task 2: Add Bab 4 answer screen and route

**Files:** Create `lib/screens/bab4_answers_screen.dart`; Modify `lib/screens/home_screen.dart`; Test `test/widget_test.dart`.

- [ ] Add failing test for opening `Jawaban Bab 4` and seeing responsive/adaptive answer text.
- [ ] Run test and confirm failure.
- [ ] Add static answer screen covering checks, analysis, and practical evidence.
- [ ] Add an answer card on Home using existing navigation pattern.
- [ ] Run widget tests and analyzer.

### Task 3: Evidence documentation and emulator verification

**Files:** Create `docs/bab4-evidence.md`.

- [ ] Document screen flow, breakpoint `700`, compact/wide test conditions, and screenshot checklist.
- [ ] Run `flutter analyze`, `flutter test`, and `flutter devices`.
- [ ] Launch available emulator and capture Home compact, Home wide, Task detail, Schedule detail, Profile, and answer screen screenshots.
- [ ] Record actual emulator/device and test results in evidence document.
