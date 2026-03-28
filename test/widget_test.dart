import 'package:flutter_test/flutter_test.dart';
import 'package:serverwhiz_flutter/app/serverwhiz_app.dart';

void main() {
  testWidgets('app boots into ServerWhiz shell', (tester) async {
    await tester.pumpWidget(const ServerWhizApp());

    expect(find.text('Status'), findsWidgets);
    expect(find.text('Pods'), findsOneWidget);
    expect(find.text('Snippets'), findsOneWidget);
    expect(find.text('Servers'), findsOneWidget);
  });
}
