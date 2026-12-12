import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../staffing/staffing_theme.dart';
import 'worker_models.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Attire types + photo upload status (M3-15).
class AttirePage extends StatelessWidget {
  const AttirePage({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(loc.uiVerifyAttire, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            loc.uiWearingTheRequiredAttireIs,
            style: S.caption(context),
          ),
          const SizedBox(height: 12),
          for (final a in store.attireTypes)
            ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 6),
              leading: CircleAvatar(
                backgroundColor: S.field(context),
                child: Icon(Icons.person_outline, color: S.ink(context)),
              ),
              title: Text(a.name, style: S.body(context).copyWith(fontWeight: FontWeight.w700)),
              subtitle: Text(a.description, style: S.caption(context)),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(_statusLabel(loc, a.status), style: S.caption(context)),
                  const Icon(Icons.chevron_right),
                ],
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => _AttireUploadPage(attireId: a.id),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _statusLabel(AppLocalizations loc, AttireStatus s) {
    switch (s) {
      case AttireStatus.none:
        return loc.uiNotStarted;
      case AttireStatus.waiting:
        return loc.uiWaiting;
      case AttireStatus.approved:
        return loc.photoStatusApproved;
      case AttireStatus.rejected:
        return loc.photoStatusRejected;
      case AttireStatus.moreInfo:
        return loc.moreInfo;
    }
  }
}

class _AttireUploadPage extends StatelessWidget {
  const _AttireUploadPage({required this.attireId});

  final String attireId;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    AttireType? attire;
    for (final a in store.attireTypes) {
      if (a.id == attireId) {
        attire = a;
        break;
      }
    }
    if (attire == null) {
      return Scaffold(body: Center(child: Text(loc.uiNotFound)));
    }

    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(loc.uiUploadAFullBodyPhoto, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {
              store.setAttireStatus(attireId, AttireStatus.waiting);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(loc.uiPhotoSubmittedForReview)),
              );
            },
            child: Text(loc.save),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            loc.uiUploadAPhotoOfYourself,
            style: S.caption(context),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: S.line(context)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(attire.name, style: S.section(context)),
                const SizedBox(height: 4),
                Text(attire.description, style: S.caption(context)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 180,
            decoration: BoxDecoration(
              border: Border.all(
                color: S.line(context),
                style: BorderStyle.solid,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(loc.uiCameraStubMock)),
                  ),
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: Text(loc.uiTakePhoto),
                ),
                TextButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(loc.uiGalleryStubMock)),
                  ),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text(loc.photoFromGallery),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
