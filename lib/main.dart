import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'core/app_theme.dart';
import 'data/session_controller.dart';
import 'routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SessionController.to.initFromStorage();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const TaxReliefApp());
}

class TaxReliefApp extends StatelessWidget {
  const TaxReliefApp({super.key});

  /// Supports deep links such as `/#/notifications` on web, while still
  /// starting at the splash screen when no route is supplied.
  static String get _initialRoute {
    final fragment = Uri.base.fragment;
    if (fragment.isEmpty) return AppRoutes.splash;
    final route = fragment.startsWith('/') ? fragment : '/$fragment';
    return AppRoutes.routes.containsKey(route) ? route : AppRoutes.splash;
  }

  @override
  Widget build(BuildContext context) {
    final initialRoute = _initialRoute;
    return GetMaterialApp(
      title: 'TaxRelief GPT',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: initialRoute,
      // Deep links should open the target screen directly instead of stacking
      // it on top of the splash screen.
      onGenerateInitialRoutes: (initialRoute) => [
        MaterialPageRoute<void>(
          settings: RouteSettings(name: initialRoute),
          builder: AppRoutes.routes[initialRoute]!,
        ),
      ],
      onUnknownRoute: (settings) => MaterialPageRoute<void>(
        settings: settings,
        builder: AppRoutes.routes[AppRoutes.splash]!,
      ),
      routes: AppRoutes.routes,
    );
  }
}
