import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Screens must read user-facing text from AppLocalizations so every
/// language works. This guard fails when a screen again hardcodes an English
/// label in a UI position (Text, label, title, tooltip, hint, subtitle).
///
/// Data-only files (mock catalogs, store seed content, API demo messages) are
/// excluded: they hold sample content, not screen chrome.
const _dataFiles = <String>{
  'lib/features/admin/admin_screen_specs.dart',
  'lib/features/worker/worker_store.dart',
  'lib/features/staffing/staffing_store.dart',
  'lib/features/profile/photo_store.dart',
};

/// Sample worker names used in demo content on purpose.
const _allowedSamples = <String>{'Mark Bark'};

final _uiLiteral = RegExp(
  r"""(?:Text\(\s*|label:\s*|title:\s*|tooltip:\s*|hintText:\s*|labelText:\s*|subtitle:\s*|helperText:\s*|content:\s*Text\(\s*)'([A-Z][^'$\n]*)'""",
);

bool _isExcluded(String path) {
  final p = path.replaceAll('\\', '/');
  return p.contains('core/mock/') ||
      p.contains('core/l10n/') ||
      p.endsWith('_api.dart') ||
      _dataFiles.any(p.endsWith);
}

void main() {
  test('screens do not hardcode English UI labels', () {
    final root = Directory('lib');
    final violations = <String>[];
    for (final entity in root.listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      if (_isExcluded(entity.path)) continue;
      final source = entity.readAsStringSync();
      for (final match in _uiLiteral.allMatches(source)) {
        final text = match.group(1)!;
        if (_allowedSamples.contains(text)) continue;
        final line = source.substring(0, match.start).split('\n').length;
        violations.add('${entity.path}:$line "$text"');
      }
    }
    expect(
      violations,
      isEmpty,
      reason: 'Move these labels into lib/core/i18n/app_en.arb and use '
          'AppLocalizations.of(context)!:\n${violations.join('\n')}',
    );
  });
}
