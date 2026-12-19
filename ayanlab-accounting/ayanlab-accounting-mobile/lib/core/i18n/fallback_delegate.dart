import 'package:flutter/material.dart';

/// Lets Flutter's own Material/Widgets/Cupertino strings load for any language.
/// Languages those packages do not ship (for example Hausa or Nigerian Pidgin) use English.
class FallbackDelegate<T> extends LocalizationsDelegate<T> {
  const FallbackDelegate(this.inner);

  final LocalizationsDelegate<T> inner;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<T> load(Locale locale) =>
      inner.load(inner.isSupported(locale) ? locale : const Locale('en'));

  @override
  bool shouldReload(FallbackDelegate<T> old) => false;
}
