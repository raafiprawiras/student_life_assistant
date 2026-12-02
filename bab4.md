1 

# **BAB IV** 

# **DARI SATU LAYAR MENUJU APLIKASI** 

_Responsive_ UI dan _Navigation_ 

_Running Project_ : Student Life Assistant 

Tugas • Jadwal • Profil → _Multi-Screen_ Application 

## **4.1 Posisi dalam** **_Learning Journey_** 

Bab 3 telah membentuk antarmuka Student Life Assistant dengan tiga fitur utama—Tugas, Jadwal, dan Profil. Pada Bab 4, ketiga fitur itu tidak lagi diperlakukan sebagai kumpulan komponen pada satu halaman. Aplikasi mulai memiliki _screen flow_ , beberapa halaman, perpindahan antarscreen, dan _layout_ yang menyesuaikan ruang yang tersedia. Perubahan ini menandai pergeseran dari kemampuan menyusun UI menuju kemampuan merancang pengalaman aplikasi. 

_Learning Journey_ : Bab 3: UI satu layar → Bab 4: _responsive_ / _adaptive_ + _multi-screen_ + _navigation_ + _passing data_ → Bab 5: _state_ + `async` + data lokal. 

## **4.2** **_Alignment_ OBE Bab 4** 

Tabel 4. 1 _Alignment_ OBE Bab 4 

|**Komponen**|**Bab 4**|
|---|---|
|CPMK|CPMK 1: UI interaktif, responsif, adaptif; jembatan ke<br>CPMK 2 melalui navigasi.|
|Sub-CPMK|Membangun UI responsif/adaptif dan navigasi.|
|Materi|_Responsive_/_adaptive_UI;_routing_;_passing data_.|
|Aktivitas|Case coding + PjBL;_Navigation & Screen Flow_|
||_Challenge_.|
|_Evidence_|E1 — UI adaptif dan navigasi berjalan.|



2 

Batas Belum membahas _state management_ , `async` , local data, REST API. 

## **4.3 Tujuan Pembelajaran** 

Setelah mempelajari bab ini, mahasiswa mampu: 

1. menjelaskan _responsive_ dan _adaptive_ UI serta membedakan tujuan keduanya; 

2. menganalisis kebutuhan _layout_ berdasarkan ruang yang tersedia, bukan sekadar jenis perangkat; 

3. menggunakan `MediaQuery.sizeOf` dan `LayoutBuilder` sesuai konteks; 

4. menjelaskan _screen_ , _route_ , _navigation stack_ , `push` , dan `pop` ; 

5. membangun navigasi antarscreen dengan `Navigator` dan `MaterialPageRoute` ; 

6. mengirim objek sederhana ke _screen_ tujuan melalui _constructor_ ; dan 

7. mengembangkan Student Life Assistant menjadi aplikasi _multi-screen_ yang _usable_ pada variasi ukuran tampilan. 

## **4.4 Ketika Satu Layar Tidak Lagi Cukup** 

Antarmuka yang baik pada satu emulator belum tentu tetap baik ketika ukuran jendela berubah. Kartu dapat terlalu rapat pada layar sempit, sementara pada layar lebar konten dapat meregang tanpa batas dan justru sulit dibaca. Di saat yang sama, menempatkan Tugas, Jadwal, Profil, dan seluruh detailnya pada satu layar akan membuat hierarki informasi semakin kabur. 

Bab ini menyelesaikan dua masalah tersebut secara bersamaan. Pertama, _layout_ harus merespons ruang yang benar-benar tersedia. Kedua, aplikasi harus memiliki alur perpindahan yang masuk akal ketika informasi dibagi ke beberapa _screen_ . Dengan demikian, _responsive_ UI dan _navigation_ bukan dua topik yang berdiri sendiri; keduanya membentuk pengalaman aplikasi yang lebih utuh. 

3 

Pertanyaan Pemantik: Jika pengguna memilih satu tugas, apakah detail tugas harus tetap berada di _dashboard_ ? Jika aplikasi dibuka pada _window_ yang lebih lebar, apakah semua komponen cukup diperbesar? 

## **4.5 Berpikir Berdasarkan Ruang yang Tersedia** 

Flutter menyusun _layout_ melalui _constraints_ yang diberikan _parent_ kepada _child_ . Karena itu, keputusan _layout_ sebaiknya dibuat dari ruang yang tersedia bagi _widget_ . Pendekatan ini lebih kuat daripada menebak bahwa perangkat adalah ' _phone_ ' atau ' _tablet_ ', karena sebuah aplikasi dapat berjalan pada _split screen_ , _foldable_ , _desktop_ , atau jendela yang dapat diubah ukurannya. 

`MediaQuery.sizeOf(context)` berguna ketika keputusan bergantung pada ukuran _window_ aplikasi. `LayoutBuilder` lebih tepat ketika sebuah bagian UI perlu mengetahui _constraints_ lokal yang diberikan _parent_ . Keduanya bukan pesaing; keduanya digunakan pada skala keputusan yang berbeda. 

Kode 4. 1 Membaca ukuran _window_ dengan `MediaQuery.sizeOf` 

```
final size = MediaQuery.sizeOf(context);
```

```
final isWide = size.width >= 700;
```

```
return Padding(
```

```
  padding: EdgeInsets.symmetric(
    horizontal: isWide ? 32 : 16,
    vertical: 16,
  ),
  child: content,
);
```

4 

Kode 4. 2 Mengambil keputusan _layout_ dari _constraints_ lokal `LayoutBuilder(` 

```
  builder: (context, constraints) {
    final isWide = constraints.maxWidth >= 700;
    return isWide
        ? const WideDashboard()
        : const CompactDashboard();
  },
)
```

Nilai 700 pada contoh adalah _breakpoint_ pembelajaran, bukan angka universal. _Breakpoint_ seharusnya dipilih berdasarkan kebutuhan konten: kapan susunan _compact_ mulai terasa sempit, dan kapan ruang tambahan cukup untuk _layout_ alternatif. 

## **4.6** **_Responsive_ dan** **_Adaptive_ UI** 

_Responsive_ design berfokus pada bagaimana elemen UI menyesuaikan diri agar muat pada ruang yang tersedia. _Adaptive_ design berfokus pada bagaimana aplikasi memilih susunan atau pola interaksi yang lebih sesuai agar tetap _usable_ . Sebuah aplikasi yang baik umumnya menggunakan keduanya. 

Tabel 4. 2 _Responsive_ dan _adaptive_ UI 

|**Aspek**|**_Responsive_**|**_Adaptive_**|
|---|---|---|
|Pertanyaan|Bagaimana UI tetap|Bentuk UI apa yang paling|
||_fit_?|_usable_?|
|Contoh Bab 4|Padding/kolom|`List` _compact_berubah menjadi|
||berubah|_grid_ _wide_|
|Dasar|_Available space_|_Available space_+ kebutuhan|
|||penggunaan|
|Tujuan|_Fit_|_Usable_|



5 

## **4.6.1** **_Abstract_ –** **_Measure_ –** **_Branch_** 

Strategi praktis yang digunakan adalah _Abstract–Measure–Branch_ . _Abstract_ berarti memisahkan data dan komponen yang dapat dipakai bersama. _Measure_ berarti membaca ruang yang tersedia. _Branch_ berarti memilih representasi UI yang sesuai. Pola ini menjaga perubahan _layout_ tetap terstruktur tanpa menggandakan seluruh aplikasi. 

_Mental Model_ : _ABSTRACT_ : apa yang tetap sama? → _MEASURE_ : berapa ruang yang tersedia? → _BRANCH_ : _layout_ mana yang paling tepat? 

## **4.7 Praktik 1 — Mengubah** **_Dashboard_ Menjadi** **_Responsive_** 

_Dashboard_ Bab 3 memiliki tiga fitur: Tugas, Jadwal, dan Profil. Pada Bab 4, ketiganya tetap dipertahankan, tetapi cara penyajiannya berubah. Pada ruang _compact_ , kartu ditampilkan vertikal. Pada ruang _wide_ , kartu dapat disusun dalam _grid_ tiga kolom. Konten dibatasi dengan `maxWidth` agar tidak melebar tanpa kendali. 

Kode 4. 3 _Dashboard compact_ dan _wide_ 

```
LayoutBuilder(
  builder: (context, constraints) {
    final isWide = constraints.maxWidth >= 700;
```

```
         return Center(
           child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth:
1100),
             child: Padding(
               padding: EdgeInsets.all(isWide ? 32 : 16),
               child: isWide
                   ? GridView.count(
                       crossAxisCount: 3,
                       children: cards,
                     )
                   : ListView(children: cards),
             ),
           ),
```

6 

```
    );
```

```
  },
```

```
)
```

Keputusan penting pada contoh ini bukan sekadar perubahan `ListView` menjadi `GridView` . Mahasiswa perlu dapat menjelaskan mengapa susunan tiga kolom lebih efektif ketika ruang mencukupi dan mengapa lebar konten tetap dibatasi. 

## **4.8 Dari Fitur Menuju** **_Screen Flow_** 

Ketika Tugas, Jadwal, dan Profil memiliki kebutuhan informasi yang berbeda, setiap fitur dapat memperoleh _screen_ sendiri. _Screen flow_ awal Student Life Assistant menjadi: Home → Tugas → Detail Tugas; Home → Jadwal → Detail Jadwal; dan Home → Profil. Alur ini sederhana, tetapi cukup untuk memperkenalkan struktur aplikasi _multi-screen_ . 

HOME → TUGAS → DETAIL TUGAS HOME → JADWAL → DETAIL JADWAL HOME → PROFIL 

Gambar 4. 1 _Screen Flow_ Student Life Assistant 

_Screen flow_ membantu mahasiswa memikirkan tujuan perpindahan sebelum menulis kode. Tombol atau kartu navigasi bukan tujuan; ia merupakan pintu menuju informasi atau aktivitas yang memang dibutuhkan pengguna. 

## **4.9** **`Route` dan** **_Navigation Stack_** 

Dalam Flutter, `Navigator` menampilkan _screen_ sebagai _stack_ dari `Route` . Ketika _route_ baru `di-push` , _route_ tersebut berada di atas _route_ sebelumnya. Ketika _route_ teratas `di-pop` , pengguna kembali ke _route_ sebelumnya. _Mental model stack_ menjelaskan perilaku tombol kembali dan membantu mahasiswa memahami riwayat navigasi. 

<u>[Home] → push(Tugas) → [Home, Tugas] → push(Detail) → [Home,</u> 

7 

Tugas, Detail] → pop() → [Home, Tugas] 

Gambar 4. 2 _Navigation Stack_ 

## **4.10 Navigasi Dasar dengan** **`Navigator`** 

Untuk kebutuhan Bab 4, `Navigator` dan `MaterialPageRoute` memberikan fondasi yang transparan. Mahasiswa dapat melihat langsung kapan _route_ dibuat, _screen_ mana yang dituju, dan bagaimana _route_ ditambahkan ke _stack_ . 

Kode 4. 4 Membuka `TaskScreen Navigator.of(context).push( MaterialPageRoute<void>( builder: (_) => const TaskScreen(), ), );` 

Kode 4. 5 Kembali ke _route_ sebelumnya `Navigator.of(context).pop();` 

_Named routes_ tidak dijadikan pola utama pada bab ini. Dokumentasi Flutter saat ini tidak merekomendasikannya untuk sebagian besar aplikasi. Kebutuhan _routing_ lebih kompleks—misalnya _deep linking_ dan sinkronisasi URL—dapat menggunakan `Router` atau _routing package_ , tetapi sengaja berada di luar cakupan Bab 4. 

## **4.11** **_Passing Data_ Antarhalaman** 

Saat pengguna memilih satu tugas, `DetailTaskScreen` harus mengetahui tugas mana yang dipilih. Cara yang jelas untuk kebutuhan sederhana adalah mengirim objek melalui _constructor_ . _Screen_ tujuan menyatakan data yang dibutuhkan, sedangkan _screen_ asal menyediakan data ketika membuat _route_ . 

8 

Kode 4. 6 _Screen_ tujuan menerima `TaskItem class TaskDetailScreen extends StatelessWidget { final TaskItem item; const TaskDetailScreen({ super.key, required this.item, }); @override Widget build(BuildContext context) { return Scaffold( appBar: AppBar(title: const Text('Detail Tugas')), body: Text(item.title), ); } }` Kode 4. 7 Mengirim item terpilih ke _screen_ detail `onTap: () { Navigator.of(context).push( MaterialPageRoute<void>( builder: (_) => TaskDetailScreen(item: item), ), ); }` 

Batas Konsep: _Passing data_ bukan _state management_ . Bab 4 hanya membawa konteks/data sederhana ke _screen_ tujuan. Perubahan _state_ , reactive UI, `async` , dan persistensi dibahas pada Bab 5. 

## **4.12** **`SafeArea` dan** **_Usability_ pada Variasi Perangkat** 

_Responsive_ UI tidak hanya berurusan dengan lebar. Konten juga perlu menghindari area yang dapat tertutup _status bar_ , _cutout_ , kamera, atau elemen sistem. `SafeArea` menggunakan informasi `MediaQuery` untuk memberi _inset_ 

9 

pada _child_ sehingga konten penting tidak terhalang. Pada Student Life Assistant, body _screen_ utama dan _screen_ detail dapat ditempatkan di dalam `SafeArea` . Kode 4. 8 Menggunakan `SafeArea` pada body `Scaffold( appBar: AppBar(title: const Text('Jadwal')), body: SafeArea( child: ListView( padding: const EdgeInsets.all(16), children: const [], ), ), )` 

## **4.13** **_Navigation & Screen Flow Challenge_** 

_Challenge_ Bab 4 meminta mahasiswa mengembangkan aplikasi yang sudah ada, bukan memulai _project_ baru. Tiga fitur Bab 3 tetap menjadi dasar. Mahasiswa kemudian mengubah _dashboard_ menjadi _responsive_ / _adaptive_ , memisahkan fitur ke beberapa _screen_ , menambahkan detail untuk Tugas dan Jadwal, serta mengirim data item yang dipilih. 

- a. _Dashboard_ menampilkan Tugas, Jadwal, dan Profil. 

- b. _Layout_ diuji pada sedikitnya dua lebar _window_ dan tetap _usable_ . 

- c. Tugas dan Jadwal memiliki _screen_ daftar serta _screen_ detail. 

- d. Profil berada pada _screen_ tersendiri. 

- e. `Navigator.push` dan `pop` bekerja sesuai _screen flow_ . 

- f. Data tugas/jadwal yang dipilih tampil benar pada _screen_ detail. 

- g. Mahasiswa dapat menjelaskan _breakpoint_ dan keputusan _layout_ . 

## **4.14** **_Running Project_ — Student Life Assistant** 

Setelah _challenge_ selesai, struktur logis _running project_ dapat dipisahkan menjadi models, data, screens, dan widgets. Pemisahan ini belum dimaksudkan sebagai arsitektur aplikasi `final` ; tujuannya menjaga kode Bab 4 mudah dibaca dan siap dikembangkan pada Bab 5. 

10 

Kode 4. 9 Struktur logis _running project_ Bab 4 

```
lib/
```

- `├─ main.dart ├─ data/` 

- `│  └─ sample_data.dart` 

- `├─ models/` 

- `│  ├─ task_item.dart` 

- `│  └─ schedule_item.dart` 

- `├─ screens/` 

- `│  ├─ home_screen.dart` 

- `│  ├─ task_screen.dart` 

- `│  ├─ task_detail_screen.dart` 

- `│  ├─ schedule_screen.dart` 

- `│  ├─ schedule_detail_screen.dart` 

- `│  └─ profile_screen.dart` 

- `└─ widgets/` 

- `└─ feature_card.dart` 



<!-- Start of picture text -->
lib<br>data<br>sample_data.dart<br>models<br>schedule_item.dart<br>task_item.dart<br>screens<br>home_screen.dart<br>profile_screen.dart<br>schedule_detail_screen..<br>schedule_screen.dart<br>task_detail_screen.dart<br>task_screen.dart<br>widgets<br>feature_card.dart<br>main.dart<br><!-- End of picture text -->

Data pada tahap ini tetap berupa _sample data_ lokal yang bersifat statis. Hal ini disengaja agar fokus tidak bergeser ke _state_ , _persistence_ , atau data eksternal. 

11 

## **4.15** **_Evidence_ dan Asesmen** 

Tabel 4. 3 _Evidence_ Bab 4 

|**_Evidence_**|**Bukti**|**Indikator**|**Catatan**|
|---|---|---|---|
|E1-A|_Dashboard_<br>_compact_&<br>_wide_|UI<br>adaptif/_usable_|≥2 lebar tampilan|
|E1-B|_Screen flow_|Alur jelas|Home–fitur–detail|
|E1-C|Demo<br>_navigation_|`push`/`pop`<br>berjalan|Kembali tanpa<br>kehilangan alur|
|E1-D|_Passing data_|Detail sesuai<br>pilihan|Data tidak di-_hard-_<br>_code_di detail|
|E1-E|_Repository_/<br>_commit_|Jejak<br>_engineering_|Perubahan Bab 4 dapat<br>ditelusuri|



## **4.16** **_Debugging Clinic_** 

Tabel 4. 4 _Debugging Clinic_ 

|**No**|**Gejala**|**Kemungkinan**<br>**sebab**|**Diagnosis**|
|---|---|---|---|
|1.|`RenderFlex`<br>_overflow_|Konten melebihi<br>ruang|Periksa`Row`/`Column`,<br>`Expanded`/`Flexible`,<br>scrolling|
|2.|_Layout_tidak<br>berubah|_Breakpoint_tidak<br>tercapai|Periksa<br>_constraints_.`maxWidth`saat<br>resize|
|3.|_Screen_tidak<br>terbuka|_Callback_/<br>`context`salah|Periksa`onTap`dan<br>`Navigator`|
|4.|Detail<br>menampilkan<br>item salah|Objek yang<br>dikirim salah|Periksa item pada_callback_|



12 

|5.|Konten terlalu|Tidak ada batas|Pertimbangkan|
|---|---|---|---|
||lebar|lebar|`ConstrainedBox`(`maxWidth`<br>)|



## **4.17 Praktik** **_Repository_** 

_Companion repository_ mempertahankan struktur LOCKED. _Running project_ berada di `app/student_life_assistant` , sedangkan contoh yang sengaja dibuat terisolasi ditempatkan di `examples/` . Naskah buku tidak disimpan di _companion repository_ . 

Kode 4. 10 Struktur _companion repository_ Bab 4 

```
app/
```

```
└─ student_life_assistant/
   ├─ lib/
   ├─ test/
   └─ pubspec.yaml
```

```
examples/
```

```
├─ bab04_responsive_layout/
└─ bab04_navigation_screen_flow/
```

Untuk verifikasi di _environment_ Flutter penulis, jalankan `flutter pub get` , `flutter analyze` , `flutter test` , dan `flutter run` . Uji _running project_ pada sedikitnya dua lebar _window_ . Pemeriksaan ini menjadi bagian _evidence engineering_ , bukan sekadar langkah teknis. 

## **4.18** **_Insight_ dan Batas Bab** 

_Responsive_ bukan berarti semua ukuran harus berbasis persentase, dan _adaptive_ bukan berarti membuat aplikasi terpisah untuk setiap perangkat. Keputusan yang baik berangkat dari ruang yang tersedia dan kebutuhan penggunaan. Demikian pula, _navigation_ tidak identik dengan _state management_ . Bab ini hanya membangun alur _screen_ dan membawa data sederhana antarscreen. 

13 

`StatefulWidget` , perubahan _state_ dan _rebuild_ , `Future` , `async/await` , `loading/error` _state_ , serta persistensi lokal sengaja tidak dibahas. Semua itu menjadi fokus Bab 5. Batas ini menjaga _learning journey_ tetap bertahap dan mencegah mahasiswa menghadapi terlalu banyak abstraksi sekaligus. 

## **4.19 Rangkuman** 

- a. Keputusan _layout_ sebaiknya didasarkan pada ruang yang tersedia. 

- b. _Responsive_ UI menekankan _fit_ ; _adaptive_ UI menekankan _usability_ . 

- c. `MediaQuery.sizeOf` membaca ukuran _window_ , sedangkan `LayoutBuilder` membaca _constraints_ lokal. 

- d. _Abstract–Measure–Branch_ membantu menyusun UI adaptif secara terstruktur. 

- e. `Navigator` mengelola `Route` sebagai _stack_ ; `push` menambah _route_ dan `pop` melepas _route_ teratas. 

- f. `MaterialPageRoute` cukup untuk fondasi navigasi sederhana Bab 4. 

- g. Data sederhana dapat dikirim ke _destination screen_ melalui _constructor_ . 

- h. Student Life Assistant berkembang dari UI satu layar menjadi aplikasi _multi-screen_ dengan Tugas, Jadwal, dan Profil. 

## **4.20 Latihan dan Evaluasi** 

## **4.20.1 Cek Pemahaman** 

1. Jelaskan perbedaan _responsive_ UI dan _adaptive_ UI. 

2. Kapan `MediaQuery.sizeOf` lebih tepat daripada `LayoutBuilder` ? 

3. Mengapa _breakpoint_ tidak boleh diperlakukan sebagai angka universal? 

4. Jelaskan _navigation stack_ menggunakan contoh Home → Tugas → Detail Tugas. 

5. Apa perbedaan _passing data_ dengan _state management_ ? 

14 

## **4.20.2 Analisis** 

Sebuah _dashboard_ menggunakan `Row` untuk tiga kartu dan mengalami _overflow_ pada _window_ sempit. Pada _window_ sangat lebar, kartu meregang hingga sulit dibaca. Jelaskan dua masalah tersebut dan usulkan perbaikan menggunakan konsep Bab 4. 

Gambarkan _screen flow_ untuk fitur Jadwal yang memiliki daftar mata kuliah dan detail jadwal. Tentukan data minimum yang perlu dikirim ke _screen_ detail. 

## **4.20.3 Tugas Praktik —** **_Evidence_ E1** 

Kembangkan Student Life Assistant menjadi _multi-screen_ application. Pertahankan fitur Tugas, Jadwal, dan Profil; tambahkan detail Tugas/Jadwal; implementasikan _responsive_ / _adaptive dashboard_ ; dan dokumentasikan pengujian pada sedikitnya dua lebar _window_ . 

Tabel 4. 5 Rubrik ringkas 

|**No**|**Aspek**|**Bobot**<br>**relatif**|**Kriteria**|
|---|---|---|---|
|1.|_Responsive_/<br>_adaptive_UI|30%|_Usable_pada ≥2 kondisi;<br>keputusan dapat dijelaskan|
|2.|_Navigation_|25%|_Screen flow_dan`push`/`pop`<br>berfungsi|
|3.|_Passing data_|20%|Detail menerima item yang<br>benar|
|4.|Struktur kode|15%|_Screen_/_widget_terorganisasi|
|5.|_Evidence_&|10%|Repo, screenshot, dan|
||penjelasan||argumentasi tersedia|



## **4.21 Refleksi dan Jembatan ke Bab 5** 

Kini Student Life Assistant telah memiliki beberapa _screen_ dan mampu membawa data dari _screen_ asal ke _screen_ tujuan. Namun data tersebut masih statis. Apa yang terjadi jika pengguna ingin menandai tugas selesai dan 

15 

perubahan harus langsung terlihat? Bagaimana jika proses membutuhkan waktu? Bagaimana agar data tetap ada setelah aplikasi ditutup? Pertanyaan tersebut tidak lagi dapat diselesaikan hanya dengan _passing data_ . Bab 5 akan memperkenalkan _state_ , asynchronous programming, dan data lokal. 

16 

# **DAFTAR PUSTAKA** 

Flutter (2026a) _Adaptive and responsive design in Flutter_ . Available at: https://docs.flutter.dev/ui/adaptive-responsive (Accessed: [tanggal akses]). Flutter (2026b) _Best practices for adaptive design_ . Available at: https://docs.flutter.dev/ui/adaptive-responsive/best-practices (Accessed: [tanggal akses]). Flutter (2026c) _General approach to adaptive apps_ . Available at: https://docs.flutter.dev/ui/adaptive-responsive/general (Accessed: [tanggal akses]). 

Flutter (2026d) _Navigation and routing_ . Available at: https://docs.flutter.dev/ui/navigation (Accessed: [tanggal akses]). Flutter (2026e) _SafeArea & MediaQuery_ . Available at: https://docs.flutter.dev/ui/adaptive-responsive/safearea-mediaquery (Accessed: [tanggal akses]). Flutter (2026f) _Send data to a new screen_ . Available at: https://docs.flutter.dev/cookbook/navigation/passing-data (Accessed: [tanggal akses]). 

17 

# **LAMPIRAN** 

## **Catatan Produksi,** **_Review_ , dan Verifikasi** 

## **_Review_ Pedagogis** 

- a. Tujuan pembelajaran terukur dan langsung terhubung dengan praktik. 

- b. _Learning journey_ meneruskan UI Bab 3 menuju aplikasi _multi-screen_ . 

- c. _Challenge_ menggunakan _running project_ yang sama, bukan mini- _project_ terpisah. 

- d. _Evidence_ mengukur UI adaptif, _navigation_ , _passing data_ , dan kemampuan menjelaskan keputusan. 

## **_Review_ Akademik/Teknis** 

- a. _Responsive_ / _adaptive_ mengikuti terminologi dokumentasi resmi Flutter. 

- b. Keputusan _layout_ menggunakan _available space_ ; tidak bergantung pada label _phone_ / _tablet_ . 

- c. `Navigator` + `MaterialPageRoute` digunakan untuk navigasi sederhana. 

- d. _Named routes_ tidak dijadikan pola utama; _routing_ lanjutan berada di luar _scope_ . 

- e. _State management_ , `async` , _persistence_ , dan REST API tidak masuk Bab 4. 

## **_Review_ Editorial dan Produksi** 

- a. Istilah _screen_ , _route_ , _navigation_ , _responsive_ , dan _adaptive_ digunakan konsisten. 

- b. Kode hanya ditampilkan ketika membantu konsep atau _running project_ . 

- c. Tabel dan diagram tekstual memiliki fungsi pedagogis. 

- d. Referensi dibatasi pada dokumentasi resmi dan dapat diverifikasi. 

18 

## **Verifikasi** **_Companion Repository_** 

Paket companion Bab 4 telah dibuat dengan struktur `app/student_life_assistant` dan `examples/` . Pemeriksaan struktural pada file Dart lulus. Runtime produksi dokumen ini tidak menyediakan Flutter SDK, sehingga klaim `flutter analyze/test/run` tidak dibuat. Empat perintah tersebut dicantumkan sebagai _quality gate_ yang wajib dijalankan pada _environment_ Flutter penulis sebelum _repository_ ditandai VERIFIED. 

NASKAH: CONTENT LOCKED v1.1 

_COMPANION REPOSITORY_ : STRUCTURE VERIFIED; menunggu `flutter analyze/test/run` pada _environment_ penulis untuk status CODE VERIFIED. 

