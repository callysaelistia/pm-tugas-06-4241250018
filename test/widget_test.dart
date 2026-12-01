import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pm_tugas_06_4241250018/main.dart';

void main() {
  testWidgets('Membuka detail destinasi dari daftar', (tester) async {
    await tester.pumpWidget(const WisataSumutApp());
    expect(find.text('Danau Toba & Pulau Samosir'), findsOneWidget);

    await tester.tap(find.text('Danau Toba & Pulau Samosir'));
    await tester.pumpAndSettle();

    expect(find.text('Danau & Alam'), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);
  });
}