import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../config.dart';

class AuthException implements Exception {
  AuthException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Platform token'ı. Kimlik platformda; uygulama yalnızca token'ı saklar.
class AuthSession {
  const AuthSession({required this.accessToken, required this.email, this.refreshToken});
  final String accessToken;
  final String email;
  /// Platform refresh token. Token-protected identity endpoints need it in X-Client-Refresh-Token.
  final String? refreshToken;

  Map<String, dynamic> toJson() => {'accessToken': accessToken, 'email': email, 'refreshToken': refreshToken};

  static AuthSession? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final token = raw['accessToken'];
    if (token is! String || token.isEmpty) return null;
    final refresh = raw['refreshToken'];
    return AuthSession(
      accessToken: token,
      email: (raw['email'] as String?) ?? '',
      refreshToken: refresh is String && refresh.isNotEmpty ? refresh : null,
    );
  }
}

/// Oturumu SharedPreferences'ta tutar; değişince dinleyicileri (AuthGate) bilgilendirir.
class SessionStore extends ChangeNotifier {
  SessionStore(this._prefs) : _current = _load(_prefs);

  static const _key = 'accounting.session';
  final SharedPreferences _prefs;
  AuthSession? _current;

  AuthSession? get current => _current;

  static AuthSession? _load(SharedPreferences prefs) {
    final raw = prefs.getString(_key);
    if (raw == null) return null;
    try {
      return AuthSession.fromJson(jsonDecode(raw));
    } catch (_) {
      return null;
    }
  }

  Future<void> save(AuthSession session) async {
    _current = session;
    await _prefs.setString(_key, jsonEncode(session.toJson()));
    notifyListeners();
  }

  Future<void> clear() async {
    _current = null;
    await _prefs.remove(_key);
    notifyListeners();
  }
}

/// Platform kimlik uçları: giriş, kayıt, şifre ve kullanıcı adı kurtarma.
class PlatformAuth {
  PlatformAuth({http.Client? client, String? baseUrl})
      : _client = client ?? http.Client(),
        _base = '${baseUrl ?? platformBase}/core/api';

  final http.Client _client;
  final String _base;

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'X-App-Id': appId,
        'X-Client-Type': clientType,
        'X-Client-Language': clientLanguage,
        'X-Correlation-Id': _correlationId(),
      };

  /// Random RFC 4122 v4 id; the platform requires one on every identity request.
  static String _correlationId() {
    final r = Random.secure();
    String hex(int n) => List.generate(n, (_) => r.nextInt(16).toRadixString(16)).join();
    return '${hex(8)}-${hex(4)}-4${hex(3)}-${(8 + r.nextInt(4)).toRadixString(16)}${hex(3)}-${hex(12)}';
  }

  Future<dynamic> _post(String path, Map<String, dynamic> body, {String? token, String? refreshToken}) async {
    final headers = token == null
        ? _headers
        : {
            ..._headers,
            'Authorization': 'Bearer $token',
            'X-Client-Token': token,
            'X-Client-Refresh-Token': ?refreshToken,
          };
    final res = await _client.post(Uri.parse('$_base$path'), headers: headers, body: jsonEncode(body));
    final decoded = res.body.isEmpty ? <String, dynamic>{} : jsonDecode(res.body);
    final map = decoded is Map ? decoded : <String, dynamic>{};
    if (res.statusCode >= 400 || map['success'] == false) {
      throw AuthException((map['message'] as String?) ?? 'Request failed.');
    }
    return map['data'];
  }

  /// Giriş. Platform token dönmezse kullanıcıya genel hata gösterilir.
  Future<AuthSession> login(String email, String password) async {
    final data = await _post('/login', {'email': email, 'password': password});
    final session = AuthSession.fromJson({
      'accessToken': data is Map ? data['accessToken'] : null,
      'refreshToken': data is Map ? data['refreshToken'] : null,
      'email': email,
    });
    if (session == null) throw AuthException('Invalid email or password.');
    return session;
  }

  /// Kayıt. Platform oturum açıyorsa oturum döner; açmıyorsa null (kullanıcı girişe yönlendirilir).
  Future<AuthSession?> signup({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phone,
  }) async {
    final data = await _post('/register', {
      'email': email,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
      'phone': phone,
      'phoneCountryIso': 'US',
      'sendEmail': true,
    });
    return AuthSession.fromJson({
      'accessToken': data is Map ? data['accessToken'] : null,
      'refreshToken': data is Map ? data['refreshToken'] : null,
      'email': email,
    });
  }

  /// Sonuç her zaman aynıdır; platform hesap varlığını sızdırmaz. Yanıttaki veri kullanılmaz.
  Future<void> requestPasswordReset(String emailOrMobile) =>
      _post('/forgot-password', {'emailOrMobile': emailOrMobile});

  Future<void> resetPassword(String token, String newPassword) =>
      _post('/reset-password', {'token': token, 'newPassword': newPassword});

  Future<void> requestUsernameReminder(String emailOrMobile) =>
      _post('/forgot-username', {'emailOrMobile': emailOrMobile});

  /// Sign-up check: is this email or mobile already registered for this app? Called when the field loses focus.
  Future<({bool emailTaken, bool mobileTaken})> checkAvailability({String? email, String? mobile}) async {
    final body = <String, dynamic>{'email': ?email, 'mobile': ?mobile};
    final data = await _post('/availability', body);
    final map = data is Map ? data : const <String, dynamic>{};
    return (emailTaken: map['emailTaken'] == true, mobileTaken: map['mobileTaken'] == true);
  }

  /// Sends a code to the signed-in user's own email ("email") or mobile ("sms") through the platform.
  Future<bool> sendVerification(String token, String? refreshToken, String channel) async {
    final data = await _post('/me/verification/send', {'channel': channel}, token: token, refreshToken: refreshToken);
    return data is Map && data['sent'] == true;
  }

  /// Confirms the code. Returns true only when the platform accepted it.
  Future<bool> confirmVerification(String token, String? refreshToken, String channel, String code) async {
    final data = await _post('/me/verification/confirm', {'channel': channel, 'code': code}, token: token, refreshToken: refreshToken);
    return data == true;
  }
}
