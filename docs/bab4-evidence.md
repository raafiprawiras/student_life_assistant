# Evidence Bab 4

## Screen flow

- Home - Tugas - Detail Tugas
- Home - Jadwal - Detail Jadwal
- Home - Profil
- Home - Jawaban Bab 4

## Responsive test

- Breakpoint: `700 px`.
- Compact condition: lebar logis sekitar 411 px, kartu memakai `ListView` vertikal.
- Wide condition: lebar logis 800 px, kartu memakai `GridView` tiga kolom.
- Batas lebar konten: `1100 px` melalui `ConstrainedBox`.
- Keputusan layout memakai `LayoutBuilder` (constraints lokal) dan `MediaQuery.sizeOf` (lebar window).
- Keputusan breakpoint: di bawah 700 px tiga kartu berdampingan membuat teks terpotong dan kartu terlalu sempit; di atas 700 px ruang cukup untuk grid tiga kolom.

## Navigation and passing data

- `Navigator.push` membuka setiap screen fitur melalui `MaterialPageRoute`.
- Screen daftar mengirim objek model terpilih melalui constructor screen detail.
- `Navigator.pop` dan tombol kembali Android mengembalikan pengguna ke route sebelumnya.
- Detail menampilkan objek yang benar: "Kuis ERD dan Normalisasi" (tugas) dan "Pemrograman Mobile" (jadwal).

## Screenshot evidence

Semua screenshot diambil dari emulator Android 16 (API 36).

| File | Isi | Kondisi |
|------|-----|---------|
| `bab4-home-compact.png` | Dashboard compact | lebar 411 px, list vertikal |
| `bab4-home-wide.png` | Dashboard wide | lebar 800 px, grid 3 kolom |
| `bab4-task-list.png` | Daftar Tugas | - |
| `bab4-task-detail.png` | Detail Tugas "Kuis ERD dan Normalisasi" | hasil passing data |
| `bab4-schedule-list.png` | Daftar Jadwal | - |
| `bab4-schedule-detail.png` | Detail Jadwal "Pemrograman Mobile" | hasil passing data |
| `bab4-profile.png` | Profil mahasiswa | - |
| `bab4-answers.png` | Jawaban Bab 4 | - |

## Verification

- `flutter analyze`: `No issues found!`
- `flutter test`: 6 test lulus.
- `flutter build apk --debug`: berhasil.
- Aplikasi terpasang dan berjalan pada emulator Android 16 (API 36).

Catatan pengujian wide: emulator diubah dengan `adb shell wm size 1600x2400` dan `adb shell wm density 320`, menghasilkan lebar logis 800 px. Perubahan ukuran me-restart proses emulator, sehingga aplikasi dijalankan ulang sebelum screenshot.
