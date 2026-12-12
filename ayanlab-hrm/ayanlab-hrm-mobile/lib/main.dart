import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/i18n/locale_catalog.dart';
import 'core/l10n/app_localizations.dart';
import 'core/l10n/fallback_material_localizations.dart';
import 'core/security/profile_store.dart';
import 'core/state/app_state.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/forgot_password_page.dart';
import 'features/auth/login_page.dart';
import 'features/auth/oauth_link_handler.dart';
import 'features/auth/onboarding_page.dart';
import 'features/auth/register_page.dart';
import 'features/auth/splash_page.dart';
import 'features/notifications/notifications_page.dart';
import 'features/profile/about_page.dart';
import 'features/profile/edit_profile_page.dart';
import 'features/profile/help_page.dart';
import 'features/profile/photo_store.dart';
import 'features/profile/security_page.dart';
import 'features/profile/settings_page.dart';
import 'features/profile/terms_page.dart';
import 'features/shell/main_shell.dart';
import 'features/staffing/account_pages.dart';
import 'features/staffing/job_detail_page.dart';
import 'features/staffing/staffing_store.dart';
import 'features/worker/contribute_page.dart';
import 'features/worker/onboarding_checklist_page.dart';
import 'features/worker/otp_login_page.dart';
import 'features/worker/referral_page.dart';
import 'features/worker/worker_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  final prefs = await SharedPreferences.getInstance();

  final session = SessionNotifier(prefs);
  final locale = LocaleNotifier(prefs);
  final theme = ThemeNotifier(prefs);
  final profiles = ProfileStore(prefs);
  await restoreAppState(session: session, locale: locale, theme: theme);
  if (session.isLoggedIn) {
    profiles.bootstrapForUser(email: session.email, name: session.name);
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: session),
        ChangeNotifierProvider.value(value: locale),
        ChangeNotifierProvider.value(value: theme),
        ChangeNotifierProvider.value(value: profiles),
        ChangeNotifierProvider(create: (_) => PhotoStore(prefs)),
        ChangeNotifierProvider(create: (_) => StaffingStore()),
        ChangeNotifierProvider(create: (_) => WorkerStore()),
      ],
      child: const AyanLabApp(),
    ),
  );
}

class AyanLabApp extends StatelessWidget {
  const AyanLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleNotifier>();
    final theme = context.watch<ThemeNotifier>();
    final activeTag = locale.tag;

    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appName,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        FallbackMaterialLocalizationsDelegate(),
        FallbackCupertinoLocalizationsDelegate(),
        FallbackWidgetsLocalizationsDelegate(),
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale.locale,
      localeResolutionCallback: (deviceLocale, supported) {
        if (activeTag != null && isAppLanguage(activeTag)) {
          return Locale(activeTag);
        }
        if (deviceLocale != null) {
          for (final s in supported) {
            if (s.languageCode == deviceLocale.languageCode) return s;
          }
        }
        return const Locale('en');
      },
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: theme.mode,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        final code = Localizations.localeOf(context).languageCode;
        final rtl = isRtlLanguage(code);
        return OauthLinkHandler(
          child: Directionality(
            textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
      home: const _SplashGate(),
      onGenerateRoute: (settings) {
        if (settings.name == kJobRoute && settings.arguments is String) {
          return MaterialPageRoute<void>(
            builder: (_) => JobDetailPage(jobId: settings.arguments! as String),
          );
        }
        return null;
      },
      routes: {
        '/onboarding': (_) => const OnboardingPage(),
        '/login': (_) => const LoginPage(),
        '/register': (_) => const RegisterPage(),
        '/forgot': (_) => const ForgotPasswordPage(),
        '/shell': (_) => const MainShell(),
        '/profile/edit': (_) => const EditProfilePage(),
        '/settings': (_) => const SettingsPage(),
        '/security': (_) => const SecurityPage(),
        '/help': (_) => const HelpPage(),
        '/notifications': (ctx) => Scaffold(
              appBar: AppBar(title: Text(AppLocalizations.of(ctx)!.tabNotifications)),
              body: const NotificationsPage(),
            ),
        '/about': (_) => const AboutPage(),
        '/terms': (_) => const TermsPage(),
        '/account/password': (_) => const ChangePasswordPage(),
        '/account/delete': (_) => const DeleteAccountPage(),
        '/referrals': (_) => const ReferralPage(),
        '/auth/otp': (_) => const OtpLoginPage(),
        '/onboarding/checklist': (_) => const OnboardingChecklistPage(),
        '/contribute': (_) => const ContributePage(),
      },
    );
  }
}

/// Waits for the first frame so SharedPreferences-backed state is restored,
/// then shows the splash with the onboarding flag.
class _SplashGate extends StatelessWidget {
  const _SplashGate();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: SharedPreferences.getInstance()
          .then((p) => p.getBool('onboarding.seen') ?? false),
      builder: (context, snapshot) {
        return SplashPage(onboardingSeen: snapshot.data ?? false);
      },
    );
  }
}
