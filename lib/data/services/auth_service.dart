import '../api_client.dart';
import '../api_exception.dart';
import '../models/user_model.dart';
import '../token_storage.dart';

class AuthService {
  AuthService._();
  static final _api = ApiClient.instance;

  static Future<void> register({
    required String fullName,
    required String email,
    required String phoneCode,
    required String phone,
    required String password,
  }) async {
    await _api.post('/auth/register', auth: false, body: {
      'fullName': fullName.trim(),
      'email': email.trim(),
      'phoneCode': phoneCode.trim(),
      'phone': phone.trim(),
      'password': password,
    });
  }

  static Future<UserModel> verifyEmail({
    required String email,
    required String otp,
  }) async {
    final res = await _api.post('/auth/verify-email', auth: false, body: {
      'email': email.trim(),
      'otp': otp.trim(),
    });
    return _persistAuth(res.data);
  }

  static Future<void> resendOtp({
    required String email,
    required String purpose,
  }) async {
    await _api.post('/auth/resend-otp', auth: false, body: {
      'email': email.trim(),
      'purpose': purpose,
    });
  }

  static Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final res = await _api.post('/auth/login', auth: false, body: {
      'email': email.trim(),
      'password': password,
    });
    return _persistAuth(res.data);
  }

  static Future<void> logout() async {
    try {
      await _api.post('/auth/logout');
    } catch (_) {}
    await TokenStorage.clear();
  }

  static Future<void> forgotPassword(String email) async {
    await _api.post('/auth/forgot-password', auth: false, body: {
      'email': email.trim(),
    });
  }

  static Future<String> verifyResetOtp({
    required String email,
    required String otp,
  }) async {
    final res = await _api.post('/auth/verify-reset-otp', auth: false, body: {
      'email': email.trim(),
      'otp': otp.trim(),
    });
    final data = res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : <String, dynamic>{};
    return (data['resetToken'] ?? '').toString();
  }

  static Future<void> resetPassword({
    required String resetToken,
    required String password,
  }) async {
    await _api.post('/auth/reset-password', auth: false, body: {
      'resetToken': resetToken,
      'password': password,
    });
  }

  static Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final res = await _api.post('/auth/change-password', body: {
      'currentPassword': currentPassword,
      'newPassword': newPassword,
    });
    final data = res.data;
    if (data is Map<String, dynamic> && data['accessToken'] is String) {
      await TokenStorage.saveTokens(
        accessToken: data['accessToken'] as String,
        refreshToken: data['refreshToken'] as String?,
      );
    }
  }

  static Future<UserModel> _persistAuth(dynamic raw) async {
    final data = raw is Map<String, dynamic> ? raw : <String, dynamic>{};
    final access = (data['accessToken'] ?? data['token'] ?? '').toString();
    final refresh = data['refreshToken'] as String?;
    if (access.isEmpty) {
      throw const ApiException(
        statusCode: 500,
        message: 'Login succeeded without an access token from the server.',
      );
    }
    await TokenStorage.saveTokens(accessToken: access, refreshToken: refresh);
    final userMap = data['user'] is Map<String, dynamic>
        ? data['user'] as Map<String, dynamic>
        : <String, dynamic>{};
    await TokenStorage.saveUserJson(userMap);
    return UserModel.fromJson(userMap);
  }
}
