import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../models/task_item.dart';
import 'task_detail_screen.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  Color _priorityColor(String priority) {
    switch (priority) {
      case 'Tinggi':
        return Colors.red.shade700;
      case 'Sedang':
        return Colors.orange.shade800;
      default:
        return Colors.green.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tugas')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: sampleTasks.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final TaskItem item = sampleTasks[index];
                return Card(
                  child: ListTile(
                    leading: Icon(
                      item.isDone
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: item.isDone ? Colors.green : null,
                    ),
                    title: Text(item.title),
                    subtitle: Text('${item.course}\n${item.deadline}'),
                    isThreeLine: true,
                    trailing: Text(
                      item.priority,
                      style: TextStyle(
                        color: _priorityColor(item.priority),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // PASSING DATA: objek item yang dipilih dikirim lewat
                    // constructor TaskDetailScreen.
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => TaskDetailScreen(item: item),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
