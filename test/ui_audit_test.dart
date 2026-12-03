import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:tax_relief_gpt/core/app_theme.dart';
import 'package:tax_relief_gpt/routes/app_routes.dart';

const Map<String, List<String>> _fontAssets = {
  'PlusJakartaSans': [
    'assets/fonts/PlusJakartaSans-Regular.ttf',
    'assets/fonts/PlusJakartaSans-Medium.ttf',
    'assets/fonts/PlusJakartaSans-SemiBold.ttf',
    'assets/fonts/PlusJakartaSans-Bold.ttf',
    'assets/fonts/PlusJakartaSans-ExtraBold.ttf',
  ],
  'Manrope': [
    'assets/fonts/Manrope-Regular.ttf',
    'assets/fonts/Manrope-Medium.ttf',
    'assets/fonts/Manrope-SemiBold.ttf',
    'assets/fonts/Manrope-Bold.ttf',
    'assets/fonts/Manrope-ExtraBold.ttf',
  ],
  'PlayfairDisplay': [
    'assets/fonts/PlayfairDisplay-Regular.ttf',
    'assets/fonts/PlayfairDisplay-SemiBold.ttf',
    'assets/fonts/PlayfairDisplay-Bold.ttf',
    'assets/fonts/PlayfairDisplay-Black.ttf',
  ],
  'Inter': [
    'assets/fonts/Inter-Regular.ttf',
    'assets/fonts/Inter-Medium.ttf',
    'assets/fonts/Inter-SemiBold.ttf',
    'assets/fonts/Inter-Bold.ttf',
  ],
};

Future<void> _loadAppFonts() async {
  for (final entry in _fontAssets.entries) {
    final loader = FontLoader(entry.key);
    for (final asset in entry.value) {
      loader.addFont(rootBundle.load(asset));
    }
    await loader.load();
  }
}

/// Renders every registered route at a small phone size and at the Figma
/// reference size, failing when a screen throws during layout or paint.
void main() {
  final routes = AppRoutes.routes;

  setUpAll(_loadAppFonts);

  Future<void> renderRoute(
    WidgetTester tester,
    String route,
    Size size,
  ) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final builder = routes[route]!;
    await tester.pumpWidget(
      GetMaterialApp(
        theme: AppTheme.lightTheme,
        home: Builder(builder: (context) => builder(context)),
      ),
    );
    await tester.pump(const Duration(milliseconds: 120));
    final error = tester.takeException();
    expect(error, isNull, reason: 'Route $route threw at ${size.width}x${size.height}: $error');
  }

  for (final route in routes.keys) {
    testWidgets('$route renders at 360x640', (tester) async {
      await renderRoute(tester, route, const Size(360, 640));
    });

    testWidgets('$route renders at 440x956', (tester) async {
      await renderRoute(tester, route, const Size(440, 956));
    });
  }
}
