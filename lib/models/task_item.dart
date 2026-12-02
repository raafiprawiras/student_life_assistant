/// Model data untuk satu tugas kuliah.
///
/// Pada Bab 4 data masih statis (tidak berubah saat aplikasi berjalan),
/// sehingga semua field bersifat final.
class TaskItem {
  final String id;
  final String title;
  final String course;
  final String deadline;
  final String priority;
  final String description;
  final bool isDone;

  const TaskItem({
    required this.id,
    required this.title,
    required this.course,
    required this.deadline,
    required this.priority,
    required this.description,
    this.isDone = false,
  });
}
