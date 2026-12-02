# Evidence Bab 4

## Screen flow

- Home - Tugas - Detail Tugas
- Home - Jadwal - Detail Jadwal
- Home - Profil
- Home - Jawaban Bab 4

## Responsive test

- Breakpoint: `700 px`.
- Compact test: `400 px`; cards use vertical list.
- Wide test: `1200 px`; cards use grid layout and content max width `1100 px`.
- Layout decision uses `LayoutBuilder` constraints and `MediaQuery.sizeOf` window width.

## Navigation and passing data

- `Navigator.push` opens each feature screen with `MaterialPageRoute`.
- Task and schedule list screens pass selected model object through detail-screen constructors.
- `Navigator.pop` returns to previous route.

## Screenshot evidence

- `bab4-home-compact.png` — emulator, 411 px logical width, compact list.
- `bab4-home-wide.png` — emulator, resized to wide test dimensions.
- `bab4-task-list.png` — task list.
- `bab4-task-detail.png` — task detail.
- `bab4-schedule-list.png` — schedule list.
- `bab4-schedule-detail.png` — schedule detail.
- `bab4-answers.png` — answer screen.

Profile screen code and navigation exist; separate profile screenshot was not captured.

## Verification

- `flutter analyze`: passed, no issues.
- `flutter test`: passed, 7 tests.
- `flutter devices`: Android emulator `emulator-5554`, Android 16 API 36 available.
- `flutter run -d emulator-5554 --debug`: APK built and installed successfully.
- `flutter analyze` and `flutter test` rerun after screenshot capture: passed.

## Screenshot capture

Screenshot files live beside this document.
