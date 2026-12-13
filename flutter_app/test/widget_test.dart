import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:studygenie/main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

void main() {
  testWidgets('Empty question is rejected', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const StudyGenie());
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Ask StudyGenie'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter a study question.'), findsOneWidget);
  });
  testWidgets('Saved session is restored and cleared', (tester) async {
    SharedPreferences.setMockInitialValues({
      'studygenie.session.v1': jsonEncode([{'question':'What is AI?', 'answer':'Artificial intelligence'}])
    });
    await tester.pumpWidget(const StudyGenie());
    await tester.pumpAndSettle();
    expect(find.text('What is AI?'), findsOneWidget);
    await tester.tap(find.text('Clear session'));
    await tester.pumpAndSettle();
    expect(find.text('What is AI?'), findsNothing);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('studygenie.session.v1'), '[]');
  });
}
