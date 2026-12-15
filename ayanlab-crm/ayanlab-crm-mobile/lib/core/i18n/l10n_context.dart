import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';

/// Short access to the generated strings: `context.l10n.signIn`.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}

/// Strings for code that has no BuildContext (for example the HTTP client). Uses the active language.
AppLocalizations currentL10n() {
  try {
    return lookupAppLocalizations(Locale(Intl.defaultLocale ?? 'en'));
  } catch (_) {
    return lookupAppLocalizations(const Locale('en'));
  }
}
