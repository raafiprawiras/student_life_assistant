import 'package:flutter_test/flutter_test.dart';
import 'package:student_life_assistant/main.dart';

void main() {
  testWidgets('menampilkan halaman Student Profile', (tester) async {
    await tester.pumpWidget(const Step1App());

    expect(find.text('Student Profile'), findsOneWidget);
    expect(find.text('Konten akan\nditambahkan'), findsOneWidget);
  });
}
