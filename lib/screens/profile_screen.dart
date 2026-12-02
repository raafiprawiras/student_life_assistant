import 'package:flutter/material.dart';

import '../data/sample_data.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const profile = sampleProfile;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const Center(
                  child: CircleAvatar(
                    radius: 48,
                    child: Icon(Icons.person, size: 48),
                  ),
                ),
                const SizedBox(height: 16),
                Center(child: Text(profile.name, style: textTheme.headlineSmall)),
                Center(child: Text(profile.nim, style: textTheme.bodyLarge)),
                const SizedBox(height: 24),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.school_outlined),
                        title: const Text('Program Studi'),
                        subtitle: Text(profile.major),
                      ),
                      ListTile(
                        leading: const Icon(Icons.timeline),
                        title: const Text('Semester'),
                        subtitle: Text(profile.semester),
                      ),
                      ListTile(
                        leading: const Icon(Icons.email_outlined),
                        title: const Text('Email'),
                        subtitle: Text(profile.email),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
