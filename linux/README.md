# Student Life Assistant — Bab 4 (Responsive UI dan Navigation)

Running project Bab 4: dashboard responsif/adaptif, aplikasi multi-screen
(Tugas, Detail Tugas, Jadwal, Detail Jadwal, Profil), navigasi push/pop, dan
passing data lewat constructor.

## Cara menjalankan

```bash
flutter create .          # sekali saja, untuk membuat folder android/ios/web/windows
flutter pub get
flutter analyze
flutter test
flutter run -d chrome     # atau -d windows / emulator Android
```

> `flutter create .` tidak menimpa folder `lib/` dan `test/` yang sudah ada.

## Struktur

```
lib/
├─ main.dart
├─ data/sample_data.dart
├─ models/task_item.dart, schedule_item.dart
├─ screens/home_screen.dart, task_screen.dart, task_detail_screen.dart,
│          schedule_screen.dart, schedule_detail_screen.dart, profile_screen.dart
└─ widgets/feature_card.dart
```

Breakpoint: `700 px` (lihat `kWideBreakpoint` di `home_screen.dart`).
Di bawah 700 px dashboard memakai list vertikal, di atasnya grid 3 kolom,
dengan lebar konten maksimum 1100 px.
