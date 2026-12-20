import 'package:flutter/material.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/nav/app_drawer.dart';
import '../../app/nav/transitions.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';
import '../access/access_rights_page.dart';
import '../inbox/inbox_widgets.dart';

String _attachLabel(Json j, String type) {
  switch (type) {
    case 'CONTACT':
      return '${j['firstName'] ?? ''} ${j['lastName'] ?? ''}'.trim();
    case 'COMPANY':
    case 'TAG':
      return '${j['name'] ?? ''}';
    case 'ATTACHMENT':
      return '${j['fileName'] ?? ''}';
    case 'QUOTE':
      final subject = j['subject'];
      return '${j['quoteNumber'] ?? ''}${subject == null ? '' : ' · $subject'}';
    case 'ORDER':
      return '${j['direction'] == 'SUPPLIER' ? 'PO' : 'SO'} ${j['orderNumber'] ?? ''}';
    case 'ACTIVITY':
      return '${j['subject'] ?? ''}';
    default:
      return '';
  }
}

IconData _iconFor(String type) {
  switch (type) {
    case 'CONTACT':
      return Icons.person_outline;
    case 'COMPANY':
      return Icons.apartment_outlined;
    case 'ATTACHMENT':
      return Icons.attach_file_rounded;
    case 'QUOTE':
      return Icons.verified_outlined;
    case 'ORDER':
      return Icons.receipt_long_outlined;
    case 'TAG':
      return Icons.sell_outlined;
    case 'ACTIVITY':
      return Icons.event_available_outlined;
    default:
      return Icons.link;
  }
}

String _typeLabel(BuildContext context, String type) {
  final l = context.l10n;
  switch (type) {
    case 'CONTACT':
      return l.attachContact;
    case 'COMPANY':
      return l.attachCompany;
    case 'ATTACHMENT':
      return l.attachFile;
    case 'QUOTE':
      return l.attachQuote;
    case 'ORDER':
      return l.attachOrder;
    case 'TAG':
      return l.attachTag;
    case 'ACTIVITY':
      return l.attachTask;
    default:
      return type;
  }
}

const _pickerTypes = <String>['CONTACT', 'COMPANY', 'ATTACHMENT', 'QUOTE', 'ORDER', 'TAG', 'ACTIVITY'];

String _pathFor(String type) {
  switch (type) {
    case 'CONTACT':
      return '/crm/api/contacts';
    case 'COMPANY':
      return '/crm/api/companies';
    case 'ATTACHMENT':
      return '/crm/api/attachments';
    case 'QUOTE':
      return '/crm/api/quotes';
    case 'ORDER':
      return '/crm/api/orders';
    case 'TAG':
      return '/crm/api/tags';
    case 'ACTIVITY':
      return '/crm/api/activities';
    default:
      return '/crm/api/contacts';
  }
}

/// News feed: posts with the records they carry. Long-press a post to set who may read or edit it.
class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  List<Json> _posts = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final raw = await CrmRepo.list('/crm/api/feed');
      if (mounted) setState(() => _posts = raw);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _compose() async {
    final posted = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const _Composer(),
    );
    if (posted == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      drawer: const AppDrawer(currentKey: 'feed'),
      appBar: AppBar(
        title: Text(l.navFeed),
        actions: const [InboxActions()],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _compose,
        icon: const Icon(Icons.edit_outlined),
        label: Text(l.feedNew),
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: _loading && _posts.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? ErrorState(message: _error!, onRetry: _load)
                : _posts.isEmpty
                    ? ListView(children: [
                        EmptyState(icon: Icons.forum_outlined, title: l.feedEmpty),
                      ])
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                        itemCount: _posts.length,
                        itemBuilder: (context, i) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _PostCard(post: _posts[i], onChanged: _load),
                        ),
                      ),
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  final Json post;
  final VoidCallback onChanged;
  const _PostCard({required this.post, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final id = '${post['id']}';
    final attachments = (post['attachments'] as List? ?? const []).whereType<Map>().toList();
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onLongPress: () async {
          await Navigator.of(context).push(slideRoute(AccessRightsPage(
            recordType: 'post',
            recordId: id,
            title: l.feedAccess,
          )));
          onChanged();
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${post['body'] ?? ''}', style: const TextStyle(fontSize: 15, height: 1.4)),
              if (attachments.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final a in attachments)
                      Chip(
                        avatar: Icon(_iconFor('${a['type']}'), size: 16, color: AppColors.brand),
                        label: Text('${a['label'] ?? ''}', overflow: TextOverflow.ellipsis),
                        side: BorderSide(color: AppColors.divider),
                        backgroundColor: AppColors.surface,
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.favorite_border, size: 16, color: AppColors.muted),
                  const SizedBox(width: 4),
                  Text('${post['likeCount'] ?? 0}', style: TextStyle(color: AppColors.muted, fontSize: 12)),
                  const SizedBox(width: 16),
                  Icon(Icons.chat_bubble_outline, size: 16, color: AppColors.muted),
                  const SizedBox(width: 4),
                  Text('${post['commentCount'] ?? 0}', style: TextStyle(color: AppColors.muted, fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// New post: text plus any number of records picked from the lists the user can open.
class _Composer extends StatefulWidget {
  const _Composer();

  @override
  State<_Composer> createState() => _ComposerState();
}

class _ComposerState extends State<_Composer> {
  final _body = TextEditingController();
  final List<Json> _attached = [];
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _body.dispose();
    super.dispose();
  }

  Future<void> _pickType() async {
    final type = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text(context.l10n.feedPickType, style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
            for (final t in _pickerTypes)
              ListTile(
                leading: Icon(_iconFor(t), color: AppColors.brand),
                title: Text(_typeLabel(context, t)),
                onTap: () => Navigator.pop(ctx, t),
              ),
          ],
        ),
      ),
    );
    if (type == null || !mounted) return;
    await _pickRecord(type);
  }

  Future<void> _pickRecord(String type) async {
    final l = context.l10n;
    List<Json> rows;
    try {
      rows = await CrmRepo.list(_pathFor(type));
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
      return;
    }
    if (!mounted) return;
    if (rows.isEmpty) {
      setState(() => _error = l.feedNothingToAttach);
      return;
    }
    final picked = await showModalBottomSheet<Json>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(ctx).height * 0.6,
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: Text(l.feedPickRecord, style: const TextStyle(fontWeight: FontWeight.w700)),
              ),
              for (final r in rows)
                if (_attachLabel(r, type).isNotEmpty)
                  ListTile(
                    leading: Icon(_iconFor(type), color: AppColors.brand),
                    title: Text(_attachLabel(r, type), maxLines: 1, overflow: TextOverflow.ellipsis),
                    onTap: () => Navigator.pop(ctx, r),
                  ),
            ],
          ),
        ),
      ),
    );
    if (picked == null || !mounted) return;
    final id = '${picked['id']}';
    if (_attached.any((a) => a['type'] == type && a['id'] == id)) return;
    setState(() {
      _attached.add({'type': type, 'id': id, 'label': _attachLabel(picked, type)});
      _error = null;
    });
  }

  Future<void> _send() async {
    final text = _body.text.trim();
    if (text.isEmpty || _sending) return;
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await ApiClient.instance.post('/crm/api/feed', body: {
        'body': text,
        'attachments': [for (final a in _attached) {'type': a['type'], 'id': a['id']}],
      });
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.viewInsetsOf(context).bottom + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _body,
            autofocus: true,
            minLines: 3,
            maxLines: 8,
            decoration: InputDecoration(hintText: l.feedBodyHint),
          ),
          if (_attached.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final a in _attached)
                  InputChip(
                    avatar: Icon(_iconFor('${a['type']}'), size: 16, color: AppColors.brand),
                    label: Text('${a['label']}', overflow: TextOverflow.ellipsis),
                    onDeleted: () => setState(() => _attached.remove(a)),
                  ),
              ],
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: TextStyle(color: AppColors.danger)),
          ],
          const SizedBox(height: 8),
          Row(
            children: [
              TextButton.icon(
                onPressed: _pickType,
                icon: const Icon(Icons.add_link),
                label: Text(l.feedAddAttachment),
              ),
              const Spacer(),
              FilledButton(
                onPressed: _sending ? null : _send,
                child: _sending
                    ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2))
                    : Text(l.feedPost),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
