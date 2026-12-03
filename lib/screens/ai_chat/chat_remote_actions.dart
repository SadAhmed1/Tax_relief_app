import '../../data/api_exception.dart';
import '../../data/models/chat_model.dart';
import '../../data/services/chat_service.dart';
import '../../data/session_controller.dart';
import 'components/chat_message_bubbles.dart';

class ChatRemoteActions {
  ChatRemoteActions._();

  static Future<ChatMessage?> retry(
    String chatId,
    String msgId,
    void Function(ApiException) onError,
  ) async {
    try {
      final data = await ChatService.retryMessage(chatId, msgId);
      final ai = data['assistantMessage'];
      if (ai is Map<String, dynamic>) {
        return ChatMessage(
            sender: Sender.ai, text: ChatMessageModel.fromJson(ai).content);
      }
    } on ApiException catch (e) {
      onError(e);
    }
    return null;
  }

  static Future<void> feedback(
      String chatId, String msgId, String? value) async {
    if (!SessionController.to.isLoggedIn) return;
    try {
      await ChatService.feedback(chatId, msgId, value);
    } catch (_) {}
  }

  static Future<void> rename(String chatId, String title) async {
    if (!SessionController.to.isLoggedIn) return;
    try {
      await ChatService.renameChat(chatId, title);
    } catch (_) {}
  }
}
