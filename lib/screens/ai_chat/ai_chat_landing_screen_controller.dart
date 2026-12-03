import 'package:get/get.dart';

import '../../data/models/chat_model.dart';
import '../../data/services/chat_service.dart';
import '../../data/session_controller.dart';

class AiChatLandingScreenController extends GetxController {
  int navIndex = 2;
  List<ChatSummary> recentChats = const [];

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) {
      loadRecent();
    }
  }

  Future<void> loadRecent() async {
    try {
      final list = await ChatService.listChats(range: 'all');
      recentChats = list.take(3).toList();
      update();
    } catch (_) {}
  }

  void setNavIndex(int index) {
    navIndex = index;
    update();
  }
}
