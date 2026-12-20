import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api/api_client.dart';
import '../config.dart';

class ModuleInfo {
  final String key;
  final String label;
  final String group;
  const ModuleInfo(this.key, this.label, this.group);

  factory ModuleInfo.fromJson(Map<String, dynamic> j) =>
      ModuleInfo(j['key'] as String, j['label'] as String, j['group'] as String? ?? '');
}

/// The signed-in principal: identity, permissions and the modules their access profile opens.
/// Navigation and launcher tiles are derived from [modules], so each profile sees its own pages.
class AppSession extends ChangeNotifier {
  AppSession._();
  static final AppSession instance = AppSession._();

  static const _prefsKey = 'crm.mobile.session.v1';

  String? accessToken;
  String? refreshToken;
  String? userId;
  String? profileId;
  String? orgId;
  String? email;
  String? displayName;
  List<String> roles = [];
  List<String> permissions = [];
  List<String> modules = [];
  List<ModuleInfo> catalog = [];
  bool restricted = false;

  /// Home and tab set for this person: SYSTEM_ADMIN, ORG_ADMIN or ORG_MEMBER (from the server context).
  String profileKind = 'ORG_MEMBER';

  bool get isSystemAdmin => profileKind == 'SYSTEM_ADMIN';
  bool get isOrgAdmin => profileKind == 'ORG_ADMIN';

  bool get isSignedIn => accessToken != null && profileId != null && orgId != null;

  bool canOpen(String module) => modules.contains(module);

  /// True when the permission is granted exactly or through a wildcard such as `crm:*:*`.
  bool can(String permission) {
    final p = permission.split(':');
    for (final g in permissions) {
      if (g == permission) return true;
      final gp = g.split(':');
      if (gp.length == 3 && p.length == 3 && gp[0] == p[0] && (gp[1] == '*' || gp[1] == p[1]) &&
          (gp[2] == '*' || gp[2] == p[2])) {
        return true;
      }
    }
    return false;
  }

  bool get isAdministrator => can('crm:access:manage');

  String get initials {
    final name = (displayName ?? email ?? '?').trim();
    final parts = name.split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  Future<void> restore() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefsKey);
    if (raw == null) return;
    try {
      _apply(jsonDecode(raw) as Map<String, dynamic>);
      ApiClient.instance.auth = _auth();
      await refreshContext();
    } catch (_) {
      await signOut();
    }
  }

  Future<void> signIn(String email, String password) async {
    final data = await ApiClient.instance.post(
      '/crm/api/auth/login',
      body: {'email': email, 'password': password, 'appKey': AppConfig.appKey},
    ) as Map<String, dynamic>;
    this.email = email;
    accessToken = data['accessToken'] as String?;
    refreshToken = data['refreshToken'] as String?;
    userId = data['userId']?.toString();
    profileId = data['profileId']?.toString();
    orgId = data['orgId']?.toString();
    ApiClient.instance.auth = _auth();
    await refreshContext();
    await _persist();
  }

  /// Reloads permissions and the module list from the server (call after an admin changes a profile).
  Future<void> refreshContext() async {
    final ctx = await ApiClient.instance.get('/crm/api/authorization/context') as Map<String, dynamic>;
    permissions = _strings(ctx['permissions']);
    roles = _strings(ctx['roles']);
    final mods = ctx['modules'];
    // Older backends do not send `modules`; treat them as unrestricted.
    modules = mods is List ? _strings(mods) : AccessModulesDefault.all;
    restricted = ctx['restricted'] == true;
    profileKind = (ctx['profileKind'] as String?) ?? 'ORG_MEMBER';
    final cat = ctx['moduleCatalog'];
    if (cat is List) {
      catalog = cat.whereType<Map<String, dynamic>>().map(ModuleInfo.fromJson).toList();
    }
    await _loadDisplayName();
    notifyListeners();
    await _persist();
  }

  /// Name from the directory (members/me); falls back to the e-mail address.
  Future<void> _loadDisplayName() async {
    try {
      final me = await ApiClient.instance.get('/crm/api/members/me');
      if (me is Map<String, dynamic> && me['displayName'] is String) {
        displayName = me['displayName'] as String;
      }
    } on ApiException {
      // Members may not exist for a profile yet; keep the e-mail as the label.
    }
    displayName ??= email;
  }

  Future<void> signOut() async {
    accessToken = null;
    refreshToken = null;
    userId = null;
    profileId = null;
    orgId = null;
    permissions = [];
    modules = [];
    roles = [];
    restricted = false;
    profileKind = 'ORG_MEMBER';
    ApiClient.instance.auth = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
    notifyListeners();
  }

  ApiAuth _auth() => ApiAuth(
        accessToken: accessToken!,
        refreshToken: refreshToken ?? '',
        profileId: profileId!,
        orgId: orgId!,
      );

  void _apply(Map<String, dynamic> j) {
    accessToken = j['accessToken'] as String?;
    refreshToken = j['refreshToken'] as String?;
    userId = j['userId'] as String?;
    profileId = j['profileId'] as String?;
    orgId = j['orgId'] as String?;
    email = j['email'] as String?;
    displayName = j['displayName'] as String?;
    permissions = _strings(j['permissions']);
    modules = _strings(j['modules']);
    roles = _strings(j['roles']);
    restricted = j['restricted'] == true;
    profileKind = (j['profileKind'] as String?) ?? 'ORG_MEMBER';
    catalog = (j['catalog'] as List? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(ModuleInfo.fromJson)
        .toList();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, jsonEncode({
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'userId': userId,
      'profileId': profileId,
      'orgId': orgId,
      'email': email,
      'displayName': displayName,
      'permissions': permissions,
      'modules': modules,
      'roles': roles,
      'restricted': restricted,
      'profileKind': profileKind,
      'catalog': catalog.map((m) => {'key': m.key, 'label': m.label, 'group': m.group}).toList(),
    }));
  }

  static List<String> _strings(Object? v) => v is List ? v.map((e) => e.toString()).toList() : <String>[];
}

/// Used only when the backend predates access profiles (no `modules` in the context).
class AccessModulesDefault {
  static const all = <String>[
    'dashboard', 'reports', 'leads', 'opportunities', 'quotes', 'orders', 'contracts', 'contacts', 'companies',
    'products', 'tags', 'attachments', 'activities', 'tickets', 'forms', 'feed', 'goals', 'members', 'departments',
    'settings', 'access',
  ];
}

