import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api/accounting_api.dart';
import 'core/i18n/fallback_delegate.dart';
import 'core/i18n/locale_notifier.dart';
import 'core/l10n/app_localizations.dart';
import 'screens/home_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  final prefs = await SharedPreferences.getInstance();
  final locale = LocaleNotifier(prefs)..restore();
  runApp(AccountingApp(locale: locale));
}

class AccountingApp extends StatelessWidget {
  const AccountingApp({super.key, required this.locale});

  final LocaleNotifier locale;

  @override
  Widget build(BuildContext context) {
    final api = AccountingApi();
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
        home: HomeShell(api: api, locale: locale),
      ),
    );
  }
}
