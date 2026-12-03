import '../api_client.dart';
import '../models/content_models.dart';

class ContentService {
  ContentService._();
  static final _api = ApiClient.instance;

  static Future<Map<String, dynamic>> getIrsInfo() async {
    final res = await _api.get('/tax/irs');
    return res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
  }

  static Future<List<Map<String, dynamic>>> listStates({String search = ''}) async {
    final res = await _api.get('/tax/states', query: {
      if (search.isNotEmpty) 'search': search,
    });
    final list = res.data is List ? res.data as List : const [];
    return list.whereType<Map<String, dynamic>>().toList();
  }

  static Future<Map<String, dynamic>> getStateDetail(String code) async {
    final res = await _api.get('/tax/states/$code');
    return res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
  }

  static Future<List<TaxOfficeModel>> nearbyOffices({
    double lat = 34.05,
    double lng = -118.24,
    String? state,
  }) async {
    final res = await _api.get('/tax/offices', query: {
      'lat': lat,
      'lng': lng,
      if (state != null && state.isNotEmpty) 'state': state,
    });
    final list = res.data is List ? res.data as List : const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(TaxOfficeModel.fromJson)
        .toList();
  }

  static Future<List<ArticleModel>> listArticles({
    String? category,
    String? search,
    bool savedOnly = false,
  }) async {
    final res = await _api.get('/articles', query: {
      'page': 1,
      'limit': 20,
      if (category != null && category.isNotEmpty) 'category': category,
      if (search != null && search.isNotEmpty) 'search': search,
      if (savedOnly) 'saved': '1',
    });
    final list = res.data is List ? res.data as List : const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(ArticleModel.fromJson)
        .toList();
  }

  static Future<bool> toggleSaveArticle(String id) async {
    final res = await _api.post('/articles/$id/save');
    final map = res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
    return map['isSaved'] == true;
  }

  static Future<List<NotificationItemModel>> listNotifications({
    String type = 'all',
  }) async {
    final res = await _api.get('/notifications', query: {
      'type': type,
      'page': 1,
      'limit': 20,
    });
    final list = res.data is List ? res.data as List : const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(NotificationItemModel.fromJson)
        .toList();
  }

  static Future<void> markNotificationRead(String id) =>
      _api.patch('/notifications/$id/read');

  static Future<void> markAllNotificationsRead() =>
      _api.post('/notifications/read-all');

  static Future<List<FaqItemModel>> listFaqs({
    String? category,
    String? search,
  }) async {
    final res = await _api.get('/faqs', query: {
      if (category != null && category.isNotEmpty) 'category': category,
      if (search != null && search.isNotEmpty) 'search': search,
    });
    final list = res.data is List ? res.data as List : const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(FaqItemModel.fromJson)
        .toList();
  }

  static Future<String> createSupportTicket({
    required String topic,
    required String email,
    required String message,
    String? screenshotPath,
  }) async {
    final res = await _api.multipart(
      'POST',
      '/support/tickets',
      fields: {
        'topic': topic,
        'email': email.trim(),
        'message': message.trim(),
      },
      fileField: screenshotPath != null ? 'screenshot' : null,
      filePath: screenshotPath,
    );
    final map = res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
    return (map['number'] ?? map['ticketNumber'] ?? 'TR-20481').toString();
  }

  static Future<String> getLegalContent(String slug) async {
    final res = await _api.get('/content/$slug', auth: false);
    final map = res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
    return (map['content'] ?? map['body'] ?? '').toString();
  }
}
