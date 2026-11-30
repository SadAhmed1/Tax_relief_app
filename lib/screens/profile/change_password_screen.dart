import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'change_password_screen_controller.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChangePasswordScreenController>(
      init: ChangePasswordScreenController(),
      builder: (c) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: CircularBackButton(),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'SECURITY',
                    style: pjs(
                      size: 11.5,
                      weight: FontWeight.w700,
                      color: const Color(0xFF168DB3),
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Change Password',
                    style: pjs(
                      size: 28,
                      weight: FontWeight.w800,
                      color: const Color(0xFF0A2540),
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Enter your current password, then choose a new one.',
                    style: pjs(
                      size: 13.5,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _PasswordField(
                    label: 'Current Password',
                    controller: c.current,
                    obscure: c.obscure,
                    onToggle: () => c.run(() => c.obscure = !c.obscure),
                  ),
                  const SizedBox(height: 16),
                  _PasswordField(
                    label: 'New Password',
                    controller: c.next,
                    obscure: c.obscure,
                    onToggle: () => c.run(() => c.obscure = !c.obscure),
                  ),
                  const SizedBox(height: 16),
                  _PasswordField(
                    label: 'Confirm Password',
                    controller: c.confirm,
                    obscure: c.obscure,
                    onToggle: () => c.run(() => c.obscure = !c.obscure),
                  ),
                  const SizedBox(height: 28),
                  PrimaryButton(
                    text: 'Update Password',
                    showArrow: false,
                    isLoading: c.isLoading,
                    onPressed: () => c.updatePassword(context),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _PasswordField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool obscure;
  final VoidCallback onToggle;

  const _PasswordField({
    required this.label,
    required this.controller,
    required this.obscure,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: pjs(
            size: 13,
            weight: FontWeight.w500,
            color: const Color(0xFF4B5563),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 52,
          padding: const EdgeInsets.only(left: 18, right: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(26),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  obscureText: obscure,
                  style: pjs(size: 14.5, color: const Color(0xFF111827)),
                  decoration: InputDecoration(
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    isDense: true,
                    hintText: '*******',
                    hintStyle: pjs(size: 15, color: const Color(0xFF374151)),
                  ),
                ),
              ),
              IconButton(
                onPressed: onToggle,
                icon: Icon(
                  obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: const Color(0xFF9CA3AF),
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
