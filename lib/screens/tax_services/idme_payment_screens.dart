import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/external_launcher.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';

export 'payment_portal_screen.dart';

class IdmeAccountScreen extends StatelessWidget {
  const IdmeAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    CircularBackButton(onPressed: () => Get.back()),
                    const SizedBox(width: 16),
                    Text(
                      'ID. me Account',
                      style: pjs(
                        size: 18,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 44),
                Center(
                  child: Image.asset(
                    'assets/images/figma/2ab2ebae-idme-badge-logo-on-white-1-1.png',
                    width: 112,
                    height: 52,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => Text(
                      'ID.me',
                      style: pjs(
                        size: 30,
                        weight: FontWeight.w800,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'ID.me Account',
                  textAlign: TextAlign.center,
                  style: pjs(
                    size: 20,
                    weight: FontWeight.w800,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Securely access your identity verification account.',
                  textAlign: TextAlign.center,
                  style: pjs(
                    size: 13.5,
                    weight: FontWeight.w500,
                    color: const Color(0xFF334155),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'ID.me helps you verify your identity and access trusted government services, including tax benefits.',
                  textAlign: TextAlign.center,
                  style: pjs(
                    size: 12.5,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                    height: 18 / 12.5,
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () =>
                        openExternalUrl(context, 'https://api.id.me/en/registration/new'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0D0E1A),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      'Create an ID.me Account',
                      style: pjs(
                        size: 14,
                        weight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 52,
                  child: OutlinedButton(
                    onPressed: () =>
                        openExternalUrl(context, 'https://api.id.me/en/session/new'),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF111827),
                      side: const BorderSide(color: Color(0xFF111827)),
                      shape: const StadiumBorder(),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Sign In to ID.me',
                          style: pjs(
                            size: 14,
                            weight: FontWeight.w600,
                            color: const Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.open_in_new_rounded, size: 16),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                GestureDetector(
                  onTap: () => openExternalUrl(context, 'https://www.id.me'),
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Learn More',
                        style: pjs(
                          size: 14,
                          weight: FontWeight.w600,
                          color: const Color(0xFF111827),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: Color(0xFF94A3B8),
                      ),
                    ],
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
