import 'package:flutter/material.dart';

void main() => runApp(const Step2App());

/// Step 2 - Informasi: avatar + Card berisi data profil default.
class Step2App extends StatelessWidget {
  const Step2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Profile',
      theme: ThemeData(useMaterial3: true),
      home: const Step2Page(),
    );
  }
}

class Step2Page extends StatelessWidget {
  const Step2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu),
        ),
        title: const Text('Student Profile'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 44,
              backgroundColor: Colors.black12,
              child: Icon(Icons.person_outline, size: 56),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.person_outline),
                  title: Text('Nama Mahasiswa'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.badge_outlined),
                  title: Text('NIM'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.school_outlined),
                  title: Text('Program Studi'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
