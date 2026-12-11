import 'package:dacanay_mobprog/main.dart';
import 'package:dacanay_mobprog/screens/detail_screen.dart';
import 'package:dacanay_mobprog/widgets/custom_info.dart';
import 'package:dacanay_mobprog/widgets/media_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  void usePhoneSize(WidgetTester tester, {double width = 412}) {
    tester.view.physicalSize = Size(width, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('named post routes keep feed and detail like toggles in sync', (
    tester,
  ) async {
    usePhoneSize(tester);
    await tester.pumpWidget(const Elibook());
    await tester.pumpAndSettle();

    await tester.tap(
      find.text('Mentally on sem break. Physically in the attendance sheet.'),
    );
    await tester.pumpAndSettle();

    final detailFinder = find.byType(DetailScreen);
    final detail = tester.widget<DetailScreen>(detailFinder);
    expect(
      ModalRoute.of(tester.element(detailFinder))!.settings.name,
      DetailScreen.routeName,
    );
    expect(detail.userName, 'Rosalyn Rhiana');
    expect(
      detail.postContent,
      'Mentally on sem break. Physically in the attendance sheet.',
    );
    expect(detail.date, 'October 11');
    expect(detail.profileImageUrl, 'assets/images/DONKEY.png');
    expect(detail.imageUrl, isNull);
    expect(detail.numOfLikes, 100);

    await tester.tap(find.byTooltip('Like post'));
    await tester.pump();
    expect(find.text('101'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(DetailScreen), findsNothing);
    expect(find.text('101'), findsOneWidget);

    await tester.tap(find.byTooltip('Unlike post').first);
    await tester.pump();
    expect(find.text('100'), findsOneWidget);

    await tester.tap(find.byTooltip('Like post').first);
    await tester.pump();
    expect(find.text('101'), findsOneWidget);
    await tester.tap(
      find.text('Mentally on sem break. Physically in the attendance sheet.'),
    );
    await tester.pumpAndSettle();
    expect(find.text('101'), findsOneWidget);
    expect(find.byTooltip('Unlike post'), findsOneWidget);

    await tester.tap(find.byTooltip('Unlike post'));
    await tester.pump();
    expect(find.text('100'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('100'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('notifications use an unnamed route and forward their data', (
    tester,
  ) async {
    usePhoneSize(tester);
    await tester.pumpWidget(const Elibook());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.notifications));
    await tester.pumpAndSettle();

    final missingImageRow = find.byType(CustomInformation).at(2);
    expect(
      find.descendant(of: missingImageRow, matching: find.byIcon(Icons.person)),
      findsOneWidget,
    );

    await tester.tap(find.text('Description 1'));
    await tester.pumpAndSettle();

    final detailFinder = find.byType(DetailScreen);
    final detail = tester.widget<DetailScreen>(detailFinder);
    expect(ModalRoute.of(tester.element(detailFinder))!.settings.name, isNull);
    expect(detail.postContent, 'Description 1');
    expect(detail.date, 'December 1');
    expect(detail.numOfLikes, 10);
    expect(detail.imageUrl, 'assets/images/DONKEY.png');
    expect(detail.profileImageUrl, 'assets/images/DONKEY.png');

    await tester.ensureVisible(find.byTooltip('Like post'));
    await tester.tap(find.byTooltip('Like post'));
    await tester.pump();
    expect(find.text('11'), findsOneWidget);
    await tester.tap(find.byTooltip('Unlike post'));
    await tester.pump();
    expect(find.text('10'), findsOneWidget);
    await tester.tap(find.byTooltip('Like post'));
    await tester.pump();
    expect(find.text('11'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('profile posts navigate while About entries stay informational', (
    tester,
  ) async {
    usePhoneSize(tester);
    await tester.pumpWidget(const Elibook());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.person).last);
    await tester.pumpAndSettle();

    await tester.tap(
      find.text('My code works. Please nobody breathe near the laptop.'),
    );
    await tester.pumpAndSettle();
    final detailFinder = find.byType(DetailScreen);
    expect(
      ModalRoute.of(tester.element(detailFinder))!.settings.name,
      DetailScreen.routeName,
    );
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Studies'));
    await tester.pumpAndSettle();
    expect(find.byType(DetailScreen), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('zero likes toggle without accumulating on a narrow screen', (
    tester,
  ) async {
    usePhoneSize(tester, width: 320);
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(412, 715),
        minTextAdapt: true,
        builder: (_, _) => const MaterialApp(
          home: DetailScreen(
            userName: 'An author with a long display name',
            postContent: 'A post without an image.',
            date: 'December 11, 2026',
            imageUrl: ' ',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(MediaImage), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);
    expect(find.text('Like'), findsOneWidget);

    for (var cycle = 0; cycle < 3; cycle++) {
      await tester.tap(find.byTooltip('Like post'));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);
      expect(find.byIcon(Icons.thumb_up), findsOneWidget);
      await tester.tap(find.byTooltip('Unlike post'));
      await tester.pump();
      expect(find.text('Like'), findsOneWidget);
      expect(find.byIcon(Icons.thumb_up_outlined), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });
}
