import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/events/app_event_bus.dart';

/// Photo review workflow (UI mock until backend wires approval APIs).
enum PhotoApprovalStatus {
  waitingApproval,
  approved,
  rejected,
  moreInfoNeeded,
}

extension PhotoApprovalStatusX on PhotoApprovalStatus {
  String get wire {
    switch (this) {
      case PhotoApprovalStatus.waitingApproval:
        return 'waiting_approval';
      case PhotoApprovalStatus.approved:
        return 'approved';
      case PhotoApprovalStatus.rejected:
        return 'rejected';
      case PhotoApprovalStatus.moreInfoNeeded:
        return 'more_info_needed';
    }
  }

  static PhotoApprovalStatus parse(String? raw) {
    switch (raw) {
      case 'approved':
        return PhotoApprovalStatus.approved;
      case 'rejected':
        return PhotoApprovalStatus.rejected;
      case 'more_info_needed':
        return PhotoApprovalStatus.moreInfoNeeded;
      case 'waiting_approval':
      default:
        return PhotoApprovalStatus.waitingApproval;
    }
  }
}

class ProfilePhoto {
  const ProfilePhoto({
    required this.id,
    required this.path,
    required this.status,
    required this.createdAtMs,
    this.statusNote = '',
    this.isMock = false,
  });

  final String id;
  final String path;
  final PhotoApprovalStatus status;
  final int createdAtMs;
  final String statusNote;
  final bool isMock;

  ProfilePhoto copyWith({
    PhotoApprovalStatus? status,
    String? statusNote,
  }) {
    return ProfilePhoto(
      id: id,
      path: path,
      status: status ?? this.status,
      createdAtMs: createdAtMs,
      statusNote: statusNote ?? this.statusNote,
      isMock: isMock,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'path': path,
        'status': status.wire,
        'createdAtMs': createdAtMs,
        'statusNote': statusNote,
        'isMock': isMock,
      };

  static ProfilePhoto fromJson(Map<String, dynamic> json) {
    return ProfilePhoto(
      id: json['id'] as String? ?? '',
      path: json['path'] as String? ?? '',
      status: PhotoApprovalStatusX.parse(json['status'] as String?),
      createdAtMs: (json['createdAtMs'] as num?)?.toInt() ?? 0,
      statusNote: json['statusNote'] as String? ?? '',
      isMock: json['isMock'] as bool? ?? false,
    );
  }
}

/// Local gallery + approval status (paths under app documents).
class PhotoStore extends ChangeNotifier {
  PhotoStore(this._prefs) {
    _load();
  }

  final SharedPreferences _prefs;
  static const _key = 'profile.photos.v2';
  static const _legacyKey = 'profile.photo_paths';
  static const _seededKey = 'profile.photos.demo_seeded';

  List<ProfilePhoto> _photos = const [];

  List<ProfilePhoto> get photos => List.unmodifiable(_photos);

  int get count => _photos.length;

  List<ProfilePhoto> byStatus(PhotoApprovalStatus? status) {
    if (status == null) return photos;
    return _photos.where((p) => p.status == status).toList(growable: false);
  }

  int countFor(PhotoApprovalStatus status) =>
      _photos.where((p) => p.status == status).length;

  void _load() {
    final raw = _prefs.getString(_key);
    if (raw != null && raw.isNotEmpty) {
      try {
        final list = (jsonDecode(raw) as List<dynamic>)
            .cast<Map<String, dynamic>>()
            .map(ProfilePhoto.fromJson)
            .where((p) => p.id.isNotEmpty && p.path.isNotEmpty)
            .toList();
        _photos = list;
      } catch (_) {
        _photos = const [];
      }
    } else {
      // Migrate legacy path-only list.
      final legacy = _prefs.getStringList(_legacyKey) ?? const [];
      if (legacy.isNotEmpty) {
        _photos = [
          for (var i = 0; i < legacy.length; i++)
            ProfilePhoto(
              id: 'legacy_$i',
              path: legacy[i],
              status: PhotoApprovalStatus.waitingApproval,
              createdAtMs: DateTime.now().millisecondsSinceEpoch,
              statusNote: 'Submitted for review.',
            ),
        ];
        _persist();
        _prefs.remove(_legacyKey);
      }
    }

    if (_photos.isEmpty && !(_prefs.getBool(_seededKey) ?? false)) {
      _photos = _demoSeed();
      _prefs.setBool(_seededKey, true);
      _persist();
    }
  }

  /// Demo cards so all four statuses are visible before backend exists.
  List<ProfilePhoto> _demoSeed() {
    final now = DateTime.now().millisecondsSinceEpoch;
    return [
      ProfilePhoto(
        id: 'demo_waiting',
        path: 'mock://waiting',
        status: PhotoApprovalStatus.waitingApproval,
        createdAtMs: now - 86400000,
        statusNote: 'Submitted for review. An admin will check this photo soon.',
        isMock: true,
      ),
      ProfilePhoto(
        id: 'demo_approved',
        path: 'mock://approved',
        status: PhotoApprovalStatus.approved,
        createdAtMs: now - 172800000,
        statusNote: 'Approved. This photo can be used on your public profile.',
        isMock: true,
      ),
      ProfilePhoto(
        id: 'demo_rejected',
        path: 'mock://rejected',
        status: PhotoApprovalStatus.rejected,
        createdAtMs: now - 259200000,
        statusNote: 'Rejected: Face is not clearly visible. Please upload a clearer photo.',
        isMock: true,
      ),
      ProfilePhoto(
        id: 'demo_more',
        path: 'mock://more_info',
        status: PhotoApprovalStatus.moreInfoNeeded,
        createdAtMs: now - 345600000,
        statusNote: 'More info needed: Please upload a second photo showing your ID next to this portrait.',
        isMock: true,
      ),
    ];
  }

  Future<void> addFromPath(String sourcePath) async {
    final dir = await _photosDir();
    final ext =
        p.extension(sourcePath).isEmpty ? '.jpg' : p.extension(sourcePath);
    final id = 'photo_${DateTime.now().millisecondsSinceEpoch}';
    final dest = File(p.join(dir.path, '$id$ext'));
    await File(sourcePath).copy(dest.path);
    final photo = ProfilePhoto(
      id: id,
      path: dest.path,
      status: PhotoApprovalStatus.waitingApproval,
      createdAtMs: DateTime.now().millisecondsSinceEpoch,
      statusNote: 'Submitted for review. An admin will check this photo soon.',
    );
    _photos = [..._photos, photo];
    await _persist();
    notifyListeners();
    AppEventBus.instance.publish(
      PhotoApprovalEvent(
        photoId: photo.id,
        status: photo.status.wire,
        at: DateTime.now(),
      ),
    );
  }

  Future<void> removeAt(int index) async {
    if (index < 0 || index >= _photos.length) return;
    final photo = _photos[index];
    _photos = [..._photos]..removeAt(index);
    await _persist();
    notifyListeners();
    if (!photo.isMock) {
      final file = File(photo.path);
      if (await file.exists()) {
        try {
          await file.delete();
        } catch (_) {}
      }
    }
  }

  Future<void> removeById(String id) async {
    final index = _photos.indexWhere((p) => p.id == id);
    if (index >= 0) await removeAt(index);
  }

  Future<void> clearAll() async {
    final old = List<ProfilePhoto>.from(_photos);
    _photos = const [];
    await _persist();
    notifyListeners();
    for (final photo in old) {
      if (photo.isMock) continue;
      final file = File(photo.path);
      if (await file.exists()) {
        try {
          await file.delete();
        } catch (_) {}
      }
    }
  }

  /// Mock-only helper so UI can preview every status without backend.
  Future<void> setStatusMock(
    String id,
    PhotoApprovalStatus status, {
    String? note,
  }) async {
    final index = _photos.indexWhere((p) => p.id == id);
    if (index < 0) return;
    final current = _photos[index];
    final next = [..._photos];
    next[index] = current.copyWith(
      status: status,
      statusNote: note ?? _defaultNote(status),
    );
    _photos = next;
    await _persist();
    notifyListeners();
    AppEventBus.instance.publish(
      PhotoApprovalEvent(
        photoId: id,
        status: status.wire,
        at: DateTime.now(),
      ),
    );
  }

  String _defaultNote(PhotoApprovalStatus status) {
    switch (status) {
      case PhotoApprovalStatus.waitingApproval:
        return 'Submitted for review. An admin will check this photo soon.';
      case PhotoApprovalStatus.approved:
        return 'Approved. This photo can be used on your public profile.';
      case PhotoApprovalStatus.rejected:
        return 'Rejected: Photo did not meet quality guidelines.';
      case PhotoApprovalStatus.moreInfoNeeded:
        return 'More info needed: Please provide an additional supporting photo.';
    }
  }

  Future<Directory> _photosDir() async {
    final root = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(root.path, 'profile_photos'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<void> _persist() async {
    final encoded = jsonEncode(_photos.map((p) => p.toJson()).toList());
    await _prefs.setString(_key, encoded);
  }
}
