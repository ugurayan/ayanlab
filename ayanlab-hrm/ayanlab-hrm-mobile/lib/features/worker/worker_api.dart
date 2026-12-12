import '../../core/api/api_config.dart';
import '../../core/api/hrm_api_client.dart';

/// Worker marketplace + me/* domain calls when [ApiConfig.useRemote] is on.
class WorkerApi {
  WorkerApi(this._client);

  final HrmApiClient _client;

  bool get enabled => ApiConfig.useRemote;

  Future<List<Map<String, dynamic>>> listShifts() async {
    if (!enabled) return const [];
    final envelope = await _client.getJson('/shifts');
    return _asMapList(envelope['data']);
  }

  Future<List<Map<String, dynamic>>> myBookings() async {
    if (!enabled) return const [];
    final envelope = await _client.getJson('/me/bookings');
    return _asMapList(envelope['data']);
  }

  Future<Map<String, dynamic>?> bookShift(String shiftId) async {
    if (!enabled) return null;
    final envelope = await _client.postJson('/shifts/$shiftId/bookings', {});
    final data = envelope['data'];
    return data is Map ? Map<String, dynamic>.from(data) : null;
  }

  Future<Map<String, dynamic>?> cancelBooking(String bookingId) async {
    if (!enabled) return null;
    final envelope = await _client.deleteJson('/bookings/$bookingId');
    final data = envelope['data'];
    return data is Map ? Map<String, dynamic>.from(data) : null;
  }

  Future<Map<String, dynamic>?> earnings() async {
    if (!enabled) return null;
    final envelope = await _client.getJson('/me/earnings');
    final data = envelope['data'];
    return data is Map ? Map<String, dynamic>.from(data) : null;
  }

  Future<List<Map<String, dynamic>>> onboarding() async {
    if (!enabled) return const [];
    final envelope = await _client.getJson('/me/onboarding');
    return _asMapList(envelope['data']);
  }

  Future<void> submitOnboarding(String code, {String? payloadKey}) async {
    if (!enabled) return;
    await _client.postJson('/me/onboarding/$code/submit', {
      'payloadKey': payloadKey ?? 'mobile',
    });
  }

  Future<List<Map<String, dynamic>>> positionAccess() async {
    if (!enabled) return const [];
    final envelope = await _client.getJson('/me/position-access');
    final data = envelope['data'];
    if (data is Map && data['items'] is List) {
      return _asMapList(data['items']);
    }
    return _asMapList(data);
  }

  Future<void> requestAccountDeletion() async {
    if (!enabled) return;
    await _client.postJson('/me/account/deletion-requests', {});
  }

  List<Map<String, dynamic>> _asMapList(Object? data) {
    if (data is! List) return const [];
    return [
      for (final row in data)
        if (row is Map) Map<String, dynamic>.from(row),
    ];
  }
}
