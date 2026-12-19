import 'package:flutter/material.dart';

import '../i18n/l10n_context.dart';
import '../i18n/locale_notifier.dart';

/// Bottom sheet listing the 25 supported languages.
Future<void> showLanguageSheet(BuildContext context, LocaleNotifier notifier) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) => SafeArea(
      child: ListenableBuilder(
        listenable: notifier,
        builder: (context, _) => ListView(
          shrinkWrap: true,
          children: [
            ListTile(title: Text(context.l10n.commonLanguage), leading: const Icon(Icons.language)),
            const Divider(height: 1),
            for (final tag in LocaleNotifier.supportedTags)
              ListTile(
                title: Text(LocaleNotifier.displayNames[tag] ?? tag),
                trailing: notifier.locale.languageCode == tag ? const Icon(Icons.check) : null,
                onTap: () => notifier.setLanguage(tag),
              ),
          ],
        ),
      ),
    ),
  );
}
