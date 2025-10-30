import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:{{project_name.snakeCase()}}/feature/view/app.dart';

void main() {
  testWidgets('counter increments when button tapped', (tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.text('Increment'));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
  });
});
