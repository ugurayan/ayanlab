import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/inbox/inbox_widgets.dart';
import 'app/nav/transitions.dart';
import 'app/session/session.dart';
import 'app/theme/app_theme.dart';
import 'app/theme/theme_controller.dart';
import 'core/l10n/app_localizations.dart';
import 'core/state/app_state.dart';
import 'features/auth/login_page.dart';
import 'features/shell/app_tabs.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  await initializeDateFormatting();
  final locale = LocaleNotifier(prefs)..restore();
  final theme = ThemeController(prefs);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: locale),
        ChangeNotifierProvider.value(value: theme),
      ],
      child: const CrmApp(),
    ),
  );
}

class CrmApp extends StatelessWidget {
  const CrmApp({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleNotifier>();
    final theme = context.watch<ThemeController>();
    return MaterialApp(
      title: 'ayanlab CRM',
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: theme.themeMode,
      // Cross-fades the Material theme when the appearance changes.
      themeAnimationDuration: const Duration(milliseconds: 280),
      themeAnimationCurve: Curves.easeOutCubic,
      locale: locale.locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        _FallbackDelegate<MaterialLocalizations>(GlobalMaterialLocalizations.delegate),
        _FallbackDelegate<WidgetsLocalizations>(GlobalWidgetsLocalizations.delegate),
        _FallbackDelegate<CupertinoLocalizations>(GlobalCupertinoLocalizations.delegate),
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      onGenerateTitle: (ctx) => AppLocalizations.of(ctx)!.appName,
      home: const _Gate(),
    );
  }
}

/// Flutter's Material, Widgets and Cupertino strings do not cover every app language (for example
/// Nigerian Pidgin or Hausa). This delegate accepts any locale and loads English for the framework
/// strings when the language has none, so the app's own strings still follow the chosen language.
class _FallbackDelegate<T> extends LocalizationsDelegate<T> {
  const _FallbackDelegate(this.inner);

  final LocalizationsDelegate<T> inner;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<T> load(Locale locale) =>
      inner.load(inner.isSupported(locale) ? locale : const Locale('en'));

  @override
  bool shouldReload(LocalizationsDelegate<T> old) => false;
}

/// Restores a saved session (if any) and routes to home or sign-in.
class _Gate extends StatefulWidget {
  const _Gate();

  @override
  State<_Gate> createState() => _GateState();
}

class _GateState extends State<_Gate> {
  late final Future<void> _restore = AppSession.instance.restore();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _restore,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        return AppSession.instance.isSignedIn
            ? const PresenceHeartbeat(child: AppTabs())
            : const LoginPage();
      },
    );
  }
}

/// Exposed so other screens can start a fresh drill-down with the shared transition.
Route<void> entryRoute(Widget page) => slideRoute<void>(page);
