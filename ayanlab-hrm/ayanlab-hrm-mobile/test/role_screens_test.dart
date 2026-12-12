import 'dart:convert';
import 'dart:io';

import 'package:ayanlab_hrm_mobile/core/i18n/locale_catalog.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/fallback_material_localizations.dart';
import 'package:ayanlab_hrm_mobile/core/nav/menu_catalog.dart';
import 'package:ayanlab_hrm_mobile/core/security/hrm_profile.dart';
import 'package:ayanlab_hrm_mobile/core/security/profile_store.dart';
import 'package:ayanlab_hrm_mobile/core/state/app_state.dart';
import 'package:ayanlab_hrm_mobile/features/admin/admin_list_page.dart';
import 'package:ayanlab_hrm_mobile/features/admin/admin_screen_specs.dart';
import 'package:ayanlab_hrm_mobile/features/dashboard/organization_dashboard_page.dart';
import 'package:ayanlab_hrm_mobile/features/dashboard/system_dashboard_page.dart';
import 'package:ayanlab_hrm_mobile/features/dashboard/user_dashboard_page.dart';
import 'package:ayanlab_hrm_mobile/features/dashboard/worker_dashboard_page.dart';
import 'package:ayanlab_hrm_mobile/features/shell/screen_registry.dart';
import 'package:ayanlab_hrm_mobile/features/staffing/staffing_store.dart';
import 'package:ayanlab_hrm_mobile/features/worker/worker_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _email = 'tester@example.com';
const _name = 'Tester';

AppLocalizations _loc(String tag) => lookupAppLocalizations(Locale(tag));

Future<void> _pump(
  WidgetTester tester,
  Widget child, {
  required String locale,
  double textScale = 1.0,
}) async {
  tester.view.physicalSize = const Size(400, 3200);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  SharedPreferences.setMockInitialValues(<String, Object>{});
  final prefs = await SharedPreferences.getInstance();
  final session = SessionNotifier(prefs)..login(email: _email);
  final profiles = ProfileStore(prefs)
    ..loadProfiles(mockProfilesForUser(email: _email, name: _name));

  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: session),
        ChangeNotifierProvider.value(value: profiles),
        ChangeNotifierProvider(create: (_) => WorkerStore()),
        ChangeNotifierProvider(create: (_) => StaffingStore()),
      ],
      child: MaterialApp(
        locale: Locale(locale),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          FallbackMaterialLocalizationsDelegate(),
          FallbackCupertinoLocalizationsDelegate(),
          FallbackWidgetsLocalizationsDelegate(),
        ],
        builder: (context, c) {
          final mq = MediaQuery.of(context);
          return Directionality(
            textDirection:
                isRtlLanguage(locale) ? TextDirection.rtl : TextDirection.ltr,
            child: MediaQuery(
              data: mq.copyWith(textScaler: TextScaler.linear(textScale)),
              child: c!,
            ),
          );
        },
        home: Scaffold(body: child),
      ),
    ),
  );
  // Let the mock stores finish their seed timers before asserting.
  await tester.pump(const Duration(seconds: 2));
}

void main() {
  final mockProfiles = mockProfilesForUser(email: _email, name: _name);
  WorkProfile profileOf(HrmProfileKind kind) =>
      mockProfiles.firstWhere((p) => p.kind == kind);

  group('navigation wiring', () {
    test('every menu destination of every profile kind has a real screen', () {
      final loc = _loc('en');
      for (final kind in HrmProfileKind.values) {
        for (final item in MenuCatalog.forKind(kind)) {
          final screen = screenForMenuId(
            loc,
            item.id,
            kind: kind,
            onNavigate: (_) {},
          );
          expect(
            screen,
            isNotNull,
            reason: '${kind.id} menu "${item.id}" would fall back to a '
                'placeholder',
          );
        }
      }
    });

    test('bottom tabs are capped at 5 and start with the role home', () {
      for (final profile in mockProfiles) {
        final bottom = MenuCatalog.bottomNavFor(profile);
        expect(bottom.length, lessThanOrEqualTo(5), reason: profile.id);
        if (profile.kind != HrmProfileKind.worker) {
          expect(
            bottom.first.id,
            'dashboard',
            reason: '${profile.id} should land on its dashboard',
          );
        }
      }
    });

    test('every role has a dashboard reachable from its menu', () {
      for (final profile in mockProfiles) {
        final visible = MenuCatalog.visibleFor(profile).map((m) => m.id);
        expect(visible, contains('dashboard'), reason: profile.id);
      }
    });

    test('each role gets its own dashboard widget', () {
      final loc = _loc('en');
      Widget dash(HrmProfileKind kind) => screenForMenuId(
            loc,
            'dashboard',
            kind: kind,
            onNavigate: (_) {},
          )!;
      expect(dash(HrmProfileKind.worker), isA<WorkerDashboardPage>());
      expect(dash(HrmProfileKind.organization),
          isA<OrganizationDashboardPage>());
      expect(dash(HrmProfileKind.system), isA<SystemDashboardPage>());
      expect(dash(HrmProfileKind.user), isA<UserDashboardPage>());
    });

    test('worker documents stay on the attire screen, not the admin list', () {
      final loc = _loc('en');
      final worker = screenForMenuId(
        loc,
        'documents',
        kind: HrmProfileKind.worker,
        onNavigate: (_) {},
      );
      final org = screenForMenuId(
        loc,
        'documents',
        kind: HrmProfileKind.organization,
        onNavigate: (_) {},
      );
      expect(worker, isNot(isA<AdminListPage>()));
      expect(org, isA<AdminListPage>());
    });
    test('organization default landing is its dashboard', () {
      final org = profileOf(HrmProfileKind.organization);
      expect(MenuCatalog.bottomNavFor(org).first.id, 'dashboard');
    });
  });

  group('localization', () {
    test('all ARB files define exactly the same message keys', () {
      final dir = Directory('lib/core/i18n');
      final files = dir
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.arb'))
          .toList();
      expect(files.length, appLanguageCodes.length);

      Set<String> keysOf(File f) {
        final map = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
        return map.keys.where((k) => !k.startsWith('@')).toSet();
      }

      final en = files.firstWhere((f) => f.path.endsWith('app_en.arb'));
      final enKeys = keysOf(en);
      for (final f in files) {
        expect(keysOf(f), enKeys, reason: f.path);
      }
    });

    test('placeholders in every language match English', () {
      final dir = Directory('lib/core/i18n');
      Map<String, dynamic> read(String name) => jsonDecode(
            File('${dir.path}/$name').readAsStringSync(),
          ) as Map<String, dynamic>;

      final en = read('app_en.arb');
      final placeholder = RegExp(r'\{(\w+)\}');
      for (final code in appLanguageCodes) {
        final arb = read('app_$code.arb');
        for (final key in en.keys.where((k) => !k.startsWith('@'))) {
          final enPh = placeholder
              .allMatches(en[key] as String)
              .map((m) => m.group(1))
              .toSet();
          final value = arb[key] as String;
          final ph = placeholder
              .allMatches(value)
              .map((m) => m.group(1))
              .toSet();
          expect(ph, enPh, reason: 'app_$code.arb $key');
        }
      }
    });
  });

  group('rendering', () {
    const locales = ['en', 'ar', 'tr', 'ur'];

    for (final locale in locales) {
      for (final scale in [1.0, 1.4]) {
        testWidgets('dashboards render in $locale at ${scale}x text', (t) async {
          await _pump(t, WorkerDashboardPage(onNavigate: (_) {}),
              locale: locale, textScale: scale);
          expect(find.byType(WorkerDashboardPage), findsOneWidget);

          await _pump(t, OrganizationDashboardPage(onNavigate: (_) {}),
              locale: locale, textScale: scale);
          expect(find.byType(OrganizationDashboardPage), findsOneWidget);

          await _pump(t, SystemDashboardPage(onNavigate: (_) {}),
              locale: locale, textScale: scale);
          expect(find.byType(SystemDashboardPage), findsOneWidget);

          await _pump(t, UserDashboardPage(onNavigate: (_) {}),
              locale: locale, textScale: scale);
          expect(find.byType(UserDashboardPage), findsOneWidget);
        });
      }
    }

    const orgIds = [
      'tasks',
      'workers',
      'locations',
      'organizations',
      'inbox',
      'finance',
      'documents',
    ];
    const systemIds = [
      'workers',
      'organizations',
      'inbox',
      'catalog-roles',
      'catalog-skills',
      'catalog-brands',
      'audits',
    ];

    for (final locale in ['en', 'ar']) {
      testWidgets('admin list screens render in $locale', (t) async {
        for (final id in orgIds) {
          final spec = adminScreenSpec(
            id,
            _loc(locale),
            HrmProfileKind.organization,
          )!;
          await _pump(t, AdminListPage(spec: spec), locale: locale);
          expect(find.byType(AdminListPage), findsOneWidget, reason: id);
        }
        for (final id in systemIds) {
          final spec = adminScreenSpec(
            id,
            _loc(locale),
            HrmProfileKind.system,
          )!;
          await _pump(t, AdminListPage(spec: spec), locale: locale);
          expect(find.byType(AdminListPage), findsOneWidget, reason: id);
        }
      });
    }
  });
}
