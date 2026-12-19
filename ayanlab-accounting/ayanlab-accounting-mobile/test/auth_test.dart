import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ayanlab_accounting_mobile/auth/permissions.dart';
import 'package:ayanlab_accounting_mobile/auth/platform_auth.dart';

http.Response _json(Map<String, dynamic> body, [int status = 200]) =>
    http.Response(jsonEncode(body), status, headers: {'content-type': 'application/json'});

void main() {
  group('canPermission', () {
    test('exact grant matches', () {
      expect(canPermission(['accounting:invoices:read'], 'accounting:invoices:read'), isTrue);
    });
    test('wildcards per segment', () {
      expect(canPermission(['accounting:*:read'], 'accounting:quotes:read'), isTrue);
      expect(canPermission(['accounting:*:*'], 'accounting:business:update'), isTrue);
      expect(canPermission(['accounting:invoices:*'], 'accounting:invoices:approve'), isTrue);
    });
    test('viewer cannot write, unrelated resource is denied', () {
      expect(canPermission(['accounting:*:read'], 'accounting:invoices:create'), isFalse);
      expect(canPermission(['accounting:invoices:read'], 'accounting:quotes:read'), isFalse);
    });
    test('empty grants deny everything', () {
      expect(canPermission(const [], 'accounting:dashboard:read'), isFalse);
    });
  });

  group('PlatformAuth', () {
    test('login returns the platform token and sends the app id', () async {
      late http.Request captured;
      final auth = PlatformAuth(
        baseUrl: 'http://platform',
        client: MockClient((req) async {
          captured = req;
          return _json({'success': true, 'data': {'accessToken': 'tok-1'}});
        }),
      );
      final session = await auth.login('owner@accounting.test', 'pw-value');
      expect(session.accessToken, 'tok-1');
      expect(session.email, 'owner@accounting.test');
      expect(captured.url.toString(), 'http://platform/core/api/login');
      expect(captured.headers['X-App-Id'], 'b7d2c9a4-3e1f-4f6b-9a8e-2c5d7f10a6e3');
      expect(captured.headers['X-Client-Type'], 'Mobile');
    });

    test('failed login surfaces the platform message', () async {
      final auth = PlatformAuth(
        baseUrl: 'http://platform',
        client: MockClient((_) async => _json({'success': false, 'message': 'Bad credentials'}, 401)),
      );
      expect(() => auth.login('x@y.z', 'nope'), throwsA(isA<AuthException>().having((e) => e.message, 'message', 'Bad credentials')));
    });

    test('signup without a token asks the user to sign in', () async {
      final auth = PlatformAuth(
        baseUrl: 'http://platform',
        client: MockClient((_) async => _json({'success': true, 'data': null})),
      );
      final session = await auth.signup(
        email: 'new@x.test', password: 'Longer-pass1', firstName: 'A', lastName: 'B', phone: '2125550999',
      );
      expect(session, isNull);
    });

    test('password reset ignores the returned data', () async {
      final auth = PlatformAuth(
        baseUrl: 'http://platform',
        client: MockClient((_) async => _json({'success': true, 'data': 'should-not-be-used'})),
      );
      await auth.requestPasswordReset('owner@accounting.test');
    });
  });

  group('SessionStore', () {
    test('saves, restores and clears the session', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final store = SessionStore(prefs);
      expect(store.current, isNull);
      await store.save(const AuthSession(accessToken: 'abc', email: 'a@b.c'));
      expect(SessionStore(prefs).current?.accessToken, 'abc');
      await store.clear();
      expect(SessionStore(prefs).current, isNull);
    });
  });
}
