import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/nav/menu_catalog.dart';
import '../../core/security/profile_store.dart';
import '../staffing/staffing_theme.dart';

/// Temporary destination for menu items that do not have a full screen yet.
class MenuPlaceholderPage extends StatelessWidget {
  const MenuPlaceholderPage({
    super.key,
    required this.title,
    this.menuId,
  });

  final String title;
  final String? menuId;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final profile = context.watch<ProfileStore>().activeProfile;

    return ColoredBox(
      color: S.bg(context),
      child: SafeArea(
        bottom: false,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.construction_outlined, size: 48, color: S.muted(context)),
                const SizedBox(height: 16),
                Text(title, style: S.title(context), textAlign: TextAlign.center),
                const SizedBox(height: 8),
                Text(
                  [
                    if (menuId != null) loc.placeholderRoute(menuId!),
                    if (profile != null)
                      profileKindLabel(loc, profile.kind),
                    loc.comingSoon,
                  ].join('\n'),
                  textAlign: TextAlign.center,
                  style: S.caption(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}