import '../api_client.dart';
import '../api_config.dart';
import '../models/chat_model.dart';

class ChatService {
  ChatService._();
  static final _api = ApiClient.instance;

  static Future<List<String>> suggestions() async {
    final res = await _api.get('/chats/suggestions');
    final raw = res.data;
    final list = raw is Map<String, dynamic>
        ? (raw['questions'] is List ? raw['questions'] as List : const [])
        : (raw is List ? raw : const []);
    return list.map((e) {
      if (e is Map<String, dynamic>) {
        return (e['text'] ?? e['title'] ?? '').toString();
      }
      return e.toString();
    }).where((e) => e.isNotEmpty).toList();
  }

  static Future<List<ChatSummary>> listChats({
    String range = 'all',
    String search = '',
    int page = 1,
  }) async {
    final res = await _api.get('/chats', query: {
      'range': range,
      'page': page,
      'limit': 20,
      if (search.isNotEmpty) 'search': search,
    });
    final list = res.data is List ? res.data as List : const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(ChatSummary.fromJson)
        .toList();
  }

  static Future<Map<String, dynamic>> startChat({
    String? message,
    String? tool,
    String? documentId,
    String? attachmentPath,
  }) async {
    if (attachmentPath != null && attachmentPath.isNotEmpty) {
      final res = await _api.multipart(
        'POST',
        '/chats',
        fields: {
          if (message != null && message.isNotEmpty) 'message': message,
          if (tool != null && tool.isNotEmpty) 'tool': tool,
          if (documentId != null && documentId.isNotEmpty)
            'documentId': documentId,
        },
        fileField: 'attachment',
        filePath: attachmentPath,
        timeout: ApiConfig.aiTimeout,
      );
      return res.data is Map<String, dynamic>
          ? res.data as Map<String, dynamic>
          : <String, dynamic>{};
    }
    final res = await _api.post('/chats', timeout: ApiConfig.aiTimeout, body: {
      if (message != null && message.isNotEmpty) 'message': message,
      if (tool != null && tool.isNotEmpty) 'tool': tool,
      if (documentId != null && documentId.isNotEmpty) 'documentId': documentId,
    });
    return res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
  }

  static Future<Map<String, dynamic>> getChat(String chatId) async {
    final res = await _api.get('/chats/$chatId');
    return res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
  }

  static Future<Map<String, dynamic>> sendMessage(
    String chatId, {
    required String content,
    String? documentId,
    String? attachmentPath,
  }) async {
    if (attachmentPath != null && attachmentPath.isNotEmpty) {
      final res = await _api.multipart(
        'POST',
        '/chats/$chatId/messages',
        fields: {
          'content': content,
          if (documentId != null && documentId.isNotEmpty)
            'documentId': documentId,
        },
        fileField: 'attachment',
        filePath: attachmentPath,
        timeout: ApiConfig.aiTimeout,
      );
      return res.data is Map<String, dynamic>
          ? res.data as Map<String, dynamic>
          : <String, dynamic>{};
    }
    final res = await _api.post('/chats/$chatId/messages',
        timeout: ApiConfig.aiTimeout,
        body: {
          'content': content,
          if (documentId != null && documentId.isNotEmpty)
            'documentId': documentId,
        });
    return res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
  }

  static Future<Map<String, dynamic>> retryMessage(
    String chatId,
    String messageId,
  ) async {
    final res = await _api.post('/chats/$chatId/messages/$messageId/retry',
        timeout: ApiConfig.aiTimeout);
    return res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
  }

  static Future<void> feedback(
    String chatId,
    String messageId,
    String? value,
  ) =>
      _api.post(
        '/chats/$chatId/messages/$messageId/feedback',
        body: {'value': value},
      );

  static Future<void> renameChat(String chatId, String title) =>
      _api.patch('/chats/$chatId', body: {'title': title});

  static Future<void> deleteChat(String chatId) =>
      _api.delete('/chats/$chatId');

  static Future<Map<String, dynamic>> deleteOlderPreview() async {
    final res = await _api.get('/chats/delete-older/preview');
    return res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
  }

  static Future<void> deleteOlderChats(int olderThanDays) =>
      _api.post('/chats/delete-older', body: {'olderThanDays': olderThanDays});
}
