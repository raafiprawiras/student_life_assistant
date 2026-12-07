# BAB V — STATE, ASYNCHRONOUS PROGRAMMING, DAN DATA LOKAL

*Ketika UI Mulai Bereaksi terhadap Data*

MOBILE PROGRAMMING — *Dari Flutter hingga Aplikasi Mobile Cerdas*

- Posisi Bab: Application / Data-Driven UI
- Running project: Student Life Assistant
- Aktivitas utama: Make It Persistent Challenge
- CONTENT LOCKED v1.0

## Audit Alignment Bab 5

Bab 5 menempati transisi penting dari aplikasi *multi-screen* menuju aplikasi yang benar-benar digerakkan oleh data. Bab 4 telah membangun *screen flow*, navigasi, *passing data*, serta *responsive*/*adaptive* UI. Bab 5 tidak mendesain ulang alur layar tersebut; fokusnya adalah membuat layar yang sudah ada bereaksi terhadap perubahan keadaan, menangani pekerjaan *asynchronous*, dan mempertahankan data lokal antarsesi.

*Tabel 5.  Audit Alignment Bab 5*

| No | Sumber alignment | Posisi Bab 5 | Keputusan produksi |
|---|---|---|---|
| 1. | CPMK 2 | Navigation, state, asynchronous programming, dan penyimpanan data lokal. | Bab 5 menjadi pusat state + async + local persistence. |
| 2. | RPS pertemuan 5 | Local/app state; reactive UI; UI-logic. | StatefulWidget, setState, rebuild, dan pemisahan UI-data. |
| 3. | RPS pertemuan 6 | Future; async/await; persistence; CRUD. | Future, async/await, loading/error, simpan-baca-ubah-hapus data lokal sederhana. |
| 4. | Bab 4 | Multi-screen, navigation, passing data, responsive/adaptive UI. | Dipertahankan sebagai baseline running project. |
| 5. | Bab 6 | HTTP/REST, JSON, model dari API, service layer. | REST/HTTP/JSON dan service layer tidak dibahas pada Bab 5. |

*Quality Gate* *Alignment*: Konsisten dengan kerangka LOCKED dan RPS. Tidak ditemukan kebutuhan perubahan struktur bab, perpindahan materi, atau konflik CPMK/Sub-CPMK. Bab 5 dapat diproduksi tanpa membuka kembali keputusan Bab 1–4.

## Tujuan Pembelajaran Bab

Setelah mempelajari bab ini, mahasiswa mampu:

- menjelaskan *state* sebagai data yang diperlukan untuk merepresentasikan UI pada suatu saat;
- menggunakan StatefulWidget dan setState() untuk mengelola *state* lokal yang sederhana;
- menjelaskan hubungan perubahan *state*, *rebuild*, dan *declarative* UI;
- memisahkan representasi UI dari data dan operasi data sederhana;
- menggunakan Future serta async/await untuk operasi yang tidak selesai seketika;
- merancang *loading*, *success*, *empty*, dan *error* *state* yang terlihat jelas pada UI;
- menyimpan, membaca, memperbarui, dan menghapus data lokal sederhana; dan
- menghasilkan *evidence* bahwa Student Life Assistant mempertahankan data setelah aplikasi ditutup dan dibuka kembali.

## Peta Belajar

Alur bab ini mengikuti perjalanan berikut:

UI statis → State → setState() → *Rebuild* → Async → *Loading*/*Error* → *Local Storage* → Persistent UI

Pertanyaan Pemantik: Mengapa sebuah nilai yang sudah berubah di memori belum tentu langsung terlihat pada layar? Mengapa data kembali ke nilai awal setelah aplikasi ditutup? Apa yang harus ditampilkan UI ketika proses membaca atau menyimpan data belum selesai?

## UI adalah Representasi Keadaan Aplikasi

Pada Bab 4, Student Life Assistant sudah mampu berpindah antarhalaman dan membawa data dari satu layar ke layar lain. Namun aplikasi modern tidak cukup hanya dapat berpindah layar. Ketika pengguna mengubah target belajar, menandai preferensi, atau menyimpan identitas yang ingin dipakai kembali, antarmuka harus segera merefleksikan perubahan tersebut.

Dalam pendekatan *declarative* UI, kita tidak memerintah layar untuk mengubah satu label secara manual. Kita mengubah data yang menjadi *state*, kemudian Flutter membangun kembali deskripsi UI berdasarkan *state* terbaru. Cara berpikirnya dapat diringkas sebagai:

UI = f(*state*)

Persamaan sederhana itu bukan formula matematis untuk dihitung, melainkan *mental model*: tampilan yang terlihat pengguna merupakan fungsi dari keadaan aplikasi saat ini. Bila *state* berubah, hasil representasinya juga dapat berubah.

*Tabel 5.  UI adalah Representasi Keadaan Aplikasi*

| No | Contoh state | Nilai | Dampak pada UI |
|---|---|---|---|
| 1. | dailyTargetMinutes | 60 | Kartu target menampilkan 60 menit. |
| 2. | reminderEnabled | true | Switch pengingat berada pada posisi aktif. |
| 3. | isLoading | true | Indikator proses ditampilkan. |
| 4. | errorMessage | "Gagal membaca data" | Pesan kesalahan dan tombol coba lagi ditampilkan. |

*Insight*: Tidak semua variabel adalah *state* yang perlu dikelola sendiri. Fokuskan *state* pada data yang ketika berubah memang perlu memengaruhi UI atau perilaku aplikasi.

## StatefulWidget: Ketika Tampilan Perlu Berubah

StatelessWidget cocok ketika tampilan hanya bergantung pada konfigurasi yang diterimanya. Ketika suatu bagian UI memiliki keadaan lokal yang berubah selama *widget* hidup, StatefulWidget menjadi pilihan dasar yang tepat. Flutter memisahkan konfigurasi *widget* yang immutable dari objek State yang menyimpan keadaan mutable.

```dart
class StudyTargetCard extends StatefulWidget {
  const StudyTargetCard({super.key});

  @override
  State<StudyTargetCard> createState() => _StudyTargetCardState();
}

class _StudyTargetCardState extends State<StudyTargetCard> {
  int _dailyTargetMinutes = 30;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Target: $_dailyTargetMinutes menit'),
        Slider(
          value: _dailyTargetMinutes.toDouble(),
          min: 15,
          max: 180,
          divisions: 11,
          label: '$_dailyTargetMinutes menit',
          onChanged: (value) {
            setState(() {
              _dailyTargetMinutes = value.round();
            });
          },
        ),
      ],
    );
  }
}
```

Field _dailyTargetMinutes adalah *state* lokal. Ketika Slider berubah, setState() membungkus perubahan nilai tersebut. Flutter kemudian menjadwalkan build kembali untuk State yang bersangkutan. Yang penting bukan sekadar memanggil setState(), tetapi memahami data apa yang berubah dan bagian UI mana yang bergantung pada data itu.

Kesalahan Umum: Mengubah _dailyTargetMinutes tanpa setState() dapat membuat nilai di memori berubah tetapi UI tidak dijadwalkan untuk dibangun ulang. Sebaliknya, memanggil setState() tanpa perubahan yang bermakna hanya menambah *rebuild* yang tidak diperlukan.

## Perubahan State, setState(), dan Rebuild

*Rebuild* sering disalahpahami sebagai menggambar ulang seluruh aplikasi dari nol. Pada level pemrograman UI, build memang dapat dipanggil kembali untuk menghasilkan konfigurasi *widget* terbaru, tetapi framework melakukan rekonsiliasi terhadap *tree* yang ada. Karena itu, build harus ringan dan bebas dari side effect yang tidak semestinya.

Aturan praktis pada Bab 5 adalah: lakukan perubahan *state* secara sinkron di dalam *callback* setState(), sedangkan pekerjaan *asynchronous* dilakukan di luar *callback* tersebut.

```dart
Future<void> _saveTarget() async {
  final newTarget = _dailyTargetMinutes;

  setState(() {
    _isSaving = true;
    _errorMessage = null;
  });

  try {
    await _repository.saveDailyTarget(newTarget);

    if (!mounted) return;
    setState(() {
      _isSaving = false;
    });
  } catch (e) {
    if (!mounted) return;
    setState(() {
      _isSaving = false;
      _errorMessage = 'Target belum berhasil disimpan.';
    });
  }
}
```

Contoh ini menunjukkan pola penting. UI lebih dulu masuk ke *state* saving. Operasi simpan kemudian ditunggu dengan await. Setelah operasi selesai, UI diperbarui kembali. Pemeriksaan mounted dilakukan sebelum setState() setelah await karena pengguna dapat saja sudah meninggalkan layar ketika operasi *asynchronous* selesai.

Jangan Lakukan Ini: setState(() async { ... }); tidak tepat. *Callback* setState() harus sinkron. Kerjakan await di luar setState(), lalu panggil setState() hanya untuk perubahan *state* yang memengaruhi UI.

## Memisahkan UI dan Data

Pada aplikasi kecil, semua data dan operasi sering diletakkan langsung di State sebuah *screen*. Pola ini mudah dimulai, tetapi cepat membuat build method bercampur dengan detail penyimpanan. Bab 5 memperkenalkan pemisahan sederhana: *widget* bertanggung jawab menampilkan *state* dan merespons interaksi, sedangkan kelas *repository* lokal bertanggung jawab membaca dan menulis data.

Pemisahan ini sengaja dibuat ringan. Kita belum membangun *service layer* untuk REST API karena itu menjadi fokus Bab 6. Istilah *repository* di sini dipakai sebagai batas sederhana terhadap penyimpanan lokal, bukan sebagai arsitektur kompleks.

*Tabel 5.  Memisahkan UI dan Data*

| No | Lapisan | Tanggung jawab Bab 5 | Bukan tanggung jawab |
|---|---|---|---|
| 1. | UI / Screen | Menampilkan data, loading, error; menangkap aksi pengguna. | Detail penyimpanan platform. |
| 2. | State pada screen | Menyimpan keadaan yang diperlukan UI saat screen hidup. | HTTP/REST/JSON. |
| 3. | LocalPreferencesRepository | Membaca/menulis preferensi sederhana. | Akses API eksternal. |

## Asynchronous Programming: Ketika Hasil Belum Tersedia

Sebagian pekerjaan tidak menghasilkan nilai secara langsung. Membaca penyimpanan, menulis file, mengakses database, atau meminta data melalui jaringan membutuhkan waktu. Menunggu secara blocking akan merusak responsivitas aplikasi. Dart menggunakan Future untuk merepresentasikan hasil operasi *asynchronous* yang akan selesai dengan sebuah nilai atau *error*.

```dart
Future<String> loadGreeting() async {
  await Future<void>.delayed(const Duration(milliseconds: 500));
  return 'Selamat belajar!';
}
```

Fungsi di atas mengembalikan Future<String>, bukan String langsung. Kata async menandai fungsi *asynchronous*, sedangkan await menunggu Future tertentu selesai tanpa mengubah operasi itu menjadi blocking terhadap seluruh aplikasi.

Catatan Praktik: Future.delayed pada contoh ini hanya untuk memperlihatkan alur *asynchronous*. Pada *running project*, proses *asynchronous* yang bermakna berasal dari operasi penyimpanan lokal. Jangan menambahkan delay buatan pada aplikasi produksi hanya untuk menampilkan *loading*.

## Future dan async/await dalam Alur Aplikasi

Perhatikan perbedaan dua kebutuhan berikut. Pertama, aplikasi membutuhkan nilai saat ini untuk membangun UI. Kedua, nilai tersebut mungkin harus dibaca dari penyimpanan yang hasilnya baru tersedia beberapa saat kemudian. Karena itu, kita memerlukan *state* sementara selama proses berlangsung.

```dart
Future<void> _loadPreferences() async {
  setState(() {
    _isLoading = true;
    _errorMessage = null;
  });

  try {
    final preferences = await _repository.load();

    if (!mounted) return;
    setState(() {
      _dailyTargetMinutes = preferences.dailyTargetMinutes;
      _reminderEnabled = preferences.reminderEnabled;
      _isLoading = false;
    });
  } catch (e) {
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _errorMessage = 'Preferensi belum dapat dimuat.';
    });
  }
}
```

Urutan kodenya tetap mudah dibaca: tandai *loading*, tunggu data, terapkan hasil, lalu tangani *error* bila terjadi. try-catch membuat kegagalan *asynchronous* menjadi bagian eksplisit dari desain UI, bukan sekadar pesan di *console*.

## Loading, Success, Empty, dan Error sebagai State UI

Aplikasi data-driven tidak hanya memiliki keadaan berhasil. Pengguna perlu mengetahui apakah aplikasi sedang bekerja, belum memiliki data, berhasil, atau gagal. Karena itu, *loading* dan *error* bukan hiasan tambahan; keduanya adalah *state* yang harus dirancang.

*Tabel 5.  Loading, Success, Empty, dan Error sebagai State UI*

| No | State | Makna | Respons UI |
|---|---|---|---|
| 1. | Loading | Operasi belum selesai. | Tampilkan progress yang proporsional. |
| 2. | Success | Data tersedia. | Tampilkan konten utama. |
| 3. | Empty | Operasi berhasil tetapi belum ada data bermakna. | Tampilkan empty state dan aksi yang relevan. |
| 4. | Error | Operasi gagal. | Jelaskan secara ramah dan sediakan recovery bila memungkinkan. |

```dart
Widget _buildBody() {
  if (_isLoading) {
    return const Center(child: CircularProgressIndicator());
  }

  if (_errorMessage != null) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(_errorMessage!),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _loadPreferences,
            child: const Text('Coba lagi'),
          ),
        ],
      ),
    );
  }

  return _buildPreferenceForm();
}
```

Pola ini membuat UI dapat dijelaskan sebagai *state* machine sederhana. Mahasiswa dapat menunjuk *state* tertentu dan menunjukkan bukti visualnya. Inilah salah satu bentuk *evidence* yang lebih kuat daripada sekadar mengatakan bahwa kode sudah dibuat.

## Data Lokal dan Persistensi Sederhana

State yang hidup di memori akan hilang ketika proses aplikasi berakhir. Jika Student Life Assistant harus mengingat target belajar atau preferensi pengguna pada sesi berikutnya, data tersebut perlu disimpan secara persisten.

Untuk Bab 5 digunakan *package* shared_preferences untuk data *key-value* sederhana. Dokumentasi *package* saat ini menyediakan API SharedPreferencesAsync dan merekomendasikan API baru tersebut untuk penggunaan baru dibanding API SharedPreferences legacy. Jenis data yang didukung cocok untuk preferensi sederhana, tetapi bukan untuk data kritis atau struktur data kompleks.

Tambahkan *dependency* melalui terminal dari *root* *project*:

```bash
flutter pub add shared_preferences
```

Perintah tersebut membiarkan Flutter memilih versi *package* yang kompatibel dengan *project*. Pada saat naskah ini diverifikasi, rilis stable yang tersedia adalah shared_preferences 2.5.5; *project* nyata tetap harus mengikuti hasil *dependency* resolution pada *environment* yang digunakan.

Batas Penggunaan: Gunakan shared_preferences untuk preferensi sederhana seperti angka target, boolean pengingat, atau string ringan. Jangan menyimpan password, token rahasia, data kesehatan sensitif, atau data kritis dengan pola ini.

## Model Preferensi Lokal

Agar UI tidak bergantung pada sekumpulan key mentah, kita buat objek data kecil yang merepresentasikan preferensi Student Life Assistant.

```dart
class UserPreferences {
  const UserPreferences({
    required this.dailyTargetMinutes,
    required this.reminderEnabled,
  });

  final int dailyTargetMinutes;
  final bool reminderEnabled;

  static const defaults = UserPreferences(
    dailyTargetMinutes: 30,
    reminderEnabled: false,
  );

  UserPreferences copyWith({
    int? dailyTargetMinutes,
    bool? reminderEnabled,
  }) {
    return UserPreferences(
      dailyTargetMinutes:
          dailyTargetMinutes ?? this.dailyTargetMinutes,
      reminderEnabled:
          reminderEnabled ?? this.reminderEnabled,
    );
  }
}
```

Objek ini tetap sederhana dan immutable. Ketika nilai berubah, kita membentuk objek baru melalui copyWith(). Pola tersebut membantu mahasiswa membedakan antara model data dan *state* UI seperti _isLoading atau _errorMessage.

## Repository Penyimpanan Lokal

Berikut *repository* lokal yang menjadi satu-satunya tempat pada fitur ini yang mengetahui key penyimpanan. Dengan demikian, *screen* tidak perlu mengetahui bagaimana data disimpan.

```dart
import 'package:shared_preferences/shared_preferences.dart';

class LocalPreferencesRepository {
  LocalPreferencesRepository({
    SharedPreferencesAsync? preferences,
  }) : _preferences = preferences
      ?? SharedPreferencesAsync();

  static const _dailyTargetKey = 'daily_target_minutes';
  static const _reminderKey = 'reminder_enabled';

  final SharedPreferencesAsync _preferences;

  Future<UserPreferences> load() async {
    final dailyTarget =
        await _preferences.getInt(_dailyTargetKey);
    final reminder =
        await _preferences.getBool(_reminderKey);

    return UserPreferences(
      dailyTargetMinutes:
          dailyTarget
              ?? UserPreferences.defaults.dailyTargetMinutes,
      reminderEnabled:
          reminder ?? UserPreferences.defaults.reminderEnabled,
    );
  }

  Future<void> save(UserPreferences value) async {
    await _preferences.setInt(
      _dailyTargetKey,
      value.dailyTargetMinutes,
    );
    await _preferences.setBool(
      _reminderKey,
      value.reminderEnabled,
    );
  }

  Future<void> clear() async {
    await _preferences.remove(_dailyTargetKey);
    await _preferences.remove(_reminderKey);
  }
}
```

*Repository* menyediakan tiga operasi yang cukup untuk *milestone* ini: load, save, dan clear. Secara pedagogis, ketiganya juga memperlihatkan operasi baca, tulis/perbarui, dan hapus. Kita tidak memaksakan CRUD lengkap seperti database karena media penyimpanannya adalah *key-value* preferences.

## Menghubungkan Persistensi dengan Stateful UI

Sekarang *repository* dihubungkan ke *screen* preferensi. Saat *screen* pertama kali dibuat, initState() memulai pembacaan data. Setelah data tersedia, *state* diperbarui dan UI dibangun kembali.

```dart
class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() =>
      _PreferencesScreenState();
}

class _PreferencesScreenState
    extends State<PreferencesScreen> {
  final _repository = LocalPreferencesRepository();

  UserPreferences _preferences = UserPreferences.defaults;
  bool _isLoading = true;
  bool _isSaving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final value = await _repository.load();
      if (!mounted) return;

      setState(() {
        _preferences = value;
        _isLoading = false;
        _errorMessage = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Preferensi belum dapat dimuat.';
      });
    }
  }
```

Bagian berikut menangani perubahan nilai dan proses penyimpanan:

```dart
  Future<void> _save() async {
    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    try {
      await _repository.save(_preferences);
      if (!mounted) return;

      setState(() {
        _isSaving = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preferensi tersimpan.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _errorMessage = 'Preferensi belum berhasil disimpan.';
      });
    }
  }
```

Terakhir, build() merepresentasikan *state* tersebut:

```dart
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Preferensi Belajar')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  'Target harian: '
                  '${_preferences.dailyTargetMinutes} menit',
                ),
                Slider(
                  value:
                      _preferences.dailyTargetMinutes.toDouble(),
                  min: 15,
                  max: 180,
                  divisions: 11,
                  onChanged: _isSaving
                      ? null
                      : (value) {
                          setState(() {
                            _preferences =
                                _preferences.copyWith(
                              dailyTargetMinutes:
                                  value.round(),
                            );
                          });
                        },
                ),
                SwitchListTile(
                  title: const Text('Aktifkan pengingat'),
                  value: _preferences.reminderEnabled,
                  onChanged: _isSaving
                      ? null
                      : (value) {
                          setState(() {
                            _preferences =
                                _preferences.copyWith(
                              reminderEnabled: value,
                            );
                          });
                        },
                ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: 8),
                  Text(_errorMessage!),
                ],
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _isSaving ? null : _save,
                  icon: _isSaving
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.save),
                  label: Text(
                    _isSaving ? 'Menyimpan...' : 'Simpan',
                  ),
                ),
              ],
            ),
    );
  }
}
```

*Screen* ini memiliki tiga kelompok *state* yang berbeda: data domain sederhana (_preferences), *state* proses (_isLoading dan _isSaving), serta *state* kegagalan (_errorMessage). Pemisahan konseptual tersebut membuat kode lebih mudah dibaca dan dijelaskan saat *code defense*.

## Praktik Incremental: Memperbarui Student Life Assistant

Praktik berikut tidak membuat aplikasi baru. Gunakan *project* student_life_assistant yang sudah berkembang sampai Bab 4. Pertahankan *screen flow*, navigasi, *passing data*, serta *responsive*/*adaptive* UI yang sudah ada. Tambahkan fitur preferensi sebagai kemampuan baru.

*Tabel 5.  Praktik Incremental: Memperbarui Student Life Assistant*

| No | Langkah | Pekerjaan | Evidence |
|---|---|---|---|
| 1. | 1. Baseline | Jalankan project Bab 4 dan pastikan navigasi masih bekerja. | Screenshot/rekaman baseline + commit bersih. |
| 2. | 2. Dependency | Tambahkan shared_preferences. | pubspec.lock berubah dan dependency resolve berhasil. |
| 3. | 3. Model | Tambahkan UserPreferences. | Kode model dapat dijelaskan. |
| 4. | 4. Repository | Tambahkan LocalPreferencesRepository. | load/save/clear tersedia. |
| 5. | 5. Stateful UI | Tambahkan/ubah screen preferensi menjadi stateful. | Perubahan slider/switch langsung tercermin pada UI. |
| 6. | 6. Async state | Tambahkan loading, saving, dan error state. | UI menunjukkan proses dan recovery. |
| 7. | 7. Persistence | Simpan preferensi, tutup aplikasi, buka kembali. | Nilai tetap tersedia setelah restart. |
| 8. | 8. Regression | Uji kembali navigasi dan responsive layout Bab 4. | Fitur lama tidak rusak. |
| 9. | 9. Versioning | Commit milestone Bab 5. | Riwayat Git menunjukkan perubahan terarah. |

Struktur yang Disarankan: Pertahankan struktur *project* yang sudah ada. Tambahkan file sesuai organisasi *project* Bab 4, misalnya model user_preferences.dart dan data/local_preferences_repository.dart, lalu integrasikan pada *screen* preferensi yang relevan. Jangan memindahkan seluruh struktur *project* hanya demi mengikuti contoh buku.

## Make It Persistent Challenge

Tantangan utama Bab 5 adalah membuat satu bagian Student Life Assistant benar-benar persistent. Mahasiswa memilih data pengguna sederhana yang relevan, misalnya target belajar harian dan status pengingat. Data harus berubah secara reaktif di UI, disimpan secara *asynchronous*, dan tersedia kembali setelah aplikasi dijalankan ulang.

Kriteria keberhasilan:

- perubahan nilai terlihat langsung pada UI;
- proses baca/simpan tidak memblokir UI;
- *loading* atau saving *state* terlihat dan masuk akal;
- *error* *state* memiliki pesan yang dapat dipahami dan recovery yang relevan;
- data tersimpan kembali setelah aplikasi ditutup dan dibuka;
- detail penyimpanan tidak ditulis berulang di *widget* UI;
- fitur Bab 4 tetap berjalan; dan
- mahasiswa dapat menjelaskan alur *state* → *persistence* → *rebuild*.

*Stretch Goal*: Tambahkan tombol Reset Preferensi yang memanggil clear(), mengembalikan nilai default, lalu memperbarui UI. Pastikan aksi reset tidak menghapus data lain yang tidak terkait.

## Debugging Berbasis Lapisan

Ketika fitur persistensi gagal, hindari menebak. Diagnosis dilakukan per lapisan.

*Tabel 5.  Debugging Berbasis Lapisan*

| No | Gejala | Lapisan yang diperiksa | Pertanyaan diagnosis |
|---|---|---|---|
| 1. | UI tidak berubah | State/UI | Apakah nilai berubah di dalam setState()? |
| 2. | Loading tidak selesai | Async flow | Apakah Future selesai atau melempar error? |
| 3. | Nilai berubah tetapi hilang setelah restart | Persistence | Apakah save benar-benar dipanggil dan key konsisten? |
| 4. | Nilai salah setelah load | Mapping data | Apakah tipe dan default value sesuai? |
| 5. | setState setelah pindah screen | Lifecycle | Apakah ada await lalu setState tanpa memastikan State masih mounted? |
| 6. | Navigasi lama rusak | Regression | Apakah integrasi Bab 5 mengubah route/screen flow Bab 4? |

Gunakan *log* sementara secara proporsional selama *debugging*, tetapi jangan menjadikan print() sebagai mekanisme UI untuk pengguna. *Error* yang relevan bagi pengguna harus direpresentasikan pada layar.

## Batas Bab: Apa yang Belum Kita Kerjakan?

Bab ini sengaja berhenti pada *state* lokal, Future/async-await, dan persistensi *key-value* sederhana. Kita belum mengambil data dari internet, belum mem-*parsing* JSON, dan belum membangun *service layer* untuk layanan eksternal. Batas ini penting agar mahasiswa terlebih dahulu memahami pola data-driven UI pada sumber data yang sederhana.

Pada Bab 6, sumber data akan berpindah dari penyimpanan lokal menuju dunia luar. State *loading* dan *error* yang dipelajari di sini tetap digunakan, tetapi Future akan berasal dari *request* HTTP, data akan datang sebagai JSON, dan akses eksternal akan dipisahkan melalui service. Dengan demikian, Bab 5 bukan materi yang terputus, melainkan fondasi langsung untuk connected application.

## Milestone dan Evidence Bab 5

*Milestone* Bab 5 adalah *Stateful* & Persistent App. *Evidence* tidak berhenti pada *source code*; mahasiswa perlu menunjukkan bahwa perilaku aplikasi benar-benar sesuai dengan capaian.

*Tabel 5.  Milestone dan Evidence Bab 5*

| Evidence | Bukti minimum | Indikator |
|---|---|---|
| E5-1 Reactive UI | Rekaman/screenshot sebelum-sesudah perubahan state. | State tercermin pada UI. |
| E5-2 Async UX | Loading/saving/error state dapat didemonstrasikan. | Proses async ditangani. |
| E5-3 Persistence | Nilai tetap sama setelah app ditutup dan dibuka. | Persistensi berfungsi. |
| E5-4 Code structure | Model + repository lokal + screen terpisah secara wajar. | UI-data lebih terstruktur. |
| E5-5 Regression | Navigasi dan responsive UI Bab 4 tetap bekerja. | Incremental development terjaga. |
| E5-6 Git evidence | Commit Bab 5 yang terarah. | Jejak engineering tersedia. |

## Rangkuman

- State adalah data yang diperlukan untuk membangun representasi UI pada suatu saat.
- StatefulWidget memisahkan konfigurasi *widget* yang immutable dari objek State yang dapat berubah.
- setState() memberi tahu framework bahwa perubahan *state* dapat memengaruhi UI dan perlu dijadwalkan untuk *rebuild*.
- Pekerjaan *asynchronous* tidak diletakkan di dalam *callback* setState(); gunakan async/await, lalu perbarui *state* secara sinkron.
- Future merepresentasikan hasil operasi yang akan selesai dengan nilai atau *error*.
- *Loading*, *success*, *empty*, dan *error* adalah keadaan UI yang perlu dirancang secara eksplisit.
- Persistensi menyimpan data di luar memori proses agar dapat digunakan pada sesi berikutnya.
- shared_preferences sesuai untuk data *key-value* sederhana, bukan data kritis atau struktur kompleks.
- Pemisahan ringan antara UI, *state*, model, dan *repository* lokal membuat kode lebih mudah dikembangkan.
- Pola *state* + async + *error* handling pada Bab 5 menjadi fondasi langsung untuk REST API dan JSON pada Bab 6.

## Evaluasi Bab 5

### Pemahaman Konsep

1. Jelaskan dengan kata-kata Anda sendiri makna UI = f(*state*).
2. Mengapa mengubah sebuah field tanpa setState() dapat membuat UI tidak ikut berubah?
3. Apa perbedaan peran StatefulWidget dan objek State?
4. Mengapa *callback* setState() tidak seharusnya async?
5. Apa yang direpresentasikan oleh Future<T>?
6. Mengapa *loading* dan *error* perlu dipandang sebagai *state* UI?
7. Apa perbedaan *state* di memori dan data persisten?
8. Mengapa shared_preferences tidak tepat untuk password atau data kritis?

### Analisis Kode

Perhatikan potongan kode berikut:

```dart
onPressed: () {
  _dailyTargetMinutes = 90;
}
```

9. Jelaskan mengapa UI mungkin tidak berubah. Tuliskan perbaikan minimal yang tepat.

```dart
setState(() async {
  await repository.save(value);
  _isSaving = false;
});
```

10. Identifikasi masalah pada kode tersebut dan tuliskan pola yang lebih tepat.

### Tugas Praktik / Unjuk Kerja

11. Implementasikan Make It Persistent *Challenge* pada Student Life Assistant. Gunakan minimal dua nilai preferensi dengan tipe berbeda. Demonstrasikan perubahan *state*, proses *asynchronous*, *persistence* setelah restart, dan satu recovery path ketika operasi gagal atau data tidak tersedia.
12. Lakukan *code defense* singkat: jelaskan alur mulai dari aksi pengguna, perubahan *state*, pemanggilan *repository*, penyimpanan, hingga *rebuild* UI. Tunjukkan bagian kode yang menjadi bukti setiap tahap.

### Rubrik Ringkas Unjuk Kerja

*Tabel 5.  Rubrik Ringkas Unjuk Kerja*

| No | Aspek | Bobot | Kriteria utama |
|---|---|---|---|
| 1. | Reactive state | 20% | Perubahan state tercermin benar pada UI. |
| 2. | Async flow | 20% | Future/async-await digunakan tepat; UI tetap responsif. |
| 3. | Persistence | 25% | Data bertahan setelah restart dan default ditangani. |
| 4. | Loading/error UX | 15% | State proses dan kegagalan terlihat serta dapat dipulihkan. |
| 5. | Struktur & keterbacaan | 10% | UI dan akses data dipisahkan secara wajar. |
| 6. | Evidence & code defense | 10% | Bukti lengkap dan keputusan teknis dapat dijelaskan. |

## Refleksi

Sebelum Bab 5, Student Life Assistant sudah dapat berpindah layar. Setelah Bab 5, aplikasi mulai memiliki ingatan. Tuliskan satu paragraf refleksi: perubahan apa yang paling mengubah cara Anda memandang aplikasi Flutter—*state*, proses *asynchronous*, atau *persistence*? Jelaskan dengan satu contoh dari *project* Anda, bukan definisi buku.

# DAFTAR PUSTAKA

Dart (2026a) *Asynchronous programming*. Available at: https://dart.dev/language/async (Accessed: [tanggal akses]).

Dart (2026b) *Asynchronous programming: Futures, async, await*. Available at: https://dart.dev/libraries/async/async-await (Accessed: [tanggal akses]).

Flutter (2026a) *Differentiate between ephemeral state and app state*. Available at: https://docs.flutter.dev/data-and-backend/state-mgmt/ephemeral-vs-app (Accessed: [tanggal akses]).

Flutter (2026b) *State management*. Available at: https://docs.flutter.dev/data-and-backend/state-mgmt (Accessed: [tanggal akses]).

Flutter API (2026a) *State.setState method*. Available at: https://api.flutter.dev/flutter/widgets/State/setState.html (Accessed: [tanggal akses]).

Flutter API (2026b) *StatefulWidget class*. Available at: https://api.flutter.dev/flutter/widgets/StatefulWidget-class.html (Accessed: [tanggal akses]).

Flutter team (2026) *shared_preferences 2.5.5*. Available at: https://pub.dev/packages/shared_preferences (Accessed: [tanggal akses]).

# LAMPIRAN

## Lampiran A — Review Internal Bab 5

*Tabel 5.  Lampiran A — Review Internal Bab 5*

| No | Aspek | Status | Catatan |
|---|---|---|---|
| 1. | Alignment OBE | LULUS | CPMK 2 dan RPS pertemuan 5–6 terpetakan ke materi, praktik, evidence, asesmen. |
| 2. | Pedagogis | LULUS | Alur konteks → konsep → contoh → praktik → evidence → evaluasi terjaga. |
| 3. | Akademik/teknis | LULUS | State, setState, Future, async/await, mounted, dan persistence diverifikasi terhadap dokumentasi resmi. |
| 4. | Batas Bab 5/6 | LULUS | Tidak masuk ke HTTP, REST, JSON, parsing API, atau service layer eksternal. |
| 5. | Incremental project | LULUS | Bab 5 melanjutkan Student Life Assistant; tidak membuat project baru. |
| 6. | Referensi | LULUS | Sumber utama dokumentasi resmi/current; tidak ada DOI yang dikarang. |
| 7. | Lisensi | LULUS | shared_preferences berlisensi BSD-3-Clause; contoh kode buku ditulis ulang untuk konteks pembelajaran. |
| 8. | Editorial | LULUS | Istilah konsisten; penjelasan tidak berbentuk dokumentasi API semata. |
| 9. | Produksi | LULUS | Struktur bab, tabel, kode, evaluasi, dan lampiran siap DOCX. |

Keputusan Final: BAB 5 — *STATE*, *ASYNCHRONOUS PROGRAMMING*, DAN DATA LOKAL ditetapkan CONTENT LOCKED v1.0 setelah pemeriksaan render DOCX.

## Lampiran B — Catatan untuk Pelatihan Speed Writing Buku Ajar Berbasis OBE

*Tabel 5.  Lampiran B — Catatan untuk Pelatihan Speed Writing Buku Ajar Berbasis OBE*

| Tahap | Keputusan/insight |
|---|---|
| Alignment dahulu | Dua pertemuan RPS (state; async/local data) digabung menjadi satu bab kompetensi yang utuh. |
| Jaga boundary | Materi loading/error muncul di Bab 5 sebagai pola UI lokal; HTTP/REST/JSON tetap ditahan untuk Bab 6. |
| Running project | Contoh tidak dibuat sebagai app baru; konsep langsung mengubah Student Life Assistant. |
| Teknologi current | Dokumentasi resmi diperiksa; SharedPreferencesAsync dipilih untuk contoh baru. |
| Evidence OBE | Persistence harus dibuktikan melalui restart aplikasi, bukan hanya keberadaan kode save(). |
| Asesmen autentik | Mahasiswa mendemonstrasikan perilaku dan melakukan code defense singkat. |
| Kesalahan umum | Menulis async di callback setState, mencampur storage dengan build(), dan menganggap perubahan memori otomatis persisten. |

## Lampiran C — Register Aset Bab 5

*Tabel 5.  Lampiran C — Register Aset Bab 5*

| ID | Jenis | Judul/Caption | Sumber/Pencipta | Lisensi/Izin | Status |
|---|---|---|---|---|---|
| ASET-5-01 | Tabel | Contoh state dan dampaknya pada UI | Penulis | Original | Final |
| ASET-5-02 | Tabel | Lapisan tanggung jawab Bab 5 | Penulis | Original | Final |
| ASET-5-03 | Tabel | Loading/Success/Empty/Error | Penulis | Original | Final |
| ASET-5-04 | Kode | UserPreferences + LocalPreferencesRepository | Penulis, berdasarkan API resmi | Original/adaptasi API | Final |
| ASET-5-05 | Tabel | Evidence milestone Bab 5 | Penulis | Original | Final |
