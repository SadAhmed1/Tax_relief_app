class ApiException implements Exception {
  final int statusCode;
  final String message;
  final String? code;
  final Map<String, dynamic>? errors;
  final bool isNetworkError;

  const ApiException({
    required this.statusCode,
    required this.message,
    this.code,
    this.errors,
    this.isNetworkError = false,
  });

  bool get isUnauthorized => statusCode == 401;
  bool get isEmailNotVerified => code == 'EMAIL_NOT_VERIFIED';
  bool get isChatLimitReached => code == 'CHAT_LIMIT_REACHED';
  bool get isPremiumRequired => code == 'PREMIUM_REQUIRED';
  bool get isBlocked => code == 'BLOCKED';
  bool get isEmailTaken => code == 'EMAIL_TAKEN';

  factory ApiException.fromJson(int statusCode, Map<String, dynamic> body) {
    final rawErrors = body['errors'];
    return ApiException(
      statusCode: statusCode,
      message: (body['message'] as String?)?.trim().isNotEmpty == true
          ? body['message'] as String
          : 'Request failed ($statusCode)',
      code: body['code'] as String?,
      errors: rawErrors is Map<String, dynamic> ? rawErrors : null,
    );
  }

  factory ApiException.network([String? detail]) => ApiException(
        statusCode: 0,
        message: detail ?? 'Unable to reach server. Please check your connection.',
        code: 'NETWORK_ERROR',
        isNetworkError: true,
      );

  @override
  String toString() => message;
}
