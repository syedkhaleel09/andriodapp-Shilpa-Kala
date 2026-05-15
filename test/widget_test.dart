import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shilpa_kala_flutter/main.dart';

void main() {
  testWidgets('shows Shilpa Kalla gallery home', (tester) async {
    await tester.pumpWidget(const ShilpaKalaApp());

    expect(find.text('Shilpa Kalla'), findsOneWidget);
    expect(find.text('Traditional artisan gallery'), findsOneWidget);
    expect(find.text('Featured Artwork'), findsOneWidget);

    await tester.drag(find.byType(Scrollable).first, const Offset(0, -500));
    await tester.pumpAndSettle();

    expect(find.text('Gallery'), findsOneWidget);
    expect(find.text('20 items'), findsOneWidget);
  });
}
