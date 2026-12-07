import 'package:flutter/material.dart';

import 'preferences_screen.dart';

/// Ringkasan jawaban latihan Bab 5 agar dapat ditunjukkan langsung di emulator.
class Bab5AnswersScreen extends StatelessWidget {
  const Bab5AnswersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jawaban Bab 5')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 850),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const _Answer(
                  title: 'Pemahaman Konsep',
                  points: [
                    '1. UI = f(state) berarti tampilan dibangun dari nilai state saat ini. State berubah, deskripsi UI ikut berubah; kita tidak menyuruh widget mengubah label satu per satu.',
                    '2. Mengubah field tanpa setState() membuat nilai di memori berubah, tetapi framework tidak dijadwalkan membangun ulang widget, sehingga layar masih memakai data lama.',
                    '3. StatefulWidget adalah konfigurasi immutable yang dapat dibuat ulang. Objek State memegang data mutable dan hidup selama elemen widget berada di tree.',
                    '4. Callback setState() harus sinkron karena fungsinya menandai perubahan lalu menjadwalkan rebuild. Await di dalamnya membuat perubahan terjadi setelah callback selesai, sehingga kerangka waktu state menjadi kabur.',
                    '5. Future<T> merepresentasikan hasil operasi yang belum selesai dan akan menghasilkan nilai T atau error di masa depan.',
                    '6. Loading dan error adalah keadaan UI yang nyata. Tanpa keduanya pengguna tidak tahu apakah aplikasi bekerja, gagal, atau memang kosong.',
                    '7. State di memori hilang ketika proses aplikasi berakhir. Data persisten ditulis ke penyimpanan, sehingga tersedia lagi pada sesi berikutnya.',
                    '8. shared_preferences menyimpan data tanpa enkripsi khusus dan mudah dibaca dari sandbox aplikasi. Password dan token harus memakai secure storage.',
                  ],
                ),
                const SizedBox(height: 20),
                const _Answer(
                  title: 'Analisis Kode',
                  points: [
                    '9. UI tidak berubah karena nilai diubah di luar setState(). Perbaikan minimal: setState(() { _dailyTargetMinutes = 90; });',
                    '10. setState(() async { ... }) salah karena callback harus sinkron. Pola yang lebih tepat: set _isSaving = true di dalam setState, await repository.save(value) di luar, lalu setState(() { _isSaving = false; }) setelah cek mounted.',
                  ],
                ),
                const SizedBox(height: 20),
                _Answer(
                  title: 'Praktik · Make It Persistent',
                  points: const [
                    'Fitur baru: Preferensi Belajar dengan sliding target harian (int) dan switch pengingat (bool), keduanya tipe berbeda seperti diminta soal nomor 11.',
                    'Perubahan state langsung tercermin: teks target dan posisi switch berubah seketika sebelum disimpan.',
                    'Proses async: tombol Simpan menyimpan lewat LocalPreferencesRepository dalam Future dengan indikator saving, dan pembacaan awal memakai loading state.',
                    'Recovery path: bila load atau save gagal, layar menampilkan pesan kesalahan serta tombol Coba lagi. Reset ke Default memulihkan data ke kondisi awal.',
                    'Persistence: nilai bertahan setelah aplikasi ditutup total dan dibuka kembali karena ditulis ke shared_preferences.',
                  ],
                  footer: FilledButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const PreferencesScreen(),
                      ),
                    ),
                    icon: const Icon(Icons.tune),
                    label: const Text('Buka Preferensi Belajar'),
                  ),
                ),
                const SizedBox(height: 20),
                const _Answer(
                  title: 'Code Defense · Alur State ke Persistence',
                  points: [
                    'Aksi pengguna: Slider atau Switch memanggil _updateDailyTarget atau _updateReminder.',
                    'Perubahan state: setState() membentuk UserPreferences baru dengan copyWith(), lalu UI dibangun ulang.',
                    'Penyimpanan: tombol Simpan memanggil _save(), menandai _isSaving, lalu await _repository.save(_preferences).',
                    'Repository: LocalPreferencesRepository menulis dua key lewat SharedPreferencesAsync.',
                    'Rebuild: setelah Future selesai, setState() mematikan indikator dan SnackBar konfirmasi tampil.',
                    'File bukti: lib/models/user_preferences.dart, lib/data/local_preferences_repository.dart, lib/screens/preferences_screen.dart.',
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
  final Widget? footer;

  const _Answer({required this.title, required this.points, this.footer});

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
            if (footer != null) ...[const SizedBox(height: 4), footer!],
          ],
        ),
      ),
    );
  }
}
