import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api/accounting_api.dart';
import 'auth/auth_gate.dart';
import 'auth/platform_auth.dart';
import 'core/i18n/fallback_delegate.dart';
import 'core/i18n/locale_notifier.dart';
import 'core/l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  final prefs = await SharedPreferences.getInstance();
  final locale = LocaleNotifier(prefs)..restore();
  final sessions = SessionStore(prefs);
  final api = AccountingApi(
    accessToken: () => sessions.current?.accessToken,
    onUnauthorized: () => sessions.clear(),
  );
  runApp(AccountingApp(locale: locale, sessions: sessions, api: api, auth: PlatformAuth()));
}

class AccountingApp extends StatelessWidget {
  const AccountingApp({super.key, required this.locale, required this.sessions, required this.api, required this.auth});

  final LocaleNotifier locale;
  final SessionStore sessions;
  final AccountingApi api;
  final PlatformAuth auth;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: locale,
      builder: (context, _) => MaterialApp(
        title: 'Ayanlab Accounting',
        theme: ThemeData(colorSchemeSeed: const Color(0xFF2555D6), useMaterial3: true),
        locale: locale.locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          FallbackDelegate<MaterialLocalizations>(GlobalMaterialLocalizations.delegate),
          FallbackDelegate<WidgetsLocalizations>(GlobalWidgetsLocalizations.delegate),
          FallbackDelegate<CupertinoLocalizations>(GlobalCupertinoLocalizations.delegate),
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: AuthGate(store: sessions, auth: auth, api: api, locale: locale),
      ),
    );
  }
}
