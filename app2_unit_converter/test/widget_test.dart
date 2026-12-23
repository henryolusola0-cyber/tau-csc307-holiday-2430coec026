import 'package:app2_unit_converter/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('converts length live from meters to feet', (tester) async {
    await tester.pumpWidget(const StudentToolsApp());

    await tester.enterText(
      find.byKey(const ValueKey('unit-value-input')),
      '100',
    );
    await tester.pump();

    expect(find.text('328.084 Feet (ft)'), findsOneWidget);
  });

  testWidgets('converts temperature and weight values', (tester) async {
    await tester.pumpWidget(const StudentToolsApp());
    final categoryDropdown = find.byKey(const ValueKey('category-dropdown'));

    await tester.tap(categoryDropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Temperature').last);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('unit-value-input')),
      '32',
    );
    await tester.pump();
    expect(find.text('89.6 Fahrenheit (°F)'), findsOneWidget);

    await tester.tap(categoryDropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Weight').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('unit-value-input')), '1');
    await tester.pump();
    expect(find.text('2.2046 Pounds (lb)'), findsOneWidget);
  });

  testWidgets('calculates credit-weighted GPA and removes courses', (
    tester,
  ) async {
    await tester.pumpWidget(const StudentToolsApp());
    await tester.tap(find.text('CGPA calculator'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('add-course-button')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('course-title-input')),
      'Mobile Development',
    );
    await tester.enterText(
      find.byKey(const ValueKey('course-credit-input')),
      '3',
    );
    await tester.tap(find.byKey(const ValueKey('confirm-course-button')));
    await tester.pumpAndSettle();

    expect(find.text('Mobile Development'), findsOneWidget);
    expect(find.text('5.00 / 5.00'), findsOneWidget);
    expect(find.text('3 units'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('add-course-button')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('course-title-input')),
      'Software Testing',
    );
    await tester.enterText(
      find.byKey(const ValueKey('course-credit-input')),
      '1',
    );
    await tester.tap(find.byKey(const ValueKey('course-grade-dropdown')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('B').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('confirm-course-button')));
    await tester.pumpAndSettle();

    expect(find.text('4.75 / 5.00'), findsOneWidget);
    expect(find.text('4 units'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('remove-Software Testing')));
    await tester.pumpAndSettle();
    expect(find.text('5.00 / 5.00'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('remove-Mobile Development')));
    await tester.pumpAndSettle();
    expect(find.text('No courses added yet'), findsOneWidget);
    expect(find.text('0.00 / 5.00'), findsOneWidget);
  });

  testWidgets('rejects empty and non-positive course credit units', (
    tester,
  ) async {
    await tester.pumpWidget(const StudentToolsApp());
    await tester.tap(find.text('CGPA calculator'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('add-course-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('confirm-course-button')));
    await tester.pumpAndSettle();

    expect(find.text('Enter a course title'), findsOneWidget);
    expect(find.text('Enter a valid number'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('course-title-input')),
      'Mobile Development',
    );
    await tester.enterText(
      find.byKey(const ValueKey('course-credit-input')),
      '-2',
    );
    await tester.tap(find.byKey(const ValueKey('confirm-course-button')));
    await tester.pumpAndSettle();

    expect(find.text('Credit units must be greater than zero'), findsOneWidget);
    expect(find.text('Add a course'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('course-credit-input')),
      'abc',
    );
    await tester.tap(find.byKey(const ValueKey('confirm-course-button')));
    await tester.pumpAndSettle();

    expect(find.text('Enter a valid number'), findsOneWidget);
    expect(find.text('Add a course'), findsOneWidget);
  });

  testWidgets('converter and GPA tabs fit on a narrow screen', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StudentToolsApp());
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('CGPA calculator'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Know where you stand.'), findsOneWidget);

    await tester.drag(find.byType(ListView).last, const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Your courses'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('add-course-button')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
