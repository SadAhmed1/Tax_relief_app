import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/services/user_service.dart';
import '../../data/session_controller.dart';
import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/feedback.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/data_privacy_parts.dart';

class DeleteAccountScreen extends StatelessWidget {
  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final confirmCtrl = TextEditingController(text: 'DELETE');
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
            children: [
              Row(
                children: [
                  const CircularBackButton(),
                  const SizedBox(width: 16),
                  Text('Delete Account',
                      style: pjs(
                          size: 18,
                          weight: FontWeight.w700,
                          color: const Color(0xFF111827))),
                ],
              ),
              const SizedBox(height: 16),
              const DeleteWarningBox(),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEFCE8),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.workspace_premium_outlined,
                        size: 18, color: Color(0xFFB45309)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Deleting your account does not cancel an App Store or Google Play subscription. Cancel it in your store settings first.',
                        style: pjs(
                          size: 12.5,
                          color: const Color(0xFF92400E),
                          height: 18 / 12.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text('Why are you leaving? (optional)',
                  style: pjs(
                      size: 13,
                      weight: FontWeight.w500,
                      color: const Color(0xFF374151))),
              const SizedBox(height: 8),
              Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.96),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Select a reason',
                        style: pjs(size: 13.5, color: const Color(0xFF9CA3AF))),
                    const Icon(Icons.keyboard_arrow_down_rounded,
                        color: Color(0xFF6B7280)),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Text('Type DELETE to confirm',
                  style: pjs(
                      size: 13,
                      weight: FontWeight.w500,
                      color: const Color(0xFF374151))),
              const SizedBox(height: 8),
              Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(999),
                  border:
                      Border.all(color: const Color(0xFF0E7490), width: 1.5),
                ),
                child: TextField(
                  controller: confirmCtrl,
                  style: pjs(size: 14, color: const Color(0xFF111827)),
                  decoration: const InputDecoration(
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () async {
                  if (confirmCtrl.text.trim().toUpperCase() != 'DELETE') {
                    showInfoSnack(context, 'Type DELETE to confirm.');
                    return;
                  }
                  if (SessionController.to.isLoggedIn) {
                    try {
                      await UserService.deleteAccount();
                    } catch (_) {}
                  }
                  Get.offAllNamed(AppRoutes.accountDeleted);
                },
                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                label: Text('Delete My Account',
                    style: pjs(
                        size: 15,
                        weight: FontWeight.w600,
                        color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: const Color(0xFFEF4444),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: const StadiumBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: Text('Keep my account',
                      style: pjs(
                          size: 14,
                          weight: FontWeight.w600,
                          color: const Color(0xFF111827))),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
