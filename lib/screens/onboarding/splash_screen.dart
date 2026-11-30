import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/common_widgets.dart';
import 'splash_screen_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashScreenController>(
      init: SplashScreenController(),
      builder: (c) {
        return Scaffold(
          backgroundColor: const Color(0xFFE1F6F6),
          body: Center(
            child: GestureDetector(
              onTap: c.goToNext,
              child: const AppLogo(width: 334, height: 112),
            ),
          ),
        );
      },
    );
  }
}
