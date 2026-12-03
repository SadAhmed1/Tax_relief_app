import 'package:get/get.dart';

import '../routes.dart';
import 'api_client.dart';
import 'models/user_model.dart';
import 'services/user_service.dart';
import 'token_storage.dart';

class SessionController extends GetxController {
  static SessionController get to {
    if (Get.isRegistered<SessionController>()) {
      return Get.find<SessionController>();
    }
    return Get.put(SessionController(), permanent: true);
  }

  UserModel? user;
  SubscriptionInfo subscription = const SubscriptionInfo();
  UsageInfo usage = const UsageInfo();
  int unreadNotifications = 3;
  bool aiDisclaimerAccepted = false;

  bool get isLoggedIn => TokenStorage.hasToken;

  @override
  void onInit() {
    super.onInit();
    ApiClient.instance.onUnauthorized = _handleUnauthorized;
  }

  Future<void> initFromStorage() async {
    await TokenStorage.init();
    aiDisclaimerAccepted = await TokenStorage.isAiDisclaimerAccepted();
    final cached = await TokenStorage.readUserJson();
    if (cached != null) {
      user = UserModel.fromJson(cached);
      if (user!.aiDisclaimerAccepted) {
        aiDisclaimerAccepted = true;
      }
    }
    if (TokenStorage.hasToken) {
      await refreshMe();
    }
    update();
  }

  Future<void> refreshMe() async {
    try {
      final data = await UserService.getMe();
      final userMap = data['user'] ?? data;
      if (userMap is Map<String, dynamic>) {
        user = UserModel.fromJson(userMap);
        if (user!.aiDisclaimerAccepted) {
          aiDisclaimerAccepted = true;
          await TokenStorage.setAiDisclaimerAccepted(true);
        }
      }
      if (data['subscription'] is Map<String, dynamic>) {
        subscription = SubscriptionInfo.fromJson(
          data['subscription'] as Map<String, dynamic>,
        );
      }
      if (data['usage'] is Map<String, dynamic>) {
        usage = UsageInfo.fromJson(data['usage'] as Map<String, dynamic>);
      }
      if (data['unreadNotifications'] is int) {
        unreadNotifications = data['unreadNotifications'] as int;
      }
      update();
    } catch (_) {}
  }

  void setUser(UserModel newUser) {
    user = newUser;
    if (newUser.aiDisclaimerAccepted) {
      aiDisclaimerAccepted = true;
    }
    update();
  }

  void _handleUnauthorized() {
    user = null;
    update();
    if (Get.currentRoute != AppRoutes.login) {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
