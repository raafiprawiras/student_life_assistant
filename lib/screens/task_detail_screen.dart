import 'package:flutter/material.dart';

import '../models/task_item.dart';

/// Screen tujuan: menyatakan data yang dibutuhkan (TaskItem) melalui
/// constructor. Data TIDAK di-hard-code di sini.
class TaskDetailScreen extends StatelessWidget {
  final TaskItem item;

  const TaskDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Tugas')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(item.title, style: textTheme.headlineSmall),
                const SizedBox(height: 16),
                _InfoRow(icon: Icons.book_outlined, label: 'Mata kuliah', value: item.course),
                _InfoRow(icon: Icons.event_outlined, label: 'Deadline', value: item.deadline),
                _InfoRow(icon: Icons.flag_outlined, label: 'Prioritas', value: item.priority),
                _InfoRow(
                  icon: Icons.check_circle_outline,
                  label: 'Status',
                  value: item.isDone ? 'Selesai' : 'Belum selesai',
                ),
                const Divider(height: 32),
                Text('Deskripsi', style: textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(item.description, style: textTheme.bodyLarge),
                const SizedBox(height: 32),
                // POP: kembali ke route sebelumnya (Daftar Tugas).
                FilledButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali ke Daftar Tugas'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 12),
          SizedBox(width: 110, child: Text(label)),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
