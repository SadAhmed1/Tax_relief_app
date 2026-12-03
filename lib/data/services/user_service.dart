import '../api_client.dart';
import '../models/chat_model.dart';
import '../models/user_model.dart';
import '../token_storage.dart';

class UserService {
  UserService._();
  static final _api = ApiClient.instance;

  static Future<Map<String, dynamic>> getMe() async {
    final res = await _api.get('/users/me');
    final data = res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
    final userRaw = data['user'] ?? data;
    if (userRaw is Map<String, dynamic>) {
      await TokenStorage.saveUserJson(userRaw);
    }
    return data;
  }

  static Future<UserModel> updateProfile({
    required String fullName,
    required String phoneCode,
    required String phone,
    String? avatarPath,
  }) async {
    final res = await _api.multipart(
      'PATCH',
      '/users/me',
      fields: {
        'fullName': fullName.trim(),
        'phoneCode': phoneCode.trim(),
        'phone': phone.trim(),
      },
      fileField: avatarPath != null ? 'avatar' : null,
      filePath: avatarPath,
    );
    final data = res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
    final userMap = data['user'] is Map<String, dynamic>
        ? data['user'] as Map<String, dynamic>
        : data;
    await TokenStorage.saveUserJson(userMap);
    return UserModel.fromJson(userMap);
  }

  static Future<void> updatePrivacy({
    required bool saveChatHistory,
    required bool usageAnalytics,
    required bool marketingEmails,
  }) async {
    await _api.patch('/users/me/privacy', body: {
      'saveChatHistory': saveChatHistory,
      'usageAnalytics': usageAnalytics,
      'marketingEmails': marketingEmails,
    });
  }

  static Future<void> updateNotificationSettings({
    required bool fax,
    required bool billing,
    required bool deadlines,
    required bool articles,
    required bool appUpdates,
  }) async {
    await _api.patch('/users/me/notification-settings', body: {
      'fax': fax,
      'billing': billing,
      'deadlines': deadlines,
      'articles': articles,
      'appUpdates': appUpdates,
    });
  }

  static Future<void> acceptAiDisclaimer() async {
    await _api.post('/users/me/accept-ai-disclaimer');
    await TokenStorage.setAiDisclaimerAccepted(true);
  }

  static Future<String> exportMyData() async {
    final res = await _api.post('/users/me/export');
    return res.message;
  }

  static Future<void> deleteAllChats() => _api.delete('/users/me/chats');

  static Future<void> deleteAllDocuments() =>
      _api.delete('/users/me/documents');

  static Future<void> deleteAccount({String? reason}) async {
    await _api.delete('/users/me', body: {
      'confirm': 'DELETE',
      if (reason != null && reason.isNotEmpty) 'reason': reason,
    });
    await TokenStorage.clear();
  }

  static Future<Map<String, dynamic>> getHome() async {
    final res = await _api.get('/home');
    return res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
  }

  static Future<List<PlanModel>> listPlans() async {
    final res = await _api.get('/plans', auth: false);
    final list = res.data is List ? res.data as List : const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(PlanModel.fromJson)
        .toList();
  }

  static Future<SubscriptionInfo> getSubscription() async {
    final res = await _api.get('/subscription');
    final map = res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
    return SubscriptionInfo.fromJson(map);
  }

  static Future<void> activatePlan(String planKey) async {
    await _api.post('/subscription/dev-activate', body: {'planKey': planKey});
  }

  static Future<void> cancelPlan() => _api.post('/subscription/dev-cancel');

  static Future<void> restorePurchases() => _api.post('/subscription/restore');
}
