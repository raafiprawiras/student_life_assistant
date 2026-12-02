import '../models/schedule_item.dart';
import '../models/task_item.dart';

/// Sample data lokal yang bersifat statis.
/// Sengaja belum memakai state, database, atau API (materi Bab 5).

const List<TaskItem> sampleTasks = [
  TaskItem(
    id: 'T01',
    title: 'Laporan Praktikum Bab 4',
    course: 'Pemrograman Mobile',
    deadline: 'Senin, 7 Des 2026 - 23.59',
    priority: 'Tinggi',
    description:
        'Membuat Student Life Assistant menjadi aplikasi multi-screen, '
        'menguji tampilan pada dua lebar window, lalu menyusun laporan '
        'beserta screenshot.',
  ),
  TaskItem(
    id: 'T02',
    title: 'Kuis ERD dan Normalisasi',
    course: 'Basis Data',
    deadline: 'Rabu, 9 Des 2026 - 10.00',
    priority: 'Sedang',
    description:
        'Mempelajari materi ERD, relasi antar-entitas, dan normalisasi '
        'sampai bentuk 3NF untuk kuis di kelas.',
  ),
  TaskItem(
    id: 'T03',
    title: 'Makalah Etika Profesi',
    course: 'Etika Profesi TI',
    deadline: 'Jumat, 11 Des 2026 - 17.00',
    priority: 'Rendah',
    description:
        'Menulis makalah 5 halaman tentang etika penggunaan data pribadi '
        'dalam aplikasi mobile.',
    isDone: true,
  ),
];

const List<ScheduleItem> sampleSchedules = [
  ScheduleItem(
    id: 'J01',
    courseName: 'Pemrograman Mobile',
    day: 'Senin',
    time: '08.00 - 10.30',
    room: 'Lab Komputer 2',
    lecturer: 'Dosen Pengampu Mobile',
    notes: 'Bawa laptop dengan Flutter SDK yang sudah terpasang.',
  ),
  ScheduleItem(
    id: 'J02',
    courseName: 'Basis Data',
    day: 'Rabu',
    time: '10.00 - 12.30',
    room: 'Ruang B.204',
    lecturer: 'Dosen Pengampu Basis Data',
    notes: 'Kuis ERD di awal pertemuan.',
  ),
  ScheduleItem(
    id: 'J03',
    courseName: 'Etika Profesi TI',
    day: 'Jumat',
    time: '13.00 - 14.40',
    room: 'Ruang C.101',
    lecturer: 'Dosen Pengampu Etika',
    notes: 'Pengumpulan makalah dalam bentuk PDF.',
  ),
];

/// Data profil mahasiswa (ganti dengan data Anda sendiri).
class StudentProfile {
  final String name;
  final String nim;
  final String major;
  final String semester;
  final String email;

  const StudentProfile({
    required this.name,
    required this.nim,
    required this.major,
    required this.semester,
    required this.email,
  });
}

const StudentProfile sampleProfile = StudentProfile(
  name: 'Devi Himawan Puspita',
  nim: '32602400013',
  major: 'Teknik Informatika',
  semester: 'Semester 5',
  email: 'devihmpsta@gmail.com',
);
