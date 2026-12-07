import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../widgets/feature_card.dart';
import 'bab4_answers_screen.dart';
import 'bab5_answers_screen.dart';
import 'preferences_screen.dart';
import 'profile_screen.dart';
import 'schedule_screen.dart';
import 'task_screen.dart';

/// Breakpoint pembelajaran Bab 4.
const double kWideBreakpoint = 700;

/// Batas lebar konten agar kartu tidak meregang pada window sangat lebar.
const double kMaxContentWidth = 1100;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ABSTRACT: kartu fitur dipakai di layout compact dan wide.
    final cards = <Widget>[
      FeatureCard(
        icon: Icons.assignment_outlined,
        title: 'Tugas',
        subtitle: '${sampleTasks.length} tugas aktif, cek deadline terdekat',
        color: const Color(0xFF2E5AAC),
        onTap: () => Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => const TaskScreen())),
      ),
      FeatureCard(
        icon: Icons.calendar_month_outlined,
        title: 'Jadwal',
        subtitle: '${sampleSchedules.length} mata kuliah minggu ini',
        color: const Color(0xFF1B8A5A),
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute<void>(builder: (_) => const ScheduleScreen())),
      ),
      FeatureCard(
        icon: Icons.person_outline,
        title: 'Profil',
        subtitle: 'Data diri mahasiswa',
        color: const Color(0xFFB4631A),
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute<void>(builder: (_) => const ProfileScreen())),
      ),
      FeatureCard(
        icon: Icons.tune,
        title: 'Preferensi Belajar',
        subtitle: 'Target harian & pengingat, data tersimpan permanen',
        color: const Color(0xFF1565C0),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const PreferencesScreen()),
        ),
      ),
      FeatureCard(
        icon: Icons.menu_book_outlined,
        title: 'Jawaban Bab 4',
        subtitle: 'Cek pemahaman, analisis, dan evidence',
        color: const Color(0xFF6A3FA0),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const Bab4AnswersScreen()),
        ),
      ),
      FeatureCard(
        icon: Icons.storage_outlined,
        title: 'Jawaban Bab 5',
        subtitle: 'State, async, persistence, dan evidence',
        color: const Color(0xFF00695C),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const Bab5AnswersScreen()),
        ),
      ),
    ];

    // MEASURE (skala window): MediaQuery.sizeOf membaca ukuran window aplikasi.
    final windowWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(title: const Text('Student Life Assistant')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // MEASURE (skala lokal): constraints dari parent.
            final isWide = constraints.maxWidth >= kWideBreakpoint;

            final header = _DashboardHeader(
              isWide: isWide,
              windowWidth: windowWidth,
            );

            // BRANCH: pilih representasi UI sesuai ruang yang tersedia.
            final Widget content = isWide
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      header,
                      const SizedBox(height: 24),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: cards.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              // 285 cukup untuk 3 baris subtitle; 250 memicu overflow.
                              mainAxisExtent: 285,
                            ),
                        itemBuilder: (_, i) => cards[i],
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      header,
                      const SizedBox(height: 16),
                      for (final card in cards) ...[
                        card,
                        const SizedBox(height: 12),
                      ],
                    ],
                  );

            return SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: kMaxContentWidth),
                  child: Padding(
                    padding: EdgeInsets.all(isWide ? 32 : 16),
                    child: content,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  final bool isWide;
  final double windowWidth;

  const _DashboardHeader({required this.isWide, required this.windowWidth});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Halo, ${sampleProfile.name}!',
          style: isWide ? textTheme.headlineMedium : textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        Text(
          'Apa yang ingin kamu kerjakan hari ini?',
          style: textTheme.bodyLarge,
        ),
        const SizedBox(height: 12),
        // Label bantu untuk evidence: menunjukkan mode layout yang aktif.
        Chip(
          avatar: Icon(
            isWide ? Icons.view_column : Icons.view_agenda,
            size: 18,
          ),
          label: Text(
            'Mode ${isWide ? 'Wide (grid 3 kolom)' : 'Compact (list)'}'
            ' - lebar ${windowWidth.toStringAsFixed(0)} px',
          ),
        ),
      ],
    );
  }
}
