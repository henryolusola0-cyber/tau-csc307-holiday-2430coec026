import 'package:app1_profile_card/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows the student identity and academic information', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('JOHN EMMANUEL HENRY'), findsOneWidget);
    expect(find.text('24/30COEC026'), findsNWidgets(2));
    expect(find.text('Software Engineering'), findsOneWidget);
    expect(find.text('300 Level'), findsOneWidget);
    expect(find.text('henryolusola0-cyber'), findsOneWidget);
    expect(find.text('henryolusola0@gmail.com'), findsOneWidget);
    expect(find.text('08034560849'), findsOneWidget);
  });

  testWidgets('appearance switch changes the app to dark mode', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(
      Theme.of(tester.element(find.byType(Scaffold))).brightness,
      Brightness.light,
    );

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(
      Theme.of(tester.element(find.byType(Scaffold))).brightness,
      Brightness.dark,
    );
  });

  testWidgets('profile remains usable on a narrow screen', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.ensureVisible(find.text('Contact details'));

    expect(tester.takeException(), isNull);
    expect(find.text('Contact details'), findsOneWidget);
  });
}
