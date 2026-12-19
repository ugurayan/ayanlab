import 'package:flutter/widgets.dart';

import '../l10n/app_localizations.dart';

/// Short access to the generated strings: `context.l10n.invoicesNew`.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
