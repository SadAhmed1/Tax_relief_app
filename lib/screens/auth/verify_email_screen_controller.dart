import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/auth_service.dart';
import '../../data/session_controller.dart';
import '../../routes.dart';
import '../../widgets/feedback.dart';

class VerifyEmailScreenController extends GetxController {
  final otpController = TextEditingController(text: '482');
  late final String email;
  bool isLoading = false;
  int secondsLeft = 34;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map && args['email'] is String && (args['email'] as String).isNotEmpty) {
      email = args['email'] as String;
      otpController.clear();
    } else {
      email = 'keira@example.com';
    }
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }

  void _startTimer() {
    _timer?.cancel();
    secondsLeft = 34;
    update();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (secondsLeft <= 1) {
        secondsLeft = 0;
        t.cancel();
      } else {
        secondsLeft--;
      }
      update();
    });
  }

  Future<void> verify(BuildContext context) async {
    final code = otpController.text.trim();
    if (code.length < 6) {
      showInfoSnack(context, 'Please enter the 6-digit verification code.');
      return;
    }
    isLoading = true;
    update();
    try {
      final user = await AuthService.verifyEmail(email: email, otp: code);
      SessionController.to.setUser(user);
      await SessionController.to.refreshMe();
      Get.offAllNamed(AppRoutes.home);
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> resend(BuildContext context) async {
    try {
      await AuthService.resendOtp(email: email, purpose: 'verify');
      _startTimer();
      if (!context.mounted) return;
      showInfoSnack(context, 'Verification code sent to $email');
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    otpController.dispose();
    super.onClose();
  }
}
