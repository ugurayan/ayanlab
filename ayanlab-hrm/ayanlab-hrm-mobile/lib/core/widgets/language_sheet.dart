import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../i18n/locale_catalog.dart';
import '../l10n/app_localizations.dart';
import '../state/app_state.dart';

/// Bottom sheet listing the same 25 languages as HRM UI.
Future<void> showLanguageSheet(BuildContext context) {
  final loc = AppLocalizations.of(context)!;
  final localeNotifier = context.read<LocaleNotifier>();
  final uiLang = localeNotifier.tag ??
      Localizations.localeOf(context).languageCode;

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) => SafeArea(
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        builder: (context, scrollController) {
          return ListView(
            controller: scrollController,
            children: [
              ListTile(
                title: Text(loc.language),
                leading: const Icon(Icons.language),
              ),
              const Divider(height: 1),
              for (final entry in ayanlabLocales)
                ListTile(
                  title: Text(localeOptionLabel(entry.code, uiLang)),
                  subtitle: entry.nativeName != entry.displayName
                      ? Text(entry.displayName)
                      : null,
                  trailing: localeNotifier.tag == entry.code
                      ? const Icon(Icons.check)
                      : null,
                  onTap: () {
                    localeNotifier.setTag(entry.code);
                    Navigator.of(sheetContext).pop();
                  },
                ),
              ListTile(
                title: Text(loc.systemDefault),
                trailing: localeNotifier.tag == null
                    ? const Icon(Icons.check)
                    : null,
                onTap: () {
                  localeNotifier.setTag(null);
                  Navigator.of(sheetContext).pop();
                },
              ),
            ],
          );
        },
      ),
    ),
  );
}
