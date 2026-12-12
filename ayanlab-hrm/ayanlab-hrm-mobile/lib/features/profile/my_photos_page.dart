import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_localizations.dart';
import '../staffing/staffing_theme.dart';
import 'photo_store.dart';

class MyPhotosPage extends StatefulWidget {
  const MyPhotosPage({super.key});

  @override
  State<MyPhotosPage> createState() => _MyPhotosPageState();
}

class _MyPhotosPageState extends State<MyPhotosPage> {
  final _picker = ImagePicker();
  var _busy = false;
  PhotoApprovalStatus? _filter;

  Future<void> _add(ImageSource source) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final file = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 2048,
      );
      if (file == null || !mounted) return;
      await context.read<PhotoStore>().addFromPath(file.path);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.photoAddedWaiting)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${AppLocalizations.of(context)!.photoAddFailed}: $e'),
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _showAddSheet() async {
    final loc = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(loc.photoFromGallery),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _add(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera_outlined),
                title: Text(loc.photoFromCamera),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _add(ImageSource.camera);
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmDelete(ProfilePhoto photo) async {
    final loc = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.deletePhoto),
        content: Text(loc.deletePhotoConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(loc.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: S.danger),
            child: Text(loc.delete),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      await context.read<PhotoStore>().removeById(photo.id);
    }
  }

  void _openPreview(ProfilePhoto photo) {
    final loc = AppLocalizations.of(context)!;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (ctx) => _PhotoPreviewPage(
          photo: photo,
          onDelete: () async {
            Navigator.of(ctx).pop();
            await _confirmDelete(photo);
          },
          statusLabel: _statusLabel(loc, photo.status),
          statusTip: _statusTip(loc, photo),
          statusColor: _statusColor(photo.status),
        ),
      ),
    );
  }

  String _statusLabel(AppLocalizations loc, PhotoApprovalStatus status) {
    switch (status) {
      case PhotoApprovalStatus.waitingApproval:
        return loc.photoStatusWaiting;
      case PhotoApprovalStatus.approved:
        return loc.photoStatusApproved;
      case PhotoApprovalStatus.rejected:
        return loc.photoStatusRejected;
      case PhotoApprovalStatus.moreInfoNeeded:
        return loc.photoStatusMoreInfo;
    }
  }

  String _statusTip(AppLocalizations loc, ProfilePhoto photo) {
    final label = _statusLabel(loc, photo.status);
    final note = photo.statusNote.trim().isEmpty
        ? _fallbackTip(loc, photo.status)
        : photo.statusNote;
    return '$label — $note';
  }

  String _fallbackTip(AppLocalizations loc, PhotoApprovalStatus status) {
    switch (status) {
      case PhotoApprovalStatus.waitingApproval:
        return loc.photoTipWaiting;
      case PhotoApprovalStatus.approved:
        return loc.photoTipApproved;
      case PhotoApprovalStatus.rejected:
        return loc.photoTipRejected;
      case PhotoApprovalStatus.moreInfoNeeded:
        return loc.photoTipMoreInfo;
    }
  }

  Color _statusColor(PhotoApprovalStatus status) {
    switch (status) {
      case PhotoApprovalStatus.waitingApproval:
        return const Color(0xFFCA8A04);
      case PhotoApprovalStatus.approved:
        return S.green;
      case PhotoApprovalStatus.rejected:
        return S.danger;
      case PhotoApprovalStatus.moreInfoNeeded:
        return const Color(0xFF0037B0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<PhotoStore>();
    final all = store.photos;
    final photos = store.byStatus(_filter);

    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        backgroundColor: S.bg(context),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back),
          color: S.ink(context),
        ),
        title: Text(loc.myPhotos, style: S.title(context)),
        actions: [
          if (all.isNotEmpty)
            IconButton(
              onPressed: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(loc.deleteAllPhotos),
                    content: Text(loc.deleteAllPhotosConfirm),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(false),
                        child: Text(loc.cancel),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(true),
                        style: TextButton.styleFrom(foregroundColor: S.danger),
                        child: Text(loc.delete),
                      ),
                    ],
                  ),
                );
                if (ok == true && context.mounted) {
                  await context.read<PhotoStore>().clearAll();
                }
              },
              icon: Icon(Icons.delete_sweep_outlined, color: S.muted(context)),
              tooltip: loc.deleteAllPhotos,
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _busy ? null : _showAddSheet,
        backgroundColor: S.accent,
        foregroundColor: Colors.white,
        child: _busy
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Icon(Icons.add_a_photo_outlined),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
            child: Text(loc.photoApprovalHelp, style: S.caption(context)),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: Row(
              children: [
                _FilterChip(
                  label: loc.photoFilterAll,
                  count: all.length,
                  selected: _filter == null,
                  onTap: () => setState(() => _filter = null),
                ),
                _FilterChip(
                  label: loc.photoStatusWaiting,
                  count: store.countFor(PhotoApprovalStatus.waitingApproval),
                  selected: _filter == PhotoApprovalStatus.waitingApproval,
                  color: _statusColor(PhotoApprovalStatus.waitingApproval),
                  onTap: () => setState(
                    () => _filter = PhotoApprovalStatus.waitingApproval,
                  ),
                ),
                _FilterChip(
                  label: loc.photoStatusApproved,
                  count: store.countFor(PhotoApprovalStatus.approved),
                  selected: _filter == PhotoApprovalStatus.approved,
                  color: _statusColor(PhotoApprovalStatus.approved),
                  onTap: () =>
                      setState(() => _filter = PhotoApprovalStatus.approved),
                ),
                _FilterChip(
                  label: loc.photoStatusRejected,
                  count: store.countFor(PhotoApprovalStatus.rejected),
                  selected: _filter == PhotoApprovalStatus.rejected,
                  color: _statusColor(PhotoApprovalStatus.rejected),
                  onTap: () =>
                      setState(() => _filter = PhotoApprovalStatus.rejected),
                ),
                _FilterChip(
                  label: loc.photoStatusMoreInfo,
                  count: store.countFor(PhotoApprovalStatus.moreInfoNeeded),
                  selected: _filter == PhotoApprovalStatus.moreInfoNeeded,
                  color: _statusColor(PhotoApprovalStatus.moreInfoNeeded),
                  onTap: () => setState(
                    () => _filter = PhotoApprovalStatus.moreInfoNeeded,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: photos.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.photo_library_outlined,
                            size: 48,
                            color: S.muted(context),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            all.isEmpty
                                ? loc.myPhotosEmpty
                                : loc.photoFilterEmpty,
                            textAlign: TextAlign.center,
                            style: S.caption(context),
                          ),
                          if (all.isEmpty) ...[
                            const SizedBox(height: 16),
                            OutlinedButton.icon(
                              onPressed: _busy ? null : _showAddSheet,
                              icon: const Icon(Icons.add),
                              label: Text(loc.addPhoto),
                            ),
                          ],
                        ],
                      ),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 88),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                    ),
                    itemCount: photos.length,
                    itemBuilder: (context, index) {
                      final photo = photos[index];
                      final tip = _statusTip(loc, photo);
                      return Tooltip(
                        message: tip,
                        preferBelow: false,
                        waitDuration: const Duration(milliseconds: 250),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Material(
                                color: S.field(context),
                                child: InkWell(
                                  onTap: () => _openPreview(photo),
                                  onLongPress: () {
                                    ScaffoldMessenger.of(context)
                                        .hideCurrentSnackBar();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(tip),
                                        duration: const Duration(seconds: 4),
                                      ),
                                    );
                                  },
                                  child: _PhotoThumb(photo: photo),
                                ),
                              ),
                              Positioned(
                                left: 4,
                                right: 28,
                                bottom: 4,
                                child: _StatusPill(
                                  label: _statusLabel(loc, photo.status),
                                  color: _statusColor(photo.status),
                                  tip: tip,
                                ),
                              ),
                              Positioned(
                                top: 4,
                                right: 4,
                                child: Material(
                                  color: Colors.black54,
                                  shape: const CircleBorder(),
                                  child: InkWell(
                                    customBorder: const CircleBorder(),
                                    onTap: () => _confirmDelete(photo),
                                    child: const Padding(
                                      padding: EdgeInsets.all(6),
                                      child: Icon(
                                        Icons.close,
                                        size: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
    this.color,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final active = color ?? S.accent;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text('$label ($count)'),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: active.withValues(alpha: 0.15),
        checkmarkColor: active,
        labelStyle: TextStyle(
          fontSize: 12,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          color: selected ? active : S.ink(context),
        ),
        side: BorderSide(color: selected ? active : S.line(context)),
        backgroundColor: S.bg(context),
        showCheckmark: false,
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.label,
    required this.color,
    required this.tip,
  });

  final String label;
  final Color color;
  final String tip;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tip,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.72),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _PhotoThumb extends StatelessWidget {
  const _PhotoThumb({required this.photo});

  final ProfilePhoto photo;

  @override
  Widget build(BuildContext context) {
    if (photo.isMock || photo.path.startsWith('mock://')) {
      return ColoredBox(
        color: _mockColor(photo.status),
        child: Icon(Icons.person, color: Colors.white.withValues(alpha: 0.85), size: 36),
      );
    }
    return Image.file(
      File(photo.path),
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Icon(
        Icons.broken_image_outlined,
        color: S.muted(context),
      ),
    );
  }

  Color _mockColor(PhotoApprovalStatus status) {
    switch (status) {
      case PhotoApprovalStatus.waitingApproval:
        return const Color(0xFFA16207);
      case PhotoApprovalStatus.approved:
        return const Color(0xFF15803D);
      case PhotoApprovalStatus.rejected:
        return const Color(0xFFB91C1C);
      case PhotoApprovalStatus.moreInfoNeeded:
        return const Color(0xFF1D4ED8);
    }
  }
}

class _PhotoPreviewPage extends StatelessWidget {
  const _PhotoPreviewPage({
    required this.photo,
    required this.onDelete,
    required this.statusLabel,
    required this.statusTip,
    required this.statusColor,
  });

  final ProfilePhoto photo;
  final VoidCallback onDelete;
  final String statusLabel;
  final String statusTip;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline),
            tooltip: loc.delete,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: InteractiveViewer(
                child: photo.isMock || photo.path.startsWith('mock://')
                    ? Icon(Icons.person, size: 160, color: statusColor)
                    : Image.file(File(photo.path), fit: BoxFit.contain),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            color: const Color(0xFF111111),
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: statusColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      statusLabel,
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  statusTip,
                  style: const TextStyle(color: Color(0xFFD4D4D8), height: 1.35),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
