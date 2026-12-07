# Evidence Bab 5

Milestone: Stateful & Persistent App.

## Fitur yang ditambahkan

1. Preferensi Belajar: target harian (int) dan pengingat (bool).
2. Screen preferensi dengan slider, switch, tombol simpan, dan tombol reset.
3. Penyimpanan lokal lewat shared_preferences (API `SharedPreferencesAsync`).
4. Halaman Jawaban Bab 5 di Home.

## Pemetaan evidence

| Evidence | Bukti |
|---|---|
| E5-1 Reactive UI | `docs/bab5-prefs-changed.png` (nilai berubah tanpa menyimpan) |
| E5-2 Async UX | `docs/bab5-prefs-saved.png` (SnackBar "Preferensi tersimpan"), loading saat baca awal |
| E5-3 Persistence | `docs/bab5-prefs-saved.png` (135 menit, pengingat aktif) lalu `docs/bab5-prefs-after-restart.png` (nilai sama setelah aplikasi ditutup penuh dan dibuka lagi) |
| E5-4 Code structure | `lib/models/user_preferences.dart`, `lib/data/local_preferences_repository.dart`, `lib/screens/preferences_screen.dart` |
| E5-5 Regression | `docs/bab5-home.png`, navigasi Tugas/Jadwal/Profil/Jawaban Bab 4 tetap jalan |
| E5-6 Git evidence | Perubahan terarah pada `lib/` dan `test/` |

Reset default: `docs/bab5-prefs-reset.png` (kembali ke 30 menit, pengingat nonaktif).

## Screenshot

| File | Isi |
|---|---|
| `bab5-home.png` | Dashboard compact dengan kartu Bab 5 |
| `bab5-home-scrolled.png` | Kartu Preferensi Belajar, Jawaban Bab 4, Jawaban Bab 5 |
| `bab5-prefs-default.png` | Preferensi kondisi awal (30 menit, pengingat mati) |
| `bab5-prefs-changed.png` | Setelah slider dan switch diubah (135 menit, pengingat aktif) |
| `bab5-prefs-saved.png` | Setelah Simpan Preferensi, SnackBar tampil |
| `bab5-prefs-after-restart.png` | Setelah aplikasi ditutup total dan dibuka lagi, nilai tetap 135 menit |
| `bab5-prefs-reset.png` | Setelah Reset ke Default |
| `bab5-answers.png` | Halaman Jawaban Bab 5 |

## Verifikasi

- `flutter analyze`: `No issues found!`
- `flutter test`: 11 test lulus, termasuk reactive UI, persistence, reset, dan error recovery.
- `flutter build apk --debug`: berhasil.
- Aplikasi terpasang dan berjalan pada emulator Android 16 (API 36), lebar logis 411 px.
