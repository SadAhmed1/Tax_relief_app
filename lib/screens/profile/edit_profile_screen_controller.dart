import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/user_service.dart';
import '../../data/session_controller.dart';
import '../../widgets/feedback.dart';

class EditProfileScreenController extends GetxController {
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController(text: '202 555 0147');
  String countryCode = '+1';
  String? avatarPath;
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    final u = SessionController.to.user;
    if (u != null) {
      name.text = u.fullName;
      email.text = u.email;
      if (u.phone.isNotEmpty) phone.text = u.phone;
      if (u.phoneCode.isNotEmpty) countryCode = u.phoneCode;
    }
  }

  Future<void> pickAvatar() async {
    try {
      final files = await FilePicker.pickFiles(type: FileType.image);
      if (files.isNotEmpty) {
        avatarPath = files.first.path;
        update();
      }
    } catch (_) {}
  }

  Future<void> save(BuildContext context) async {
    final fullName = name.text.trim();
    if (fullName.isEmpty) {
      showInfoSnack(context, 'Please enter your full name.');
      return;
    }
    if (!SessionController.to.isLoggedIn) {
      Get.back();
      return;
    }
    isLoading = true;
    update();
    try {
      final user = await UserService.updateProfile(
        fullName: fullName,
        phoneCode: countryCode,
        phone: phone.text.trim(),
        avatarPath: avatarPath,
      );
      SessionController.to.setUser(user);
      if (!context.mounted) return;
      showInfoSnack(context, 'Profile updated.');
      Get.back();
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
    } finally {
      isLoading = false;
      update();
    }
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }

  @override
  void onClose() {
    name.dispose();
    email.dispose();
    phone.dispose();
    super.onClose();
  }
}
