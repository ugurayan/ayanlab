import 'package:ayanlab_crm_mobile/core/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:ayanlab_crm_mobile/core/state/app_state.dart';
import 'package:ayanlab_crm_mobile/app/theme/theme_controller.dart';
import 'package:ayanlab_crm_mobile/features/auth/login_page.dart';
import 'package:ayanlab_crm_mobile/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('sign-in screen follows the saved language', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{'ayanlab.language': 'tr'});
    final prefs = await SharedPreferences.getInstance();
    final locale = LocaleNotifier(prefs)..restore();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: locale),
          ChangeNotifierProvider.value(value: ThemeController(prefs)),
        ],
        child: const CrmApp(),
      ),
    );
    await tester.pumpAndSettle();

    final tr = lookupAppLocalizations(const Locale('tr'));
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.text(tr.signIn), findsWidgets);
  });

  testWidgets('languages without Material strings still render', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{'ayanlab.language': 'pcm'});
    final prefs = await SharedPreferences.getInstance();
    final locale = LocaleNotifier(prefs)..restore();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: locale),
          ChangeNotifierProvider.value(value: ThemeController(prefs)),
        ],
        child: const CrmApp(),
      ),
    );
    await tester.pumpAndSettle();

    final pcm = lookupAppLocalizations(const Locale('pcm'));
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.text(pcm.signIn), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
