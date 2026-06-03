import 'package:app_t/core/constants/navigators/routeName.dart';
import 'package:app_t/features/Home/presentation/pages/account_shell.dart';
import 'package:app_t/features/Home/presentation/pages/manage_profile_shell.dart';
import 'package:app_t/features/Messaging/presentation/pages/Messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

const Size _phoneSize = Size(430, 1200);

Future<void> _pumpManageProfile(WidgetTester tester) async {
  tester.view.physicalSize = _phoneSize;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: _phoneSize,
      builder:
          (_, __) => MaterialApp(
            home: const ManageProfileShellPage(),
            routes: <String, WidgetBuilder>{
              RouteName.settings: (_) => const SettingsProfilePage(),
              RouteName.messages: (_) => const MessagesPage(),
            },
          ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('manage profile shows local profile management sections', (
    tester,
  ) async {
    await _pumpManageProfile(tester);

    expect(find.text('Manage Profile'), findsOneWidget);
    expect(find.text('Old People Circle'), findsOneWidget);
    expect(find.text('Basic'), findsOneWidget);
    expect(find.text('Dr. Lagbaja Omo Tamedu'), findsOneWidget);
    expect(find.text('Lagbaja Eye Clinic & Consulting firm'), findsOneWidget);
    expect(find.text('Business'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -650));
    await tester.pumpAndSettle();

    expect(find.text('Articles'), findsOneWidget);
    expect(find.text('Migrating to Linear 101'), findsOneWidget);
  });

  testWidgets('edit and message actions use existing honest routes', (
    tester,
  ) async {
    await _pumpManageProfile(tester);

    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();

    expect(find.text('Settings & Profile'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Message'));
    await tester.pumpAndSettle();

    expect(find.text('Messages'), findsWidgets);
    expect(find.text('Dr. Lagbaja has replied your message.'), findsOneWidget);
  });

  testWidgets('backend dependent management actions are disabled', (
    tester,
  ) async {
    await _pumpManageProfile(tester);

    for (final label in <String>['Events', 'Boost', 'Podcast', 'Share']) {
      final chip = tester.widget<ActionChip>(
        find.widgetWithText(ActionChip, label),
      );
      expect(chip.onPressed, isNull);
    }

    await tester.drag(find.byType(ListView), const Offset(0, -450));
    await tester.pumpAndSettle();

    expect(find.text('Add members'), findsOneWidget);
    expect(find.text('Edit group details'), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsWidgets);
  });
}
