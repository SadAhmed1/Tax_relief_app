import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tax_relief_gpt/core/app_theme.dart';
import 'package:tax_relief_gpt/screens/home/home_screen.dart';
import 'package:tax_relief_gpt/screens/home/notification_settings_screen.dart';
import 'package:tax_relief_gpt/screens/home/notifications_screen.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
        theme: AppTheme.lightTheme,
        home: child,
      );

  testWidgets('notifications are listed and filter by category',
      (tester) async {
    await tester.pumpWidget(wrap(const NotificationsScreen()));

    expect(find.text('Free trial ends in 2 hours'), findsOneWidget);
    expect(find.text('Fax failed: Form 4868'), findsOneWidget);

    await tester.tap(find.text('Fax'));
    await tester.pumpAndSettle();

    expect(find.text('Fax failed: Form 4868'), findsOneWidget);
    expect(find.text('Fax delivered: W-9 Request'), findsOneWidget);
    expect(find.text('Free trial ends in 2 hours'), findsNothing);
    expect(find.text('New tax guide available'), findsNothing);
  });

  testWidgets('notification settings switches toggle', (tester) async {
    await tester.pumpWidget(wrap(const NotificationSettingsScreen()));

    final firstSwitch = find.byType(Switch).first;
    expect(tester.widget<Switch>(firstSwitch).value, isTrue);

    await tester.tap(firstSwitch);
    await tester.pump();

    expect(tester.widget<Switch>(firstSwitch).value, isFalse);
  });

  testWidgets('home screen lays out at phone size', (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(wrap(const HomeScreen()));
    await tester.pump();

    expect(find.text('Ask Your\nTax Question'), findsOneWidget);
    expect(find.text('Free Trial Active'), findsOneWidget);
  });
}
