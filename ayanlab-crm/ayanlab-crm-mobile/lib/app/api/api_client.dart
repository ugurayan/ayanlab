import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;

import '../config.dart';

class ApiException implements Exception {
  final int status;
  final String message;
  const ApiException(this.status, this.message);

  bool get isForbidden => status == 403;

  @override
  String toString() => message;
}

/// Auth material the API client attaches to every CRM request.
class ApiAuth {
  final String accessToken;
  final String refreshToken;
  final String profileId;
  final String orgId;
  const ApiAuth({
    required this.accessToken,
    required this.refreshToken,
    required this.profileId,
    required this.orgId,
  });
}

/// Thin JSON client for the platform (`/core`) and the CRM (`/crm`) APIs.
/// Responses use the `ApiResponse` envelope; this unwraps `data` and maps failures to [ApiException].
class ApiClient {
  ApiClient._();
  static final ApiClient instance = ApiClient._();

  final http.Client _http = http.Client();
  final Random _random = Random.secure();

  /// Set after sign-in; null while signed out (login only needs app headers).
  ApiAuth? auth;

  String _uuid() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    String hex(int from, int to) =>
        bytes.sublist(from, to).map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return '${hex(0, 4)}-${hex(4, 6)}-${hex(6, 8)}-${hex(8, 10)}-${hex(10, 16)}';
  }

  Map<String, String> _headers({bool withAuth = true}) {
    final headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'X-Correlation-Id': _uuid(),
      'X-App-Id': AppConfig.appId,
      'X-Client-Type': AppConfig.clientType,
      'X-Client-Language': AppConfig.language,
    };
    final a = auth;
    if (withAuth && a != null) {
      headers['Authorization'] = 'Bearer ${a.accessToken}';
      headers['X-Client-Token'] = a.accessToken;
      headers['X-Client-Refresh-Token'] = a.refreshToken;
      headers['X-Profile-Id'] = a.profileId;
      headers['X-Org-Id'] = a.orgId;
    }
    return headers;
  }

  Future<dynamic> _send(
    String base,
    String method,
    String path, {
    Object? body,
    Map<String, String>? query,
    bool withAuth = true,
  }) async {
    var uri = Uri.parse('$base$path');
    if (query != null && query.isNotEmpty) {
      uri = uri.replace(queryParameters: {...uri.queryParameters, ...query});
    }
    final headers = _headers(withAuth: withAuth);
    final encoded = body == null ? null : jsonEncode(body);
    late http.Response response;
    try {
      final request = http.Request(method, uri)..headers.addAll(headers);
      if (encoded != null) request.body = encoded;
      final streamed = await _http.send(request).timeout(const Duration(seconds: 20));
      response = await http.Response.fromStream(streamed);
    } catch (_) {
      throw const ApiException(0, 'Cannot reach the server. Check that the backend is running.');
    }
    Map<String, dynamic>? parsed;
    try {
      final decoded = response.body.isEmpty ? null : jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) parsed = decoded;
    } catch (_) {
      parsed = null;
    }
    final ok = response.statusCode >= 200 && response.statusCode < 300 && parsed?['success'] != false;
    if (!ok) {
      final message = parsed?['message'] as String? ??
          (response.statusCode == 403
              ? 'Your access profile does not allow this action.'
              : 'Request failed (${response.statusCode}).');
      throw ApiException(response.statusCode, message);
    }
    return parsed?['data'];
  }

  /// Platform endpoints (`/core/...`).
  Future<dynamic> platform(String method, String path, {Object? body, bool withAuth = false}) =>
      _send(AppConfig.platformBase, method, path, body: body, withAuth: withAuth);

  /// CRM endpoints (`/crm/...`).
  Future<dynamic> get(String path, {Map<String, String>? query}) =>
      _send(AppConfig.crmBase, 'GET', path, query: query);
  Future<dynamic> post(String path, {Object? body}) => _send(AppConfig.crmBase, 'POST', path, body: body ?? {});
  Future<dynamic> put(String path, {Object? body}) => _send(AppConfig.crmBase, 'PUT', path, body: body ?? {});
  Future<dynamic> patch(String path, {Object? body}) => _send(AppConfig.crmBase, 'PATCH', path, body: body ?? {});
  Future<dynamic> delete(String path) => _send(AppConfig.crmBase, 'DELETE', path);
}
