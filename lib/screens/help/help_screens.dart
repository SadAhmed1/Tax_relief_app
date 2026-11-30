import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';

export 'contact_support_screen.dart';

class ContactSentScreen extends StatelessWidget {
  const ContactSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments;
    final ticket = args is Map && args['number'] is String
        ? args['number'] as String
        : 'TR-20481';
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE6F8FC),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.send_outlined,
                    size: 40,
                    color: Color(0xFF168DB3),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Message sent',
                  textAlign: TextAlign.center,
                  style: pjs(
                    size: 24,
                    weight: FontWeight.w800,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Ticket #$ticket. We’ll reply to keira@example.com within 24 hours.',
                  textAlign: TextAlign.center,
                  style: pjs(
                    size: 14,
                    weight: FontWeight.w400,
                    color: const Color(0xFF475569),
                    height: 21 / 14,
                  ),
                ),
                const SizedBox(height: 36),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () => Get.offAllNamed(AppRoutes.profile),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF18191E),
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                      elevation: 0,
                    ),
                    child: Text(
                      'Back to Profile',
                      style: pjs(
                        size: 14,
                        weight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
