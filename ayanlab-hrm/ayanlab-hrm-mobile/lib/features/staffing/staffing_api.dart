import '../../core/api/api_config.dart';
import '../../core/api/hrm_api_client.dart';

/// Employer staffing sync via marketplace employer shifts (preferred) with
/// legacy Job.details envelope fallback when remote is on.
class StaffingApi {
  StaffingApi(this._client);

  final HrmApiClient _client;

  static const _jobKind = 'staffing_job_v1';
  static const _hoursKind = 'staffing_hours_v1';

  bool get enabled => ApiConfig.useRemote;

  String? _hoursRemoteId;

  /// Prefers `/employer/shifts`; falls back to Job.details staffing envelopes.
  Future<List<Map<String, dynamic>>> listStaffingJobs() async {
    if (!enabled) return const [];
    try {
      final fromEmployer = await _listEmployerShiftsAsJobs();
      if (fromEmployer.isNotEmpty) return fromEmployer;
    } catch (_) {
      // fall through to Job.details
    }
    return _listJobEnvelopeJobs();
  }

  Future<List<Map<String, dynamic>>> _listEmployerShiftsAsJobs() async {
    final envelope = await _client.getJson('/employer/shifts');
    final data = envelope['data'];
    if (data is! List) return const [];
    final out = <Map<String, dynamic>>[];
    for (final row in data) {
      if (row is! Map) continue;
      final mapped = _employerShiftToPayload(Map<String, dynamic>.from(row));
      if (mapped != null) out.add(mapped);
    }
    return out;
  }

  Map<String, dynamic>? _employerShiftToPayload(Map<String, dynamic> row) {
    final id = row['id']?.toString();
    if (id == null) return null;
    final starts = DateTime.tryParse(row['startsAt']?.toString() ?? '');
    final ends = DateTime.tryParse(row['endsAt']?.toString() ?? '');
    final startMin = starts == null ? 540 : starts.hour * 60 + starts.minute;
    final endMin = ends == null ? 1080 : ends.hour * 60 + ends.minute;
    final wageCents = (row['hourlyCents'] as num?)?.toDouble() ?? 0;
    final statusRaw = (row['status']?.toString() ?? 'published').toLowerCase();
    final status = switch (statusRaw) {
      'cancelled' || 'closed' || 'filled' => 'closed',
      'draft' || 'pending_review' => 'draft',
      _ => 'open',
    };
    return {
      'id': 'emp-$id',
      'publicId': id,
      'remoteId': id,
      'name': row['title']?.toString() ?? 'Shift',
      'roles': [row['title']?.toString() ?? 'Role'],
      'summary': 'Marketplace shift',
      'safety': '',
      'wage': wageCents / 100.0,
      'locationName': 'Demo location',
      'locationAddress': '',
      'dressId': 'smart-casual',
      'clothingNote': '',
      'autoHire': row['hiringMode']?.toString() == 'auto_matching',
      'pool': 'trusted',
      'hiringVisibility':
          row['stopHiring'] == true ? 'selected_only' : 'all_matching',
      'contactName': '',
      'contactEmail': '',
      'status': status,
      'shifts': [
        {
          'id': 'slot-$id',
          'date': (starts ?? DateTime.now()).toIso8601String(),
          'startMin': startMin,
          'endMin': endMin,
          'breakMin': 30,
          'workers': (row['capacity'] as num?)?.toInt() ?? 1,
          'po': '',
        },
      ],
      'applicants': const [],
    };
  }

  Future<List<Map<String, dynamic>>> _listJobEnvelopeJobs() async {
    final envelope = await _client.getJson('/jobs');
    final data = envelope['data'];
    if (data is! List) return const [];
    final out = <Map<String, dynamic>>[];
    for (final row in data) {
      if (row is! Map) continue;
      final details = row['details'];
      if (details is Map && details['kind'] == _jobKind) {
        final payload =
            Map<String, dynamic>.from(details['payload'] as Map? ?? {});
        payload['remoteId'] = row['id']?.toString();
        out.add(payload);
      }
    }
    return out;
  }

  /// Creates a Job row whose details wrap the staffing snapshot (legacy path).
  Future<String?> createStaffingJob(Map<String, dynamic> payload) async {
    if (!enabled) return null;
    // Prefer employer marketplace draft when payload looks like a simple shift.
    try {
      final body = {
        'title': payload['name'] ?? 'Staffing job',
        'hourlyCents':
            (((payload['wage'] as num?)?.toDouble() ?? 0) * 100).round(),
        'capacity': 1,
        'status': 'draft',
        'shiftType': 'single',
        'hiringMode': payload['autoHire'] == true ? 'auto_matching' : 'manual',
      };
      final shifts = payload['shifts'];
      if (shifts is List && shifts.isNotEmpty && shifts.first is Map) {
        final slot = Map<String, dynamic>.from(shifts.first as Map);
        final date = DateTime.tryParse(slot['date']?.toString() ?? '');
        if (date != null) {
          final startMin = (slot['startMin'] as num?)?.toInt() ?? 540;
          final endMin = (slot['endMin'] as num?)?.toInt() ?? 1080;
          body['startsAt'] =
              date.add(Duration(minutes: startMin)).toUtc().toIso8601String();
          body['endsAt'] =
              date.add(Duration(minutes: endMin)).toUtc().toIso8601String();
        }
      }
      final envelope = await _client.postJson('/employer/shifts', body);
      final data = envelope['data'];
      if (data is Map && data['id'] != null) return data['id'].toString();
    } catch (_) {
      // fall through
    }
    final body = {
      'details': {
        'kind': _jobKind,
        'payload': payload,
      },
    };
    final envelope = await _client.postJson('/jobs', body);
    final data = envelope['data'];
    if (data is Map && data['id'] != null) return data['id'].toString();
    return null;
  }

  Future<void> updateStaffingJob(
    String remoteId,
    Map<String, dynamic> payload,
  ) async {
    if (!enabled) return;
    // Employer shifts use discrete action endpoints; keep Job.details update as fallback.
    final body = {
      'id': remoteId,
      'details': {
        'kind': _jobKind,
        'payload': payload,
      },
    };
    try {
      await _client.putJson('/jobs/$remoteId', body);
    } catch (_) {
      // employer remote ids are not Job rows — ignore
    }
  }

  /// Hours live in a single Job.details envelope (`staffing_hours_v1`).
  Future<List<Map<String, dynamic>>> listHourEntries() async {
    if (!enabled) return const [];
    final envelope = await _client.getJson('/jobs');
    final data = envelope['data'];
    if (data is! List) return const [];
    for (final row in data) {
      if (row is! Map) continue;
      final details = row['details'];
      if (details is! Map || details['kind'] != _hoursKind) continue;
      _hoursRemoteId = row['id']?.toString();
      final payload = details['payload'];
      final entries = payload is Map ? payload['entries'] : null;
      if (entries is! List) return const [];
      return [
        for (final item in entries)
          if (item is Map) Map<String, dynamic>.from(item),
      ];
    }
    return const [];
  }

  Future<void> replaceHourEntries(List<Map<String, dynamic>> entries) async {
    if (!enabled) return;
    final body = {
      if (_hoursRemoteId != null) 'id': _hoursRemoteId,
      'details': {
        'kind': _hoursKind,
        'payload': {'entries': entries},
      },
    };
    if (_hoursRemoteId == null) {
      final envelope = await _client.postJson('/jobs', body);
      final data = envelope['data'];
      if (data is Map && data['id'] != null) {
        _hoursRemoteId = data['id'].toString();
      }
    } else {
      await _client.putJson('/jobs/$_hoursRemoteId', body);
    }
  }
}
