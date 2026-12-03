import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/auth_service.dart';
import '../../routes.dart';
import '../../widgets/feedback.dart';

class ForgotPasswordCodeScreenController extends GetxController {
  final otpController = TextEditingController(text: '021000');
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
      email = 'tanzidaqwe@gmail.com';
    }
  }

  List<String> get part1 {
    final chars = otpController.text.padRight(6, ' ').split('');
    return chars.sublist(0, 3).map((e) => e.trim()).toList();
  }

  List<String> get part2 {
    final chars = otpController.text.padRight(6, ' ').split('');
    return chars.sublist(3, 6).map((e) => e.trim()).toList();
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

  Future<void> verifyCode(BuildContext context) async {
    final code = otpController.text.trim();
    if (code.length < 6) {
      showInfoSnack(context, 'Please enter the 6-digit code.');
      return;
    }
    isLoading = true;
    update();
    try {
      final resetToken = await AuthService.verifyResetOtp(email: email, otp: code);
      Get.toNamed(
        AppRoutes.resetPassword,
        arguments: {'resetToken': resetToken},
      );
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
      await AuthService.resendOtp(email: email, purpose: 'reset');
      _startTimer();
      if (!context.mounted) return;
      showInfoSnack(context, 'Code resent to $email');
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
