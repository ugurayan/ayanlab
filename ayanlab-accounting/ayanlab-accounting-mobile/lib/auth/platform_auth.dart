import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../config.dart';
import '../onboarding/onboarding_models.dart';

class AuthException implements Exception {
  AuthException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Platform token'ı. Kimlik platformda; uygulama yalnızca token'ı saklar.
class AuthSession {
  const AuthSession({
    required this.accessToken,
    required this.email,
    this.refreshToken,
  });
  final String accessToken;
  final String email;

  /// Platform refresh token. Token-protected identity endpoints need it in X-Client-Refresh-Token.
  final String? refreshToken;

  Map<String, dynamic> toJson() => {
    'accessToken': accessToken,
    'email': email,
    'refreshToken': refreshToken,
  };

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
    String hex(int n) =>
        List.generate(n, (_) => r.nextInt(16).toRadixString(16)).join();
    return '${hex(8)}-${hex(4)}-4${hex(3)}-${(8 + r.nextInt(4)).toRadixString(16)}${hex(3)}-${hex(12)}';
  }

  Future<dynamic> _post(
    String path,
    Map<String, dynamic> body, {
    String? token,
    String? refreshToken,
  }) async {
    final headers = token == null
        ? _headers
        : {
            ..._headers,
            'Authorization': 'Bearer $token',
            'X-Client-Token': token,
            'X-Client-Refresh-Token': ?refreshToken,
          };
    final res = await _client.post(
      Uri.parse('$_base$path'),
      headers: headers,
      body: jsonEncode(body),
    );
    final decoded = res.body.isEmpty
        ? <String, dynamic>{}
        : jsonDecode(res.body);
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
  Future<({bool emailTaken, bool mobileTaken})> checkAvailability({
    String? email,
    String? mobile,
  }) async {
    final body = <String, dynamic>{'email': ?email, 'mobile': ?mobile};
    final data = await _post('/availability', body);
    final map = data is Map ? data : const <String, dynamic>{};
    return (
      emailTaken: map['emailTaken'] == true,
      mobileTaken: map['mobileTaken'] == true,
    );
  }

  /// Authenticated request for the signed-in user: sends both identity headers the platform requires.
  Future<dynamic> request(
    String method,
    String path, {
    Map<String, dynamic>? body,
    required AuthSession session,
  }) async {
    final headers = {
      ..._headers,
      'Authorization': 'Bearer ${session.accessToken}',
      'X-Client-Token': session.accessToken,
      'X-Client-Refresh-Token': ?session.refreshToken,
    };
    final uri = Uri.parse('$_base$path');
    final encoded = jsonEncode(body ?? <String, dynamic>{});
    final http.Response res = switch (method) {
      'GET' => await _client.get(uri, headers: headers),
      'PUT' => await _client.put(uri, headers: headers, body: encoded),
      _ => await _client.post(uri, headers: headers, body: encoded),
    };
    final decoded = res.body.isEmpty
        ? <String, dynamic>{}
        : jsonDecode(res.body);
    final map = decoded is Map ? decoded : <String, dynamic>{};
    if (res.statusCode >= 400 || map['success'] == false) {
      throw AuthException((map['message'] as String?) ?? 'Request failed.');
    }
    return map['data'];
  }

  /// Sends the email and SMS codes in the background after sign-up. A failure is logged, never shown.
  Future<void> sendVerificationQuietly(AuthSession session) async {
    for (final channel in const ['email', 'sms']) {
      try {
        await request(
          'POST',
          '/me/verification/send',
          body: {'channel': channel},
          session: session,
        );
      } catch (e) {
        debugPrint('verification code ($channel) not sent: $e');
      }
    }
  }

  /// Sends a code the user asked for. Returns true when the platform reports it was delivered.
  Future<bool> sendVerification(AuthSession session, String channel) async {
    final data = await request(
      'POST',
      '/me/verification/send',
      body: {'channel': channel},
      session: session,
    );
    return data is Map && data['sent'] == true;
  }

  /// Confirms a code. Returns true only when the platform accepted it.
  Future<bool> confirmVerification(
    AuthSession session,
    String channel,
    String code,
  ) async {
    final data = await request(
      'POST',
      '/me/verification/confirm',
      body: {'channel': channel, 'code': code},
      session: session,
    );
    return data == true;
  }

  Future<MeInfo> me(AuthSession session) async => MeInfo.fromJson(
    Map<String, dynamic>.from(
      await request('GET', '/me', session: session) as Map,
    ),
  );

  Future<List<OrgStatus>> orgStatuses(AuthSession session) async {
    final data =
        await request('GET', '/onboarding/me', session: session) as List;
    return [
      for (final e in data)
        OrgStatus.fromJson(Map<String, dynamic>.from(e as Map)),
    ];
  }

  Future<List<DocRequirement>> documentRequirements(AuthSession session) async {
    final data =
        await request(
              'GET',
              '/onboarding/organizations/document-requirements',
              session: session,
            )
            as List;
    return [
      for (final e in data)
        DocRequirement.fromJson(Map<String, dynamic>.from(e as Map)),
    ];
  }

  Future<String> createOrganization(AuthSession session, String name) async {
    final data = await request(
      'POST',
      '/onboarding/organizations',
      body: {'name': name, 'appId': appId},
      session: session,
    );
    return (data as Map)['id'] as String;
  }

  Future<Map<String, dynamic>> companyProfile(
    AuthSession session,
    String orgId,
  ) async => Map<String, dynamic>.from(
    await request(
          'GET',
          '/onboarding/organizations/$orgId/profile',
          session: session,
        )
        as Map,
  );

  Future<void> saveCompanyProfile(
    AuthSession session,
    String orgId,
    Map<String, dynamic> body,
  ) => request(
    'PUT',
    '/onboarding/organizations/$orgId/profile',
    body: body,
    session: session,
  );

  Future<void> submitOrganization(AuthSession session, String orgId) => request(
    'POST',
    '/onboarding/organizations/$orgId/submit',
    session: session,
  );

  /// Approved organisations matching a name or code. Used by the join step of the sign-up wizard.
  Future<List<FoundOrg>> searchOrganizations(
    AuthSession session,
    String query,
  ) async {
    final data = await request(
      'GET',
      '/onboarding/organizations/search?q=${Uri.encodeQueryComponent(query)}',
      session: session,
    );
    return [
      for (final e in data as List)
        FoundOrg.fromJson(Map<String, dynamic>.from(e as Map)),
    ];
  }

  /// Asks to join an approved organisation. An admin of that organisation approves the request.
  /// The five sign-up agreements go with it; the platform stores them on the link and refuses unless all are true.
  Future<void> requestJoin(
    AuthSession session,
    String orgId,
    Map<String, dynamic> agreements,
  ) => request(
    'POST',
    '/onboarding/organizations/$orgId/join-requests',
    body: {'appId': appId, ...agreements},
    session: session,
  );
}
