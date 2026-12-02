import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:student_life_assistant/main.dart';

void main() {
  testWidgets('Home menampilkan fitur utama Bab 4',
      (tester) async {
    await tester.pumpWidget(const Step4App());
    expect(find.text('Student Life Assistant'), findsOneWidget);
    expect(find.text('Tugas'), findsOneWidget);
    expect(find.text('Jadwal'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);
  });

  testWidgets('Layout compact pada lebar 400 px', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const Step4App());
    expect(find.textContaining('Mode Compact'), findsOneWidget);
    expect(find.byType(GridView), findsNothing);
  });

  testWidgets('Layout wide pada lebar 1200 px', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const Step4App());
    expect(find.textContaining('Mode Wide'), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
  });

  testWidgets('Push ke Detail Tugas membawa data yang benar, lalu pop',
      (tester) async {
    await tester.pumpWidget(const Step4App());

    // Home -> Tugas
    await tester.tap(find.text('Tugas'));
    await tester.pumpAndSettle();
    expect(find.text('Daftar Tugas'), findsOneWidget);

    // Tugas -> Detail Tugas (item kedua)
    await tester.tap(find.text('Kuis ERD dan Normalisasi'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Tugas'), findsOneWidget);
    expect(find.text('Basis Data'), findsOneWidget);

    // pop -> kembali ke Daftar Tugas
    await tester.tap(find.text('Kembali ke Daftar Tugas'));
    await tester.pumpAndSettle();
    expect(find.text('Daftar Tugas'), findsOneWidget);
  });

  testWidgets('Jadwal detail menerima item terpilih', (tester) async {
    await tester.pumpWidget(const Step4App());
    await tester.tap(find.text('Jadwal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pemrograman Mobile'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Jadwal'), findsOneWidget);
    expect(find.text('Lab Komputer 2'), findsOneWidget);
  });

  testWidgets('Home membuka jawaban Bab 4', (tester) async {
    await tester.pumpWidget(const Step4App());
    await tester.dragUntilVisible(
      find.text('Jawaban Bab 4'),
      find.byType(SingleChildScrollView),
      const Offset(0, -300),
    );
    await tester.tap(find.text('Jawaban Bab 4'));
    await tester.pumpAndSettle();
    expect(find.text('4.20.1 · Cek Pemahaman'), findsOneWidget);
  });
}
