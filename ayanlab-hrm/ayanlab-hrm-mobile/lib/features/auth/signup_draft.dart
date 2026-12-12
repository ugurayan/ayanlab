import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Local draft for HRM mobile signup wizard (mirrors web `hrm_signup_v1`).
class SignupDraft {
  SignupDraft({
    this.firstName = '',
    this.lastName = '',
    this.birthday,
    this.email = '',
    this.phone = '',
    this.phoneCountryIso = 'US',
    this.password = '',
    this.profileType,
    this.orgMode,
    this.orgName = '',
    this.existingOrgQuery = '',
    this.industry = '',
    this.jobRole = '',
    this.workerSkipped = false,
  });

  static const prefsKey = 'hrm_signup_v1';

  String firstName;
  String lastName;
  DateTime? birthday;
  String email;
  String phone;
  String phoneCountryIso;
  String password;

  /// `BUSINESS` | `WORKER`
  String? profileType;

  /// Business only: `new` | `existing`
  String? orgMode;
  String orgName;
  String existingOrgQuery;

  String industry;
  String jobRole;
  bool workerSkipped;

  Map<String, dynamic> toJson() => {
        'firstName': firstName,
        'lastName': lastName,
        'birthday': birthday?.toIso8601String(),
        'email': email,
        'phone': phone,
        'phoneCountryIso': phoneCountryIso,
        'password': password,
        'profileType': profileType,
        'orgMode': orgMode,
        'orgName': orgName,
        'existingOrgQuery': existingOrgQuery,
        'industry': industry,
        'jobRole': jobRole,
        'workerSkipped': workerSkipped,
      };

  factory SignupDraft.fromJson(Map<String, dynamic> json) {
    DateTime? birthday;
    final raw = json['birthday']?.toString();
    if (raw != null && raw.isNotEmpty) {
      birthday = DateTime.tryParse(raw);
    }
    return SignupDraft(
      firstName: json['firstName']?.toString() ?? '',
      lastName: json['lastName']?.toString() ?? '',
      birthday: birthday,
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      phoneCountryIso: json['phoneCountryIso']?.toString() ?? 'US',
      password: json['password']?.toString() ?? '',
      profileType: json['profileType']?.toString(),
      orgMode: json['orgMode']?.toString(),
      orgName: json['orgName']?.toString() ?? '',
      existingOrgQuery: json['existingOrgQuery']?.toString() ?? '',
      industry: json['industry']?.toString() ?? '',
      jobRole: json['jobRole']?.toString() ?? '',
      workerSkipped: json['workerSkipped'] == true,
    );
  }

  static Future<SignupDraft> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(prefsKey);
    if (raw == null || raw.isEmpty) return SignupDraft();
    try {
      final map = jsonDecode(raw);
      if (map is Map<String, dynamic>) return SignupDraft.fromJson(map);
    } catch (_) {}
    return SignupDraft();
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(prefsKey, jsonEncode(toJson()));
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(prefsKey);
  }

  bool get isAtLeast18 {
    final b = birthday;
    if (b == null) return false;
    final today = DateTime.now();
    var age = today.year - b.year;
    if (today.month < b.month || (today.month == b.month && today.day < b.day)) {
      age -= 1;
    }
    return age >= 18;
  }
}
