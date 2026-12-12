import '../../core/api/api_config.dart';
import '../../core/api/hrm_api_clients.dart';
import 'signup_draft.dart';

class SignupResult {
  SignupResult({
    required this.accessToken,
    this.refreshToken,
    this.userId,
    this.profileId,
    this.orgId,
    this.firstName,
    this.lastName,
    this.correlationId,
  });

  final String accessToken;
  final String? refreshToken;
  final String? userId;
  final String? profileId;
  final String? orgId;
  final String? firstName;
  final String? lastName;
  final String? correlationId;
}

/// Calls HRM `POST /hrm/api/user/register` (never Core from the app).
Future<SignupResult> registerViaHrm(SignupDraft draft) async {
  final phone = _normalizePhone(draft.phone);
  final body = <String, dynamic>{
    'firstName': draft.firstName.trim(),
    'lastName': draft.lastName.trim(),
    'email': draft.email.trim(),
    'password': draft.password,
    'phone': phone,
    'phoneCountryIso': draft.phoneCountryIso,
    'profileType': draft.profileType ?? 'WORKER',
    'sendEmail': true,
    'sendSms': true,
  };

  if (!ApiConfig.useRemote) {
    // Offline / demo path — no network.
    return SignupResult(
      accessToken: 'demo-access-${draft.email.hashCode}',
      refreshToken: 'demo-refresh-${draft.email.hashCode}',
      userId: 'demo-user',
      profileId: 'demo-profile',
      firstName: draft.firstName.trim(),
      lastName: draft.lastName.trim(),
    );
  }

  final client = HrmApiClients.shared;
  final envelope = await client.postJsonPublic('/user/register', body);
  final data = envelope['data'] is Map
      ? Map<String, dynamic>.from(envelope['data'] as Map)
      : envelope;
  final access = data['accessToken']?.toString() ?? data['token']?.toString();
  if (access == null || access.isEmpty) {
    throw StateError(envelope['message']?.toString() ?? 'Register failed: no access token');
  }
  return SignupResult(
    accessToken: access,
    refreshToken: data['refreshToken']?.toString(),
    userId: data['userId']?.toString(),
    profileId: data['profileId']?.toString(),
    orgId: data['orgId']?.toString(),
    firstName: data['firstName']?.toString() ?? draft.firstName.trim(),
    lastName: data['lastName']?.toString() ?? draft.lastName.trim(),
    correlationId: envelope['correlationId']?.toString(),
  );
}

/// Prefer national digits + `phoneCountryIso` for Core `PhoneNumberHelper`.
/// Keep E.164 (`+…`) when the user already entered it.
String _normalizePhone(String raw) {
  final trimmed = raw.trim();
  if (trimmed.startsWith('+')) return trimmed;
  return trimmed.replaceAll(RegExp(r'\D'), '');
}
