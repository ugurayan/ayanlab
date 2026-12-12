import 'package:flutter/material.dart';

import '../../core/l10n/app_localizations.dart';
import '../staffing/staffing_theme.dart';

/// Right-side drawer — only opens when context needs an information panel.
class InfoDrawer extends StatelessWidget {
  const InfoDrawer({
    super.key,
    this.title,
    this.body,
  });

  final String? title;
  final Widget? body;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Drawer(
      backgroundColor: S.bg(context),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(title ?? loc.information, style: S.title(context)),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.close),
                    color: S.ink(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: body ??
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        loc.uiOpenThisPanelWhenA,
                        textAlign: TextAlign.center,
                        style: S.caption(context),
                      ),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
