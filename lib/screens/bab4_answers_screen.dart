import 'package:flutter/material.dart';

/// Ringkasan jawaban latihan Bab 4 agar dapat ditunjukkan langsung di emulator.
class Bab4AnswersScreen extends StatelessWidget {
  const Bab4AnswersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jawaban Bab 4')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 850),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: const [
                _Answer(
                  title: '4.20.1 · Cek Pemahaman',
                  points: [
                    '1. Responsive UI menyesuaikan ukuran dan posisi elemen agar muat. Adaptive UI memilih susunan atau interaksi yang paling usable.',
                    '2. MediaQuery.sizeOf cocok untuk keputusan berdasarkan ukuran window aplikasi. LayoutBuilder cocok untuk constraints lokal sebuah widget.',
                    '3. Breakpoint bergantung pada konten dan ruang minimum agar tetap terbaca. Angka 700 px hanya breakpoint pembelajaran proyek ini.',
                    '4. Home membuka Tugas dengan push. Tugas membuka Detail Tugas dengan push. Stack berisi Home, Tugas, Detail. Pop menutup Detail dan kembali ke Tugas.',
                    '5. Passing data mengirim objek ke screen tujuan. State management mengatur perubahan data dan rebuild UI; itu di luar cakupan Bab 4.',
                  ],
                ),
                SizedBox(height: 20),
                _Answer(
                  title: '4.20.2 · Analisis',
                  points: [
                    'Row tiga kartu overflow pada window sempit karena lebar tiap kartu terlalu kecil. Pada window sangat lebar, kartu tanpa batas melebar dan sulit dibaca.',
                    'Gunakan LayoutBuilder. Di bawah breakpoint, tampilkan ListView vertikal. Pada ruang cukup, tampilkan GridView tiga kolom. Batasi lebar konten dengan ConstrainedBox.',
                    'Screen flow Jadwal: Home - Jadwal - Detail Jadwal. Push membuka daftar dan detail; pop kembali ke screen sebelumnya.',
                    'Kirim objek ScheduleItem terpilih melalui constructor. Data minimum: nama mata kuliah, hari, waktu, ruang, dosen, dan catatan yang tampil di detail.',
                  ],
                ),
                SizedBox(height: 20),
                _Answer(
                  title: 'Praktik · Evidence E1',
                  points: [
                    'Dashboard compact: daftar vertikal. Dashboard wide: grid tiga kolom. Breakpoint proyek: 700 px, batas konten 1100 px.',
                    'Alur yang diuji: Home - Tugas - Detail Tugas, Home - Jadwal - Detail Jadwal, Home - Profil. Detail menampilkan objek yang dipilih.',
                    'Screenshot: compact, wide, detail tugas, detail jadwal, profil, dan halaman jawaban.',
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Answer extends StatelessWidget {
  final String title;
  final List<String> points;

  const _Answer({required this.title, required this.points});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: textTheme.titleLarge),
            const SizedBox(height: 12),
            for (final point in points) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(point, style: textTheme.bodyLarge),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
