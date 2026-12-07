import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:student_life_assistant/data/local_preferences_repository.dart';
import 'package:student_life_assistant/main.dart';
import 'package:student_life_assistant/models/user_preferences.dart';
import 'package:student_life_assistant/screens/preferences_screen.dart';

/// Repository yang gagal sekali, lalu berhasil, untuk menguji recovery path.
class _FlakyRepository extends LocalPreferencesRepository {
  bool _hasFailed = false;

  @override
  Future<UserPreferences> load() {
    if (!_hasFailed) {
      _hasFailed = true;
      return Future<UserPreferences>.error(Exception('gagal baca'));
    }
    return Future<UserPreferences>.value(
      const UserPreferences(dailyTargetMinutes: 45, reminderEnabled: true),
    );
  }
}

Widget _wrap(Widget child) => MaterialApp(home: child);

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  testWidgets('Preferensi terbuka dari Home dan menampilkan default', (
    tester,
  ) async {
    await tester.pumpWidget(const Step4App());
    await tester.dragUntilVisible(
      find.text('Preferensi Belajar'),
      find.byType(SingleChildScrollView),
      const Offset(0, -300),
    );
    await tester.tap(find.text('Preferensi Belajar'));
    await tester.pumpAndSettle();

    expect(find.text('30 menit per hari'), findsOneWidget);
    expect(find.byType(SwitchListTile), findsOneWidget);
  });

  testWidgets('Reactive UI: slider dan switch langsung mengubah tampilan', (
    tester,
  ) async {
    await tester.pumpWidget(_wrap(const PreferencesScreen()));
    await tester.pumpAndSettle();

    tester.widget<Slider>(find.byType(Slider)).onChanged!(90);
    await tester.pump();
    expect(find.text('90 menit per hari'), findsOneWidget);

    tester.widget<SwitchListTile>(find.byType(SwitchListTile)).onChanged!(true);
    await tester.pump();
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
      isTrue,
    );
  });

  testWidgets('Persistence: nilai tetap ada setelah widget dibuat ulang', (
    tester,
  ) async {
    await tester.pumpWidget(_wrap(const PreferencesScreen()));
    await tester.pumpAndSettle();

    tester.widget<Slider>(find.byType(Slider)).onChanged!(90);
    tester.widget<SwitchListTile>(find.byType(SwitchListTile)).onChanged!(true);
    await tester.pump();
    await tester.tap(find.text('Simpan Preferensi'));
    await tester.pumpAndSettle();
    expect(find.text('Preferensi tersimpan.'), findsOneWidget);

    // Simulasi aplikasi dibuka ulang: widget baru, penyimpanan yang sama.
    await tester.pumpWidget(_wrap(const SizedBox()));
    await tester.pumpWidget(_wrap(const PreferencesScreen()));
    await tester.pumpAndSettle();

    expect(find.text('90 menit per hari'), findsOneWidget);
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
      isTrue,
    );
  });

  testWidgets('Reset mengembalikan nilai default', (tester) async {
    await tester.pumpWidget(_wrap(const PreferencesScreen()));
    await tester.pumpAndSettle();

    tester.widget<Slider>(find.byType(Slider)).onChanged!(90);
    await tester.pump();
    await tester.tap(find.text('Simpan Preferensi'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Reset ke Default'));
    await tester.pumpAndSettle();

    expect(find.text('30 menit per hari'), findsOneWidget);
  });

  testWidgets('Error state menampilkan pesan dan tombol Coba lagi', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(PreferencesScreen(repository: _FlakyRepository())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Preferensi belum dapat dimuat.'), findsOneWidget);

    await tester.tap(find.text('Coba lagi'));
    await tester.pumpAndSettle();

    expect(find.text('45 menit per hari'), findsOneWidget);
  });
}
