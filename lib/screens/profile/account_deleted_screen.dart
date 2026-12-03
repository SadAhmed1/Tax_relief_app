import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';

class AccountDeletedScreen extends StatelessWidget {
  const AccountDeletedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 82,
                    height: 82,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE7F6EE),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      size: 36,
                      color: Color(0xFF15803D),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Account deleted',
                    textAlign: TextAlign.center,
                    style: pjs(
                      size: 22,
                      weight: FontWeight.w800,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Your account and data have been removed.\nWe’re sorry to see you go — you’re always welcome back.',
                    textAlign: TextAlign.center,
                    style: pjs(
                      size: 13.5,
                      color: const Color(0xFF6B7280),
                      height: 20 / 13.5,
                    ),
                  ),
                  const SizedBox(height: 26),
                  PrimaryButton(
                    text: 'Back to Welcome',
                    showArrow: false,
                    onPressed: () => Get.offAllNamed(AppRoutes.welcome),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
