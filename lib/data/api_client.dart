import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'api_config.dart';
import 'api_exception.dart';
import 'api_response.dart';
import 'token_storage.dart';

export 'api_response.dart';

class ApiClient {
  ApiClient._();
  static final ApiClient instance = ApiClient._();

  final http.Client _client = http.Client();
  Future<bool>? _refreshFuture;
  void Function()? onUnauthorized;

  Uri _uri(String path, [Map<String, dynamic>? query]) {
    final base = Uri.parse('${ApiConfig.baseUrl}$path');
    if (query == null || query.isEmpty) return base;
    final filtered = <String, String>{};
    query.forEach((k, v) {
      if (v != null && v.toString().isNotEmpty) filtered[k] = v.toString();
    });
    return base.replace(queryParameters: filtered);
  }

  Map<String, String> _headers({bool auth = true, bool json = false}) => {
        ...ApiConfig.defaultHeaders(
          bearerToken: auth ? TokenStorage.accessToken : null,
        ),
        if (json) 'Content-Type': 'application/json',
      };

  Future<ApiResponse> get(String path, {Map<String, dynamic>? query, bool auth = true}) =>
      _send(() => _client.get(_uri(path, query), headers: _headers(auth: auth)), auth: auth);

  Future<ApiResponse> post(String path, {Map<String, dynamic>? body, bool auth = true, Duration? timeout}) =>
      _sendJson('POST', path, body: body, auth: auth, timeout: timeout);

  Future<ApiResponse> patch(String path, {Map<String, dynamic>? body, bool auth = true}) =>
      _sendJson('PATCH', path, body: body, auth: auth);

  Future<ApiResponse> delete(String path, {Map<String, dynamic>? body, bool auth = true}) =>
      _sendJson('DELETE', path, body: body, auth: auth);

  Future<ApiResponse> _sendJson(String method, String path,
      {Map<String, dynamic>? body, bool auth = true, Duration? timeout}) {
    Future<http.Response> req() {
      final h = _headers(auth: auth, json: body != null || method != 'DELETE');
      final enc = body != null ? jsonEncode(body) : null;
      if (method == 'PATCH') return _client.patch(_uri(path), headers: h, body: enc);
      if (method == 'DELETE') return _client.delete(_uri(path), headers: h, body: enc);
      return _client.post(_uri(path), headers: h, body: enc);
    }
    return _send(req, auth: auth, timeout: timeout);
  }

  Future<ApiResponse> multipart(
    String method,
    String path, {
    Map<String, String>? fields,
    String? fileField,
    String? filePath,
    List<int>? fileBytes,
    String? fileName,
    Duration? timeout,
  }) =>
      _send(() async {
        final req = http.MultipartRequest(method, _uri(path));
        req.headers.addAll(_headers(auth: true));
        if (fields != null) req.fields.addAll(fields);
        if (fileField != null && filePath != null && filePath.isNotEmpty) {
          req.files.add(await http.MultipartFile.fromPath(fileField, filePath));
        } else if (fileField != null && fileBytes != null) {
          req.files.add(http.MultipartFile.fromBytes(
            fileField,
            fileBytes,
            filename: fileName ?? 'upload.bin',
          ));
        }
        return http.Response.fromStream(await req.send());
      }, timeout: timeout);

  Future<ApiResponse> _send(
    Future<http.Response> Function() request, {
    bool auth = true,
    bool retried = false,
    Duration? timeout,
  }) async {
    try {
      final res = await request().timeout(timeout ?? ApiConfig.timeout);
      if (res.statusCode == 401 && auth && !retried) {
        if (await _tryRefresh()) {
          return await _send(request, auth: auth, retried: true, timeout: timeout);
        }
        await TokenStorage.clear();
        onUnauthorized?.call();
      }
      return _parse(res);
    } on SocketException catch (e) {
      throw ApiException.network(e.message);
    } on TimeoutException {
      throw ApiException.network('Request timed out. Please try again.');
    } on http.ClientException catch (e) {
      throw ApiException.network(e.message);
    }
  }

  Future<bool> _tryRefresh() async {
    final rt = TokenStorage.refreshToken;
    if (rt == null || rt.isEmpty) return false;
    _refreshFuture ??= _performRefresh(rt);
    try {
      return await _refreshFuture!;
    } finally {
      _refreshFuture = null;
    }
  }

  Future<bool> _performRefresh(String rt) async {
    try {
      final res = await _client
          .post(
            _uri('/auth/refresh'),
            headers: _headers(auth: false, json: true),
            body: jsonEncode({'refreshToken': rt}),
          )
          .timeout(ApiConfig.timeout);
      if (res.statusCode < 200 || res.statusCode >= 300) return false;
      final parsed = jsonDecode(res.body);
      final data = parsed is Map<String, dynamic> ? parsed['data'] : null;
      if (data is Map<String, dynamic> && data['accessToken'] is String) {
        await TokenStorage.saveTokens(
          accessToken: data['accessToken'] as String,
          refreshToken: data['refreshToken'] as String?,
        );
        return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  ApiResponse _parse(http.Response res) {
    Map<String, dynamic> json = {};
    if (res.body.isNotEmpty) {
      try {
        final decoded = jsonDecode(res.body);
        if (decoded is Map<String, dynamic>) json = decoded;
      } catch (_) {
        if (res.statusCode >= 400) {
          final ngrokCode = res.headers['ngrok-error-code'];
          if (ngrokCode != null && ngrokCode.isNotEmpty) {
            throw ApiException(
              statusCode: res.statusCode,
              code: ngrokCode,
              message:
                  'Server tunnel is offline ($ngrokCode). Please restart the backend ngrok tunnel.',
            );
          }
          throw ApiException(
            statusCode: res.statusCode,
            message: 'Server error (${res.statusCode})',
          );
        }
      }
    }
    if (res.statusCode >= 200 && res.statusCode < 300 && json['success'] != false) {
      return ApiResponse(
        data: json['data'],
        meta: json['meta'] is Map<String, dynamic>
            ? json['meta'] as Map<String, dynamic>
            : null,
        message: (json['message'] as String?) ?? '',
      );
    }
    final ngrokCode = res.headers['ngrok-error-code'];
    if (ngrokCode != null && ngrokCode.isNotEmpty) {
      throw ApiException(
        statusCode: res.statusCode,
        code: ngrokCode,
        message:
            'Server tunnel is offline ($ngrokCode). Please restart the backend ngrok tunnel.',
      );
    }
    throw ApiException.fromJson(res.statusCode, json);
  }
}
