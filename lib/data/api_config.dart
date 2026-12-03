class ApiConfig {
  ApiConfig._();

  static const String baseUrl = 'https://data-kinfolk-stopper.ngrok-free.dev/api/v1';
  static const Duration timeout = Duration(seconds: 25);
  static const Duration aiTimeout = Duration(seconds: 95);

  static Map<String, String> defaultHeaders({String? bearerToken}) => {
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        if (bearerToken != null && bearerToken.isNotEmpty)
          'Authorization': 'Bearer $bearerToken',
      };
}
