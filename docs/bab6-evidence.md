# Evidence Bab 6

Milestone: Application Milestone I — Connect the App Challenge.

## Fitur yang ditambahkan

1. Model `ExternalTodo` dengan `fromJson()` untuk memetakan JSON todo.
2. Service `ExternalTodoService` yang mengambil `GET https://jsonplaceholder.typicode.com/todos?_limit=10`.
3. Screen `ExternalTasksScreen` (External Task Feed) dengan state loading, success, empty, error, retry, dan pull-to-refresh.
4. Kartu `External Task Feed` di Home; fitur Bab 1–5 tetap tersedia.
5. Dependency `http` dan permission `INTERNET` pada Android.

## Pemetaan evidence Application Milestone I

| Evidence | Bukti |
|---|---|
| Project structure | `lib/models/external_todo.dart`, `lib/services/external_todo_service.dart`, `lib/screens/external_tasks_screen.dart` |
| Dart logic | `ExternalTodo.fromJson()` dan `ExternalTodoService.fetchTodos()`; diuji di `test/bab6_external_todo_test.dart` |
| Flutter UI | `docs/bab6-home.png`, `docs/bab6-feed-success.png` |
| Responsive/adaptive | Home compact dan wide tetap memakai layout Bab 4; kartu baru ditambahkan ke daftar kartu yang sama |
| Navigation | Home -> External Task Feed -> back; fitur Tugas/Jadwal/Profil/Preferensi tetap dapat dibuka |
| State | Loading (`docs/bab6-feed-loading.png`), success (`docs/bab6-feed-success.png`), empty, dan error (`docs/bab6-feed-error.png`) di `ExternalTasksScreen` |
| Async | `Future<List<ExternalTodo>>`, `async/await`, `mounted` sebelum `setState()` |
| Local persistence | Preferensi Bab 5 tetap memakai `shared_preferences`; data todo eksternal tidak dicampur dengan data lokal |
| REST API | `GET /todos?_limit=10` ke JSONPlaceholder; status code diperiksa |
| JSON/model | `jsonDecode()` lalu mapping ke `ExternalTodo.fromJson()` |
| Service | HTTP dan parsing berada di `ExternalTodoService`, bukan di `build()` |
| Error handling | Error state dengan tombol `Coba lagi` (`docs/bab6-feed-error.png`), retry berhasil (`docs/bab6-feed-after-retry.png`), dan pull-to-refresh |

## Screenshot

| File | Isi |
|---|---|
| `docs/bab6-home.png` | Home dengan kartu fitur terbaru |
| `docs/bab6-home-scrolled.png` | Kartu External Task Feed terlihat |
| `docs/bab6-feed-loading.png` | Loading state saat request masih berjalan (emulator diperlambat dengan `network speed gsm`) |
| `docs/bab6-feed-success.png` | Data todo eksternal berhasil dimuat (10 item) |
| `docs/bab6-feed-error.png` | Error state saat jaringan dimatikan dan tombol Coba lagi |
| `docs/bab6-feed-after-retry.png` | Data berhasil dimuat kembali setelah Coba lagi |

## Verifikasi

- `flutter analyze`: `No issues found!`
- `flutter test`: 19 test lulus, termasuk model, service (200/500/format salah), loading, success, error + retry, empty, dan pull-to-refresh.
- `flutter build apk --debug`: berhasil.
- Terpasang dan diverifikasi pada emulator Android 16 (API 36).
