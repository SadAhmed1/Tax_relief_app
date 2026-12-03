class ApiResponse {
  final dynamic data;
  final Map<String, dynamic>? meta;
  final String message;

  const ApiResponse({
    required this.data,
    this.meta,
    this.message = '',
  });
}
