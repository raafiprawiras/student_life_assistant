# Bab 4 Completion Design

## Intent
Complete existing Flutter Bab 4 project so student can demonstrate its screens and read exercise answers in emulator.

## Goals
- Start app at responsive HomeScreen.
- Preserve existing task, schedule, profile, and detail navigation.
- Show answers to Bab 4 understanding and analysis questions inside app.
- Record real verification and screenshot evidence.

## Non-goals
- Add state management, async loading, persistence, or network APIs.
- Replace current data or restructure existing screen architecture.

## Constraints
Use existing Flutter project and dependencies. Keep local sample data static. Use existing `Navigator` and responsive breakpoint.

## Approaches
1. Fix only startup: too small; does not deliver answer display or evidence.
2. Complete app flow, add answer screen, and document/run evidence: selected; meets request using existing structure.
3. Rebuild all screens and visual system: unnecessary; existing Bab 4 screens already implement required behavior.

## Design
Change `lib/main.dart` to use `HomeScreen`. Add a static `Bab4AnswersScreen`, reachable from Home, with concise Indonesian answers for sections 4.20.1 and 4.20.2. Keep existing screens and data untouched unless verification finds a defect. Add widget coverage and evidence notes. Capture screenshots only from actual emulator or available Flutter target; do not claim unavailable emulator evidence.

## Remaining calls
Select available device from `flutter devices`. Record limitations when emulator is unavailable.
