import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../models/schedule_item.dart';
import 'schedule_detail_screen.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jadwal Kuliah')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: sampleSchedules.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final ScheduleItem item = sampleSchedules[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(item.day.substring(0, 3)),
                    ),
                    title: Text(item.courseName),
                    subtitle: Text('${item.time} - ${item.room}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ScheduleDetailScreen(item: item),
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
