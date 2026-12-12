import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/design_system.dart';
import '../../core/widgets/language_sheet.dart';
import '../staffing/staffing_theme.dart';

/// Settings — Stitch Cobalt Crisp: notifications, prefs, security, account.
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _positionApprovals = true;
  bool _shiftReminders = true;
  bool _employerCancellations = true;
  String _distanceUnit = 'Miles';

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final locale = context.watch<LocaleNotifier>();
    final session = context.watch<SessionNotifier>();
    final theme = context.watch<ThemeNotifier>();
    final initial =
        session.name.isNotEmpty ? session.name[0].toUpperCase() : 'A';

    return Scaffold(
      backgroundColor: S.surface(context),
      appBar: AppBar(
        title: Text(loc.settingsTitle),
        backgroundColor: S.surface(context),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          VpCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: S.accentSoft,
                  child: Text(
                    initial,
                    style: const TextStyle(
                      color: S.accent,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(session.name, style: S.section(context)),
                      Text(session.email, style: S.caption(context)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _sectionLabel(context, loc.tabNotifications),
          VpCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  value: _positionApprovals,
                  activeThumbColor: Colors.white,
                  activeTrackColor: S.accent,
                  title: Text(loc.uiPositionApprovals, style: S.body(context)),
                  onChanged: (v) => setState(() => _positionApprovals = v),
                ),
                Divider(height: 1, color: S.line(context)),
                SwitchListTile(
                  value: _shiftReminders,
                  activeThumbColor: Colors.white,
                  activeTrackColor: S.accent,
                  title: Text(loc.uiShiftReminders, style: S.body(context)),
                  onChanged: (v) => setState(() => _shiftReminders = v),
                ),
                Divider(height: 1, color: S.line(context)),
                SwitchListTile(
                  value: _employerCancellations,
                  activeThumbColor: Colors.white,
                  activeTrackColor: S.accent,
                  title: Text(loc.uiEmployerCancellations, style: S.body(context)),
                  onChanged: (v) => setState(() => _employerCancellations = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _sectionLabel(context, loc.settingsSectionPreferences),
          VpCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  title: Text(loc.language, style: S.body(context)),
                  subtitle: Text(
                    locale.tag == null
                        ? loc.systemDefault
                        : LocaleNotifier.displayNames[locale.tag ?? 'en'] ?? '',
                    style: S.caption(context),
                  ),
                  trailing: Icon(Icons.chevron_right, color: S.muted(context)),
                  onTap: () => showLanguageSheet(context),
                ),
                Divider(height: 1, color: S.line(context)),
                ListTile(
                  title: Text(loc.uiDistanceUnit, style: S.body(context)),
                  subtitle: Text(_unitLabel(loc, _distanceUnit), style: S.caption(context)),
                  trailing: Icon(Icons.chevron_right, color: S.muted(context)),
                  onTap: () async {
                    final next = await showModalBottomSheet<String>(
                      context: context,
                      builder: (ctx) => SafeArea(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (final u in ['Miles', 'Kilometers'])
                              ListTile(
                                title: Text(_unitLabel(loc, u)),
                                trailing: u == _distanceUnit
                                    ? const Icon(Icons.check, color: S.accent)
                                    : null,
                                onTap: () => Navigator.pop(ctx, u),
                              ),
                          ],
                        ),
                      ),
                    );
                    if (next != null) setState(() => _distanceUnit = next);
                  },
                ),
                Divider(height: 1, color: S.line(context)),
                ListTile(
                  title: Text(loc.theme, style: S.body(context)),
                  subtitle: Text(
                    switch (theme.modeTag) {
                      'light' => loc.themeLight,
                      'dark' => loc.themeDark,
                      _ => loc.systemDefault,
                    },
                    style: S.caption(context),
                  ),
                  trailing: Icon(Icons.chevron_right, color: S.muted(context)),
                  onTap: () async {
                    final themeNotifier = context.read<ThemeNotifier>();
                    final next = await showModalBottomSheet<String>(
                      context: context,
                      builder: (ctx) => SafeArea(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (final e in [
                              ('light', loc.themeLight),
                              ('dark', loc.themeDark),
                              ('system', loc.systemDefault),
                            ])
                              ListTile(
                                title: Text(e.$2),
                                trailing: e.$1 == theme.modeTag
                                    ? const Icon(Icons.check, color: S.accent)
                                    : null,
                                onTap: () => Navigator.pop(ctx, e.$1),
                              ),
                          ],
                        ),
                      ),
                    );
                    if (next != null) themeNotifier.setMode(next);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _sectionLabel(context, loc.securityTitle),
          VpCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  title: Text(loc.activeSessions, style: S.body(context)),
                  trailing: Icon(Icons.chevron_right, color: S.muted(context)),
                  onTap: () => Navigator.of(context).pushNamed('/security'),
                ),
                Divider(height: 1, color: S.line(context)),
                ListTile(
                  title: Text(loc.uiPrivacyDataRetention, style: S.body(context)),
                  trailing: Icon(Icons.chevron_right, color: S.muted(context)),
                  onTap: () => Navigator.of(context).pushNamed('/terms'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.of(context).pushNamed('/account/delete'),
            style: vpDangerButtonStyle(),
            child: Text(loc.uiDeleteAccount2),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () {
              context.read<SessionNotifier>().logout();
              Navigator.of(context)
                  .pushNamedAndRemoveUntil('/login', (_) => false);
            },
            style: vpOutlineButtonStyle(context),
            child: Text(loc.uiSignOut),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: S.caption(context).copyWith(
          color: S.accent,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

/// Maps the stored distance-unit code ('Miles' / 'Kilometers') to its localized label.
String _unitLabel(AppLocalizations loc, String unit) =>
    unit == 'Kilometers' ? loc.unitKilometers : loc.unitMiles;
