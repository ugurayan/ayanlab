import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';

import 'api_config.dart';

/// Thin JSON client with AyanLabs client headers.
class HrmApiClient {
  HrmApiClient({
    http.Client? client,
    this.accessToken,
    this.refreshToken,
    this.language = 'en',
  }) : _client = client ?? http.Client();

  final http.Client _client;
  String? accessToken;
  String? refreshToken;
  String language;

  Uri _uri(String path, {bool platform = false}) {
    final raw = platform ? ApiConfig.platformBaseUrl : ApiConfig.baseUrl;
    final base = raw.endsWith('/') ? raw.substring(0, raw.length - 1) : raw;
    final p = path.startsWith('/') ? path : '/$path';
    return Uri.parse('$base$p');
  }

  Map<String, String> _headers({bool requireTokens = true}) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'X-Correlation-Id': const Uuid().v4(),
      'X-App-Id': ApiConfig.appId,
      'X-Client-Type': 'Mobile',
      'X-Client-Language': language,
    };
    final token = accessToken;
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
      headers['X-Client-Token'] = token;
    } else if (requireTokens) {
      // Dev stub so local backends with soft auth can still be hit.
      headers['X-Client-Token'] = 'mobile-mock-token';
    }
    final refresh = refreshToken;
    if (refresh != null && refresh.isNotEmpty) {
      headers['X-Client-Refresh-Token'] = refresh;
    } else if (requireTokens) {
      headers['X-Client-Refresh-Token'] = 'mobile-mock-refresh';
    }
    return headers;
  }

  Future<Map<String, dynamic>> getJson(String path) =>
      _withRefresh(() => _client.get(_uri(path), headers: _headers()));

  Future<Map<String, dynamic>> postJson(String path, Object body) =>
      _withRefresh(
        () => _client.post(
          _uri(path),
          headers: _headers(),
          body: jsonEncode(body),
        ),
      );

  /// Public auth endpoints (register/login) — no mock tokens required.
  Future<Map<String, dynamic>> postJsonPublic(String path, Object body) async {
    final res = await _client.post(
      _uri(path),
      headers: _headers(requireTokens: false),
      body: jsonEncode(body),
    );
    return _decode(res);
  }

  Future<Map<String, dynamic>> putJson(String path, Object body) =>
      _withRefresh(
        () => _client.put(
          _uri(path),
          headers: _headers(),
          body: jsonEncode(body),
        ),
      );

  Future<Map<String, dynamic>> deleteJson(String path) =>
      _withRefresh(() => _client.delete(_uri(path), headers: _headers()));

  /// Silent token refresh on 401 (M3-32 · AKIŞ-29). Mock: rotate local tokens.
  Future<Map<String, dynamic>> _withRefresh(
    Future<http.Response> Function() send,
  ) async {
    var res = await send();
    if (res.statusCode == 401) {
      final refreshed = await tryRefreshTokens();
      if (refreshed) {
        res = await send();
      }
    }
    return _decode(res);
  }

  /// Returns true if access/refresh tokens were updated.
  Future<bool> tryRefreshTokens() async {
    final refresh = refreshToken;
    if (refresh == null || refresh.isEmpty) return false;
    try {
      // Platform refresh endpoint (mock-friendly). Local stubs keep mock tokens.
      if (!ApiConfig.useRemote) {
        accessToken = 'mobile-mock-token-refreshed';
        refreshToken = 'mobile-mock-refresh-rotated';
        return true;
      }
      final res = await _client.post(
        _uri('/core/api/refresh', platform: true),
        headers: _headers(requireTokens: false)
          ..['X-Client-Refresh-Token'] = refresh,
        body: jsonEncode({'refreshToken': refresh}),
      );
      if (res.statusCode >= 400) return false;
      final body = jsonDecode(res.body);
      if (body is! Map) return false;
      final data = body['data'] is Map ? body['data'] as Map : body;
      final nextAccess = data['accessToken']?.toString();
      final nextRefresh = data['refreshToken']?.toString();
      if (nextAccess == null || nextAccess.isEmpty) return false;
      accessToken = nextAccess;
      if (nextRefresh != null && nextRefresh.isNotEmpty) {
        refreshToken = nextRefresh;
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  Map<String, dynamic> _decode(http.Response res) {
    final raw = res.body.isEmpty ? '{}' : res.body;
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw HrmApiException(res.statusCode, 'Unexpected response shape');
    }
    if (res.statusCode >= 400 || decoded['success'] == false) {
      final err = decoded['error'];
      final message = decoded['message']?.toString() ??
          (err is Map ? err['message']?.toString() : null) ??
          'Request failed';
      throw HrmApiException(res.statusCode, message, body: decoded);
    }
    return decoded;
  }

  void close() => _client.close();
}

class HrmApiException implements Exception {
  HrmApiException(this.statusCode, this.message, {this.body});

  final int statusCode;
  final String message;
  final Map<String, dynamic>? body;

  @override
  String toString() => 'HrmApiException($statusCode): $message';
}
