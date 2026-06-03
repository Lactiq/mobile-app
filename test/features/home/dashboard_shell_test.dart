import 'package:app_t/features/Home/presentation/pages/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

const Size _phoneSize = Size(430, 1200);

Future<void> _pumpDashboard(WidgetTester tester) async {
  tester.view.physicalSize = _phoneSize;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: _phoneSize,
      builder: (_, __) => const MaterialApp(home: Dashboard()),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('dashboard bottom navigation switches to real shell pages', (
    tester,
  ) async {
    await _pumpDashboard(tester);

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    expect(find.text('Search specialists'), findsOneWidget);
    expect(find.text('Available specialists'), findsOneWidget);

    await tester.tap(find.text('Post'));
    await tester.pumpAndSettle();
    expect(find.text('Q&A feed'), findsOneWidget);

    await tester.tap(find.text('Circles'));
    await tester.pumpAndSettle();
    expect(find.text('My communities'), findsOneWidget);

    await tester.tap(find.text('Notifications'));
    await tester.pumpAndSettle();
    expect(find.byType(AppBar), findsOneWidget);
    expect(find.text('Your appointment is booked'), findsOneWidget);
  });
}
