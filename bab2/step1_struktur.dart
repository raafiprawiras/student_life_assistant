import 'package:flutter/material.dart';

void main() => runApp(const Step1App());

/// Step 1 - Struktur: MaterialApp, Scaffold, AppBar.
/// Belum ada konten, hanya kerangka layar.
class Step1App extends StatelessWidget {
  const Step1App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Profile',
      theme: ThemeData(useMaterial3: true),
      home: const Step1Page(),
    );
  }
}

class Step1Page extends StatelessWidget {
  const Step1Page({super.key});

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
      body: Center(
        child: Container(
          width: 260,
          height: 160,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text(
            'Konten akan\nditambahkan',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
