import 'package:flutter/material.dart';

import '../models/schedule_item.dart';

class ScheduleDetailScreen extends StatelessWidget {
  final ScheduleItem item;

  const ScheduleDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Jadwal')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(item.courseName, style: textTheme.headlineSmall),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.today_outlined),
                  title: const Text('Hari'),
                  subtitle: Text(item.day),
                ),
                ListTile(
                  leading: const Icon(Icons.schedule),
                  title: const Text('Jam'),
                  subtitle: Text(item.time),
                ),
                ListTile(
                  leading: const Icon(Icons.meeting_room_outlined),
                  title: const Text('Ruang'),
                  subtitle: Text(item.room),
                ),
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: const Text('Dosen'),
                  subtitle: Text(item.lecturer),
                ),
                ListTile(
                  leading: const Icon(Icons.notes),
                  title: const Text('Catatan'),
                  subtitle: Text(item.notes),
                ),
                const SizedBox(height: 24),
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali ke Jadwal'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
