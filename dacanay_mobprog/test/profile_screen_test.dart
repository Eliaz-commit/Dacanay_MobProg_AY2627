import 'package:dacanay_mobprog/main.dart';
import 'package:dacanay_mobprog/widgets/media_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Profile navigation opens all three tabs', (tester) async {
    await tester.pumpWidget(const Elibook());

    await tester.tap(find.byIcon(Icons.person).last);
    await tester.pumpAndSettle();

    expect(find.text('Elijah Ashby Dacanay'), findsWidgets);
    expect(find.text('Posts'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Photos'), findsOneWidget);

    await tester.tap(find.text('Follow'));
    await tester.pump();
    expect(find.text('Following'), findsOneWidget);

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text('INF241 Mobile Programming'), findsOneWidget);

    await tester.tap(find.text('Photos'));
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsOneWidget);
  });

  testWidgets('Empty and missing images show a fallback', (tester) async {
    Future<void> showImage(String? source) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 100,
              height: 100,
              child: MediaImage(source: source, fallbackLabel: '?'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('?'), findsOneWidget);
    }

    await showImage('');
    await showImage('assets/images/missing.png');
  });
}
