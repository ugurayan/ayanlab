import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'hrm_profile.dart';

/// Holds all work profiles for the signed-in person and the active shell.
class ProfileStore extends ChangeNotifier {
  ProfileStore(this._prefs);

  final SharedPreferences _prefs;

  static const _keyActive = 'hrm.active_profile_id';

  List<WorkProfile> _profiles = const [];
  String? _activeProfileId;

  List<WorkProfile> get profiles => List.unmodifiable(_profiles);

  WorkProfile? get activeProfile {
    if (_profiles.isEmpty) return null;
    final id = _activeProfileId;
    if (id != null) {
      for (final p in _profiles) {
        if (p.id == id) return p;
      }
    }
    return _profiles.first;
  }

  HrmProfileKind get activeKind =>
      activeProfile?.kind ?? HrmProfileKind.worker;

  bool get hasMultipleProfiles => _profiles.length > 1;

  bool can(String permission) =>
      activeProfile?.hasPermission(permission) ?? false;

  /// Loads mock (or later API) profiles for the signed-in user.
  void bootstrapForUser({required String email, required String name}) {
    final prefer = _prefs.getString(_keyActive);
    loadProfiles(
      mockProfilesForUser(email: email, name: name),
      preferId: prefer,
    );
  }

  void loadProfiles(List<WorkProfile> profiles, {String? preferId}) {
    _profiles = List.of(profiles);
    if (_profiles.isEmpty) {
      _activeProfileId = null;
      _prefs.remove(_keyActive);
    } else if (preferId != null &&
        _profiles.any((p) => p.id == preferId)) {
      _activeProfileId = preferId;
    } else if (_activeProfileId == null ||
        !_profiles.any((p) => p.id == _activeProfileId)) {
      // Default to organization when present (employer app flow), else first.
      final org = _profiles.where((p) => p.kind == HrmProfileKind.organization);
      _activeProfileId =
          org.isNotEmpty ? org.first.id : _profiles.first.id;
    }
    if (_activeProfileId != null) {
      _prefs.setString(_keyActive, _activeProfileId!);
    }
    notifyListeners();
  }

  void setActiveProfile(String profileId) {
    if (!_profiles.any((p) => p.id == profileId)) return;
    if (_activeProfileId == profileId) return;
    _activeProfileId = profileId;
    _prefs.setString(_keyActive, profileId);
    notifyListeners();
  }

  void setActiveKind(HrmProfileKind kind) {
    final match = _profiles.where((p) => p.kind == kind);
    if (match.isEmpty) return;
    setActiveProfile(match.first.id);
  }

  void clear() {
    _profiles = const [];
    _activeProfileId = null;
    _prefs.remove(_keyActive);
    notifyListeners();
  }
}
