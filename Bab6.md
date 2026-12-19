# BAB VI — MENGHUBUNGKAN APLIKASI DENGAN DUNIA LUAR

## Tujuan Praktikum

Setelah mempelajari bab ini, mahasiswa mampu:

1. menjelaskan alur komunikasi *client–server*, HTTP *request*, dan HTTP *response* dalam konteks aplikasi *mobile*;
2. mengakses REST API menggunakan *package* `http` pada Flutter secara *asynchronous*;
3. membaca JSON dan memetakannya menjadi model data Dart;
4. memisahkan komunikasi eksternal dari *widget* melalui *service layer* sederhana;
5. merancang *state* *loading*, *success*, *empty*, dan *error* sebagai bagian dari pengalaman pengguna;
6. mengintegrasikan data eksternal ke Student Life Assistant tanpa merusak fitur Bab 1–5; dan
7. mendemonstrasikan *evidence* *Application Milestone* I serta menjelaskan alur *request* → *response* → JSON → model → *state* → UI.

## Dasar Teori

### Pengantar — Ketika Data Tidak Lagi Tinggal di Dalam Ponsel

Pada Bab 5, Student Life Assistant sudah mampu mengingat data dan preferensi pengguna. Aplikasi dapat menunggu proses *asynchronous*, menampilkan *loading*, menangani *error*, dan mempertahankan data setelah ditutup. Namun aplikasi modern jarang hidup sendirian. Jadwal, berita, katalog, cuaca, informasi kampus, layanan AI, maupun data akun umumnya berada di luar perangkat.

Bab ini memperluas *mental model* tersebut. `Future` dan `async/await` tidak diganti; justru keduanya menjadi semakin penting. Perbedaannya terletak pada sumber data. Jika sebelumnya aplikasi menunggu pembacaan *local storage*, sekarang aplikasi menunggu jawaban dari *server* melalui jaringan. Artinya, lebih banyak hal dapat gagal: koneksi terputus, *server* lambat, status *response* tidak sesuai, atau struktur JSON berubah.

Karena itu, tujuan bab ini bukan sekadar membuat satu pemanggilan API berhasil. Mahasiswa belajar menghubungkan UI, *state*, service, HTTP, REST API, JSON, dan model data sebagai satu aliran yang dapat dijelaskan dan dipertanggungjawabkan.

### Dari *Local Data* menuju *External Data*

Perjalanan Bab 5 dapat diringkas sebagai *Local Data* → `Future`/`async`-`await` → `State` → UI. Pada Bab 6, aliran menjadi lebih panjang: *External Data* → HTTP/REST → JSON → Model → Service → `Future`/`async`-`await` → `State` → UI.

*Tabel 6.1 Dari Local Data menuju External Data*

| Aspek | Bab 5 | Bab 6 |
|---|---|---|
| Sumber data | *Local storage*/perangkat | Layanan eksternal/*server* |
| Risiko utama | I/O lokal, format data, *state* | Network, status HTTP, JSON, perubahan layanan |

Pemisahan ini penting. Local *persistence* tetap berguna untuk preferensi dan data yang memang harus tersedia di perangkat. *External data* digunakan ketika aplikasi membutuhkan informasi dari sistem di luar dirinya. Bab ini belum membahas sinkronisasi berbasis akun atau cloud *persistence*; itu menjadi wilayah Bab 7.

### Memahami *Client–Server* tanpa Membayangkan Hal yang Rumit

Dalam skenario sederhana, Student Life Assistant bertindak sebagai *client*. Aplikasi meminta *resource* tertentu kepada *server*. *Server* menerima *request*, memprosesnya, lalu mengirim *response*. *Response* dapat berisi data, status, dan metadata. *Client* kemudian memutuskan apa yang harus dilakukan terhadap *response* tersebut.

*Mental Model*: Pengguna membuka layar → *state* meminta data → service mengirim HTTP *request* → *server* memberi *response* → JSON dibaca → model Dart dibuat → *state* diperbarui → UI dirender kembali.

Model *client–server* membantu mahasiswa membedakan dua tanggung jawab. Aplikasi *mobile* bertanggung jawab terhadap pengalaman pengguna, *state*, validasi sisi *client*, dan penyajian data. *Server* bertanggung jawab terhadap layanan yang disediakannya. Pada Bab 6 kita hanya bertindak sebagai consumer API; kita belum membangun backend sendiri.

### HTTP: Bahasa Pertukaran Pesan

HTTP dapat dipahami sebagai aturan pertukaran pesan antara *client* dan *server*. Sebuah *request* biasanya memiliki method, alamat *resource* atau URI, headers, dan pada method tertentu body. Sebuah *response* membawa status code, headers, dan body. Untuk tahap ini, fokus utama kita adalah GET untuk membaca data.

Status code membantu *client* menilai hasil komunikasi. Status 2xx menunjukkan *request* berhasil diproses; 4xx mengarah pada masalah *request* atau *resource*; 5xx menunjukkan masalah pada sisi *server*. Aplikasi tidak boleh menganggap setiap *response* otomatis berisi data yang dapat dipakai.

Prinsip: Keberhasilan komunikasi jaringan belum tentu berarti data valid. Aplikasi perlu memeriksa status *response* dan tetap siap menghadapi body yang tidak sesuai ekspektasi.

### REST API dan *Resource*

REST API menyediakan *resource* yang dapat diakses melalui *endpoint*. Dalam praktik pembelajaran, *endpoint* diperlakukan sebagai alamat *resource* yang hendak dibaca. Kita tidak perlu memperdebatkan seluruh prinsip arsitektural REST; yang penting mahasiswa memahami *resource*, URI, method, *request*, *response*, dan representasi data.

Untuk latihan bab ini digunakan JSONPlaceholder, sebuah REST API publik yang memang disediakan untuk testing dan prototyping. Layanan tersebut menyediakan *resource* seperti posts, comments, albums, photos, todos, dan users. Kita menggunakan *resource* todos sebagai data latihan karena bentuknya sederhana dan dekat dengan konsep daftar tugas pada Student Life Assistant.

Catatan Layanan Eksternal: JSONPlaceholder digunakan sebagai sumber data latihan, bukan layanan produksi. Data bersifat contoh/fake dan *endpoint* pihak ketiga dapat berubah. Tidak ada data pribadi mahasiswa yang dikirimkan pada praktik GET di bab ini.

### JSON: Bentuk Data yang Harus Dipahami Aplikasi

JSON (`JavaScript` *Object* Notation) merupakan format teks yang umum digunakan untuk pertukaran data. Dalam Dart, *object* JSON biasanya dibaca sebagai `Map<String, dynamic>`, sedangkan array JSON menjadi `List<dynamic>`. Namun membiarkan seluruh aplikasi bekerja dengan `Map` mentah membuat kode sulit dibaca dan rentan terhadap kesalahan.

Karena itu, JSON sebaiknya dipetakan menjadi model Dart. Model memberi nama dan tipe yang jelas pada data yang digunakan aplikasi.

*Kode 6.1 Contoh struktur JSON pedagogis untuk resource todo*

```json
{
  "userId": 1,
  "id": 1,
  "title": "contoh judul tugas",
  "completed": false
}
```

Kode 6.1 adalah contoh struktur pedagogis berdasarkan field *resource* todo, bukan klaim *response* aktual pada saat buku dibaca. Nilai dari layanan publik dapat berubah. Yang perlu dipahami adalah pemetaan field `userId`, id, title, dan completed.

### Model Dart dari Data API

Model eksternal dibuat terpisah agar struktur data dari API memiliki representasi yang eksplisit di dalam aplikasi. Pada *running project*, kita menggunakan nama `ExternalTodo` agar mahasiswa tidak mencampurkannya dengan model tugas lokal yang mungkin sudah dimiliki Student Life Assistant.

*Kode 6.2 Model ExternalTodo*

```dart
class ExternalTodo {
  final int userId;
  final int id;
  final String title;
  final bool completed;

  const ExternalTodo({
    required this.userId,
    required this.id,
    required this.title,
    required this.completed,
  });

  factory ExternalTodo.fromJson(Map<String, dynamic> json) {
    return ExternalTodo(
      userId: json['userId'] as int,
      id: json['id'] as int,
      title: json['title'] as String,
      completed: json['completed'] as bool,
    );
  }
}
```

Factory `fromJson()` memusatkan aturan konversi JSON menjadi *object* Dart. Jika field tidak ada atau tipenya berbeda dari yang diharapkan, proses *parsing* dapat gagal. Kegagalan semacam ini harus dianggap sebagai bagian dari *error* handling, bukan disembunyikan.

### *Package* `http` pada Flutter

Dokumentasi resmi Flutter merekomendasikan *package* `http` untuk contoh pengambilan data dari internet. Pada saat Bab 6 difinalisasi, `pub.dev` menampilkan `http` 1.6.0 sebagai versi stable terbaru. Agar naskah tidak cepat usang, perintah instalasi yang dianjurkan adalah `flutter pub add http` sehingga resolver memilih versi yang kompatibel dengan *project*.

*Kode 6.3 Menambahkan dependency http*

```bash
flutter pub add http
```

*Kode 6.4 Import package http*

```dart
import 'package:http/http.dart' as http;
```

Untuk Android, aplikasi yang melakukan akses internet memerlukan permission INTERNET pada `AndroidManifest.xml`. *Project* Flutter umumnya telah memiliki konfigurasi yang sesuai untuk kebutuhan jaringan, tetapi mahasiswa tetap perlu memahami bahwa akses jaringan adalah kemampuan platform yang memiliki konfigurasi tersendiri.

*Kode 6.5 Permission internet pada Android*

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

### Mengapa *Service Layer* Muncul?

Kesalahan yang sering terjadi ketika pertama belajar API adalah menaruh `http.get()`, `jsonDecode()`, pemeriksaan status, dan `setState()` sekaligus di dalam *widget*. Kode mungkin berjalan, tetapi *widget* akhirnya mengetahui terlalu banyak hal. Ia mengetahui *endpoint*, format JSON, status HTTP, dan detail komunikasi.

*Service layer* sederhana memindahkan detail komunikasi keluar dari *widget*. Service bukan sekadar file tambahan. Ia membentuk batas tanggung jawab: UI meminta data; service mengetahui cara mengambil data.

Batas Tanggung Jawab: UI/*Screen* → `State` → Service → HTTP → REST API → JSON → Model Dart → `State` → UI

Pada tahap ini kita tidak menggunakan *repository* pattern, *dependency* injection framework, atau arsitektur berlapis kompleks. Satu service yang jelas sudah cukup untuk membangun kebiasaan separation of concerns.

### Membuat `ExternalTodoService`

*Kode 6.6 Service untuk mengambil daftar todo eksternal*

```dart
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/external_todo.dart';

class ExternalTodoService {
  static const _baseUrl =
      'https://jsonplaceholder.typicode.com';

  Future<List<ExternalTodo>> fetchTodos() async {
    final uri = Uri.parse('$_baseUrl/todos?_limit=10');
    final response = await http.get(
      uri,
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Gagal mengambil data. Status: ${response.statusCode}',
      );
    }

    final decoded = jsonDecode(response.body);

    if (decoded is! List) {
      throw const FormatException(
        'Format data tidak sesuai ekspektasi.',
      );
    }

    return decoded
        .map(
          (item) => ExternalTodo.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}
```

Alurnya penting untuk dibaca dari atas ke bawah. Pertama, service membentuk URI. Kedua, `http.get()` mengembalikan `Future` sehingga fungsi menggunakan `await`. Ketiga, status code diperiksa sebelum body dianggap sebagai data yang benar. Keempat, `jsonDecode()` mengubah teks JSON menjadi *object* Dart. Kelima, setiap elemen dipetakan menjadi `ExternalTodo`.

Query _limit=10 dipakai untuk menjaga data latihan tetap ringkas. Bila layanan mengubah perilaku query tersebut, mahasiswa dapat menyesuaikan praktik berdasarkan dokumentasi layanan yang berlaku.

### Menghubungkan Service dengan `State`

Service belum menampilkan apa pun. UI membutuhkan *state* yang merepresentasikan proses. Kita dapat menggunakan empat keadaan sederhana: *loading*, *success*, *empty*, dan *error*. Keempatnya sudah cukup untuk memperlihatkan bahwa network *request* bukan operasi instan.

*Kode 6.7 State untuk proses pengambilan data*

```dart
class _ExternalTasksScreenState
    extends State<ExternalTasksScreen> {
  final _service = ExternalTodoService();

  bool _isLoading = false;
  String? _errorMessage;
  List<ExternalTodo> _todos = [];

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await _service.fetchTodos();

      if (!mounted) return;

      setState(() {
        _todos = result;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage =
            'Data belum dapat dimuat. Silakan coba lagi.';
      });
    } finally {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });
    }
  }
}
```

Kode ini sengaja tidak menampilkan pesan *exception* mentah kepada pengguna. Pesan teknis berguna saat *debugging*, tetapi UI pengguna membutuhkan pesan yang dapat ditindaklanjuti. Dalam pengembangan, detail *exception* dapat dicatat melalui mekanisme logging yang sesuai.

### Mendesain *Loading*, *Success*, *Empty*, dan *Error*

*Loading* dan *error* bukan dekorasi. Keduanya adalah bagian dari kontrak pengalaman pengguna. Ketika aplikasi sedang menunggu, pengguna perlu tahu bahwa proses berlangsung. Ketika gagal, pengguna perlu tahu bahwa aplikasi belum berhasil dan apa tindakan yang mungkin dilakukan.

*Kode 6.8 Rendering UI berdasarkan state*

```dart
Widget _buildContent() {
  if (_isLoading) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  if (_errorMessage != null) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(_errorMessage!),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _loadTodos,
            child: const Text('Coba lagi'),
          ),
        ],
      ),
    );
  }

  if (_todos.isEmpty) {
    return const Center(
      child: Text('Belum ada data eksternal.'),
    );
  }

  return RefreshIndicator(
    onRefresh: _loadTodos,
    child: ListView.builder(
      itemCount: _todos.length,
      itemBuilder: (context, index) {
        final todo = _todos[index];

        return ListTile(
          leading: Icon(
            todo.completed
                ? Icons.check_circle
                : Icons.radio_button_unchecked,
          ),
          title: Text(todo.title),
          subtitle: Text('External ID: ${todo.id}'),
        );
      },
    ),
  );
}
```

Urutan pemeriksaan *state* harus mudah dipahami. Saat *loading*, indikator proses tampil. Bila ada *error*, pesan dan tombol *retry* diberikan. Bila data berhasil tetapi kosong, *empty* *state* tampil. Bila data tersedia, list dirender. `RefreshIndicator` memberi recovery sederhana tanpa membahas *retry* strategy kompleks.

### *Security* dan *Privacy* *Awareness*

Bab 6 menggunakan *endpoint* publik tanpa secret sehingga mahasiswa tidak perlu menyimpan API key. Ini sekaligus menjadi kesempatan menanamkan kebiasaan penting: secret tidak boleh ditulis sembarangan di *source code* atau di-*commit* ke *repository* publik.

Praktik GET pada JSONPlaceholder juga tidak membutuhkan data pribadi mahasiswa. Jika kelak aplikasi menggunakan API yang menerima data pengguna, mahasiswa harus mempertimbangkan minimisasi data, izin, tujuan pemrosesan, transmisi yang aman, dan kebijakan layanan. Pembahasan autentikasi, session/token, dan konfigurasi rahasia secara lebih utuh ditunda ke Bab 7.

Batas Bab: Bab 6: consumer REST API publik dan data eksternal. Bab 7: backend/cloud, autentikasi, identitas, session/token secara konseptual, cloud *persistence*, dan sinkronisasi berbasis akun.

## Latihan

### *Running Project* — Student Life Assistant Terhubung

Fitur baru diberi nama External Task Feed. Fitur ini menampilkan data todo dari layanan latihan sebagai contoh bagaimana Student Life Assistant dapat menerima informasi dari luar perangkat. Data tersebut tidak dicampurkan otomatis dengan tugas lokal pengguna karena sumber dan maknanya berbeda.

Keputusan ini penting secara desain. Mahasiswa belajar bahwa integrasi API bukan berarti semua data harus langsung disatukan. Aplikasi perlu mengetahui provenance atau asal data. Pada bab berikutnya, ketika aplikasi memiliki backend dan identitas pengguna, keputusan pengelolaan data dapat berkembang.

Struktur *project* yang disarankan:

*Kode 6.9 Struktur minimal fitur data eksternal*

```text
lib/
├── models/
│   └── external_todo.dart
├── services/
│   └── external_todo_service.dart
├── screens/
│   └── external_tasks_screen.dart
└── ...
```

Nama folder dapat disesuaikan dengan struktur *project* Bab 1–5. Yang wajib dipertahankan adalah pemisahan tanggung jawab: model untuk representasi data, service untuk akses API, *screen*/*state* untuk pengalaman pengguna.

### *Debugging* Berdasarkan Lapisan

Ketika data tidak tampil, jangan langsung mengubah UI. Diagnosis sebaiknya mengikuti lapisan. Pertama, pastikan perangkat memiliki akses jaringan. Kedua, pastikan *endpoint* dan URI benar. Ketiga, periksa status *response*. Keempat, periksa bentuk JSON. Kelima, periksa `fromJson()`. Keenam, periksa apakah *state* benar-benar diperbarui. Terakhir, periksa rendering *widget*.

*Tabel 6.2 Debugging Berdasarkan Lapisan*

| No | Gejala | Lapisan yang diperiksa | Pertanyaan diagnosis |
|---|---|---|---|
| 1. | Tidak ada *response* | Network/HTTP | Apakah perangkat online dan URI benar? |
| 2. | Status bukan 200 | HTTP/API | Apakah *resource* tersedia dan *request* sesuai? |
| 3. | `FormatException` | JSON | Apakah bentuk body sesuai ekspektasi? |
| 4. | Type cast *error* | Model | Apakah tipe field sesuai `fromJson()`? |
| 5. | Data ada tetapi UI tetap lama | `State` | Apakah `setState()` dipanggil dan *widget* masih `mounted`? |
| 6. | `List` kosong | API/`State` | Apakah *response* memang kosong atau *parsing* gagal? |

### Praktik Uji Gagal yang Aman

Mahasiswa perlu melihat *error* *state* secara nyata. Cara paling aman adalah sementara mengganti path *endpoint* menjadi *resource* yang tidak tersedia atau mematikan koneksi pada perangkat uji, kemudian mengembalikan konfigurasi setelah *evidence* diperoleh. Jangan menyimpulkan status code tertentu tanpa mengamati hasil aktual pada lingkungan uji.

*Evidence* dapat berupa tangkapan layar *loading*, data berhasil, dan *error* *state*; *log* pengujian; serta *commit* yang menunjukkan perbaikan. Tangkapan layar bukan satu-satunya bukti—mahasiswa tetap harus dapat menjelaskan alur kegagalan.

### Evaluasi Bab

A. Pemahaman dan Analisis

1. Jelaskan mengapa berpindah dari *local storage* ke REST API tidak menghilangkan kebutuhan `Future` dan `async/await`.
2. Sebuah *request* selesai, tetapi *response* memiliki status yang tidak sesuai. Mengapa aplikasi tidak boleh langsung menjalankan `jsonDecode()` dan menganggap data valid?
3. Bandingkan tanggung jawab *widget* dan service pada implementasi Bab 6.
4. Mengapa `Map<String, dynamic>` sebaiknya tidak digunakan sebagai representasi data di seluruh aplikasi?
5. Jelaskan perbedaan network *error*, HTTP *error*, dan *parsing* *error* dengan contoh gejala masing-masing.

B. Analisis Kode

1. Pada Kode 6.6, identifikasi tiga titik yang dapat menghasilkan *error* dan jelaskan bagaimana *error* tersebut mengalir menuju UI.
2. Apa risiko menempatkan `http.get()` langsung di method `build()`? Jelaskan dari sisi lifecycle dan separation of concerns.
3. Mengapa pemeriksaan `mounted` relevan setelah `await` sebelum `setState()`?

C. Praktik dan *Evidence*

1. Implementasikan External Task Feed pada Student Life Assistant menggunakan *repository* yang sama dengan Bab 1–5.
2. Demonstrasikan *loading*, *success*, dan *error* *state*.
3. Tunjukkan model Dart dan service yang digunakan.
4. Sertakan riwayat *commit* incremental dan jelaskan minimal dua keputusan implementasi.
5. Lakukan *code defense* singkat dengan menjelaskan alur *request* → *response* → JSON → model → *state* → UI.

## Tugas

### Connect the App *Challenge*

*Challenge* ini menjadi praktik utama Bab 6. Mahasiswa tidak membuat *project* baru. Mereka mengembangkan *repository* Student Life Assistant yang sama.

*Tabel 6.3 Connect the App Challenge*

| Komponen | Ketentuan |
|---|---|
| Tujuan | Menambahkan satu *screen* yang mengambil dan menampilkan data eksternal. |
| API latihan | JSONPlaceholder /todos atau *endpoint* latihan setara yang diverifikasi dosen. |
| Model | Data JSON dipetakan ke `class Dart`. |
| Service | HTTP dan *parsing* tidak ditempatkan di `build()`. |
| `State` | *Loading*, *success*/*empty*, dan *error* terlihat pada UI. |
| Recovery | Tersedia *retry* atau *refresh* sederhana. |

Langkah *challenge*:

1. buat *branch* atau *commit* *checkpoint* sebelum integrasi API;
2. tambahkan *dependency* `http` dan verifikasi *project* tetap dapat dijalankan;
3. buat model data eksternal;
4. buat service yang mengembalikan `Future<List<Model>>`;
5. hubungkan service ke *state* *screen*;
6. tampilkan *loading*, data, *empty* *state* bila relevan, dan *error*;
7. uji kondisi berhasil dan minimal satu kondisi gagal;
8. *commit* perubahan dengan pesan yang menjelaskan *milestone*; dan
9. siapkan penjelasan alur data selama 2–3 menit.

### *Application Milestone* I

*Application Milestone* I adalah *checkpoint* integratif kompetensi Bab 1–6. Yang dinilai bukan banyaknya fitur, melainkan kemampuan mahasiswa menunjukkan aplikasi yang berkembang secara konsisten dan menjelaskan keputusan teknisnya.

*Tabel 6.4 Application Milestone I*

| No | *Evidence* | Bukti Minimum | Penjelasan yang Diharapkan |
|---|---|---|---|
| 1. | *Project* structure | *Repository* terorganisasi | Peran folder/file utama |
| 2. | Dart logic | Model/fungsi berjalan | Mengapa model diperlukan |
| 3. | Flutter UI | *Screen* dan *widget* tampil | Hubungan *widget tree* dan kebutuhan UI |
| 4. | *Responsive*/*adaptive* | Tampilan tetap *usable* | Keputusan *layout* |
| 5. | *Navigation* | *Screen flow* berjalan | Cara data/*route* berpindah |
| 6. | `State` | UI bereaksi | Kapan *state* berubah |
| 7. | Async | `Future`/`async`-`await` digunakan | Apa yang sedang ditunggu |
| 8. | Local *persistence* | Data/preferensi bertahan | Perbedaan local vs external |
| 9. | REST API | *Request* menghasilkan data | Method, URI, *response* |
| 10. | JSON/model | JSON menjadi *object* Dart | Peran `fromJson()` |
| 11. | Service | Akses API terpisah | Mengapa tidak di `build()` |
| 12. | *Error* handling | *Error*/*retry* dapat didemokan | Lapisan kegagalan |

### *Code Explanation* / *Code Defense* Singkat

Mahasiswa diminta menjelaskan satu alur lengkap tanpa membaca kode baris demi baris. Contoh pertanyaan:

a. Ketika *screen* dibuka, method apa yang pertama memicu pengambilan data?
b. Mengapa `fetchTodos()` mengembalikan `Future`?
c. Di bagian mana status HTTP diperiksa?
d. Di bagian mana JSON berubah menjadi `ExternalTodo`?
e. Mengapa *widget* tidak menyimpan *endpoint*?
f. Apa yang dilihat pengguna ketika jaringan gagal?
g. Apa perbedaan data lokal Bab 5 dan data eksternal Bab 6?
h. Apa yang akan Anda ubah jika *endpoint* mengharuskan autentikasi?

Pertanyaan terakhir hanya menguji *awareness*. Implementasi autentikasi tidak diminta pada Bab 6.

### Rubrik Ringkas Connect the App *Challenge*

*Tabel 6.5 Rubrik Ringkas Connect the App Challenge*

| No | Aspek | Baik | Cukup | Perlu Perbaikan |
|---|---|---|---|---|
| 1. | Integrasi API | *Request* dan data eksternal bekerja | Bekerja dengan kekurangan kecil | Tidak dapat menunjukkan alur kerja |
| 2. | Model & *parsing* | Pemetaan jelas dan konsisten | Ada model tetapi *parsing* kurang rapi | `Map` mentah dominan/tidak terstruktur |
| 3. | Service | Akses API terpisah dari UI | Sebagian terpisah | HTTP bercampur dalam *widget*/`build` |
| 4. | `State` & UX | *Loading*/*error*/*empty* ditangani | Sebagian *state* ditangani | Tidak ada feedback proses/gagal |
| 5. | *Debugging* | Mampu diagnosis berdasarkan lapisan | Diagnosis sebagian | Trial-and-*error* tanpa penjelasan |
| 6. | *Evidence* & defense | Repo, demo, dan penjelasan konsisten | *Evidence* ada tetapi penjelasan terbatas | *Evidence* tidak cukup |

## Kesimpulan

### Rangkuman

a. Aplikasi Bab 6 memperoleh data dari luar perangkat, tetapi tetap memakai `Future`, `async/await`, *state*, *loading*, dan *error* handling yang telah dipelajari.
b. HTTP mengatur pertukaran *request* dan *response*; REST API menyediakan *resource* yang dapat diakses melalui *endpoint*.
c. JSON perlu dipetakan menjadi model Dart agar struktur data lebih jelas dan terjaga.
d. *Service layer* memisahkan detail *endpoint*, HTTP, dan *parsing* dari *widget*.
e. *Loading*, *success*, *empty*, dan *error* adalah bagian dari desain pengalaman pengguna.
f. *Debugging* dilakukan berdasarkan lapisan: network → HTTP/API → JSON → model → *state* → UI.
g. *Application Milestone* I mengintegrasikan *evidence* kompetensi Bab 1–6, bukan sekadar menunjukkan bahwa aplikasi dapat dijalankan.

### Refleksi

Jawab secara singkat setelah praktik:

a. Bagian mana yang paling mengubah cara Anda memandang aplikasi *mobile*: *request*, JSON, model, service, atau *state*? Mengapa?
b. Ketika *request* gagal, apakah aplikasi Anda memberi informasi yang cukup kepada pengguna?
c. Apakah Anda dapat menjelaskan sumber setiap data yang tampil pada *screen*?
d. Jika layanan eksternal berubah besok, bagian kode mana yang paling dahulu Anda periksa?
e. Apa *evidence* terkuat yang menunjukkan bahwa Anda memahami integrasi API, bukan hanya menyalin kode?

# DAFTAR PUSTAKA

Dart project authors (2025) *http 1.6.0*. Available at: https://pub.dev/packages/http (Accessed: [tanggal akses]).

Flutter (2026) *Fetch data from the internet*. Available at: https://docs.flutter.dev/cookbook/networking/fetch-data (Accessed: [tanggal akses]).

JSONPlaceholder (2024a) *Guide*. Available at: https://jsonplaceholder.typicode.com/guide/ (Accessed: [tanggal akses]).

JSONPlaceholder (2024b) *JSONPlaceholder: Free fake and reliable API for testing and prototyping*. Available at: https://jsonplaceholder.typicode.com/ (Accessed: [tanggal akses]).
