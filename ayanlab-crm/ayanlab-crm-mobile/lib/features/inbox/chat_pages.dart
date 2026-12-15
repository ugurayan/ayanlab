import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/session/session.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';

const _chatPoll = Duration(seconds: 5);
const _presencePoll = Duration(seconds: 20);

String _when(DateTime? t, String locale) => t == null ? '' : DateFormat.MMMd(locale).add_jm().format(t.toLocal());

/// Company chat: colleagues with their online state, and the mailbox.
class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 2, vsync: this);
  List<Member> _members = [];
  Map<String, PresenceEntry> _roster = {};
  String _myStatus = 'AVAILABLE';
  Timer? _timer;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
    _timer = Timer.periodic(_presencePoll, (_) => _loadOnline());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final members = await CrmRepo.members();
      if (mounted) setState(() => _members = members);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    }
    await _loadOnline();
  }

  Future<void> _loadOnline() async {
    try {
      final roster = await CrmRepo.presenceRoster();
      final mine = await CrmRepo.myPresenceStatus();
      if (mounted) {
        setState(() {
          _roster = {for (final r in roster) r.profileId: r};
          _myStatus = mine;
        });
      }
    } on ApiException catch (_) {
      // Presence is informational; keep the last known state.
    }
  }

  bool _isOnline(String id) => _roster[id]?.online ?? false;

  Future<void> _chooseStatus() async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Text(ctx.l10n.presenceSetStatus, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
              ),
            ),
            for (final s in _statusOptions)
              ListTile(
                leading: CircleAvatar(radius: 6, backgroundColor: _statusColor(s, true)),
                title: Text(_statusLabel(ctx, s)),
                trailing: s == _myStatus ? const Icon(Icons.check, color: AppColors.brand) : null,
                onTap: () => Navigator.pop(ctx, s),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Text(ctx.l10n.presenceSoundHint, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
    if (picked == null) return;
    try {
      await CrmRepo.setMyPresenceStatus(picked);
      if (mounted) setState(() => _myStatus = picked);
      await _loadOnline();
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final me = AppSession.instance.profileId;
    final others = _members.where((m) => m.profileId.isNotEmpty && m.profileId != me && m.active).toList()
      ..sort((a, b) => (_isOnline(b.profileId) ? 1 : 0).compareTo(_isOnline(a.profileId) ? 1 : 0));
    return Scaffold(
      appBar: AppBar(
        title: Text(l.inboxChat),
        actions: [
          IconButton(
            tooltip: l.presenceSetStatus,
            onPressed: _chooseStatus,
            icon: Icon(Icons.circle, size: 14, color: _statusColor(_myStatus, true)),
          ),
        ],
        bottom: TabBar(
          controller: _tabs,
          tabs: [Tab(text: l.inboxTeam), Tab(text: l.inboxMailbox)],
        ),
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          if (_error != null)
            ErrorState(message: _error!, onRetry: _load)
          else if (others.isEmpty)
            EmptyState(icon: Icons.groups_outlined, title: l.inboxNoColleagues)
          else
            RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                children: [
                  for (final m in others)
                    ListTile(
                      leading: Stack(children: [
                        Avatar(text: Avatar.initialsOf(m.displayName), color: AppColors.brand, radius: 20),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 11,
                            height: 11,
                            decoration: BoxDecoration(
                              color: _statusColor(_roster[m.profileId]?.status ?? 'AVAILABLE', _isOnline(m.profileId)),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                          ),
                        ),
                      ]),
                      title: Text(m.displayName),
                      subtitle: Text(_isOnline(m.profileId) ? _statusLabel(context, _roster[m.profileId]?.status ?? 'AVAILABLE') : l.inboxOffline),
                      onTap: () => Navigator.push(context, MaterialPageRoute(
                        builder: (_) => ConversationPage(peer: m),
                      )),
                    ),
                ],
              ),
            ),
          const MailboxPage(),
        ],
      ),
    );
  }
}

/// One-to-one thread with a colleague. Refreshes every few seconds.
class ConversationPage extends StatefulWidget {
  final Member peer;
  const ConversationPage({super.key, required this.peer});

  @override
  State<ConversationPage> createState() => _ConversationPageState();
}

class _ConversationPageState extends State<ConversationPage> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  List<InternalMessage> _thread = [];
  Timer? _timer;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _load();
    _timer = Timer.periodic(_chatPoll, (_) => _load());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final thread = await CrmRepo.conversation(widget.peer.profileId);
      if (mounted) setState(() => _thread = thread);
    } on ApiException catch (_) {
      // Keep the thread on screen; the next poll retries.
    }
  }

  Future<void> _send() async {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    setState(() => _sending = true);
    try {
      await CrmRepo.sendMessage([widget.peer.profileId], null, text, null);
      _input.clear();
      await _load();
      if (_scroll.hasClients) _scroll.jumpTo(_scroll.position.maxScrollExtent);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final me = AppSession.instance.profileId;
    return Scaffold(
      appBar: AppBar(title: Text(widget.peer.displayName)),
      body: Column(
        children: [
          Expanded(
            child: _thread.isEmpty
                ? Center(child: Text(l.inboxNoMessages, style: const TextStyle(color: AppColors.muted)))
                : ListView.builder(
                    controller: _scroll,
                    padding: const EdgeInsets.all(12),
                    itemCount: _thread.length,
                    itemBuilder: (_, i) {
                      final m = _thread[i];
                      final mine = m.senderProfileId == me;
                      return Align(
                        alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.75),
                          decoration: BoxDecoration(
                            color: mine ? AppColors.brand : AppColors.surface,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(m.body, style: TextStyle(color: mine ? Colors.white : AppColors.ink)),
                              const SizedBox(height: 2),
                              Text(_when(m.createdAt, Localizations.localeOf(context).toLanguageTag()),
                                  style: TextStyle(fontSize: 11, color: mine ? Colors.white70 : AppColors.muted)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 8, 8),
              child: Row(children: [
                Expanded(
                  child: TextField(
                    controller: _input,
                    minLines: 1,
                    maxLines: 4,
                    decoration: InputDecoration(hintText: l.inboxChatHint),
                  ),
                ),
                IconButton(
                  onPressed: _sending ? null : _send,
                  icon: const Icon(Icons.send, color: AppColors.brand),
                  tooltip: l.inboxSend,
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

/// Inbox and sent folders of internal mail.
class MailboxPage extends StatefulWidget {
  const MailboxPage({super.key});

  @override
  State<MailboxPage> createState() => _MailboxPageState();
}

class _MailboxPageState extends State<MailboxPage> {
  String _folder = 'inbox';
  List<InternalMessage> _items = [];
  Map<String, String> _names = {};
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
      final results = await Future.wait([
        CrmRepo.messages(_folder),
        CrmRepo.members().catchError((_) => <Member>[]),
      ]);
      final members = results[1] as List<Member>;
      if (mounted) {
        setState(() {
          _items = results[0] as List<InternalMessage>;
          _names = {for (final m in members) m.profileId: m.displayName};
        });
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _compose() async {
    final sent = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => const ComposePage()));
    if (sent == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.brand,
        onPressed: _compose,
        tooltip: l.inboxCompose,
        child: const Icon(Icons.edit_outlined, color: Colors.white),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'inbox', label: Text(l.inboxFolderInbox)),
                ButtonSegment(value: 'sent', label: Text(l.inboxFolderSent)),
              ],
              selected: {_folder},
              onSelectionChanged: (s) {
                setState(() => _folder = s.first);
                _load();
              },
            ),
          ),
          Expanded(
            child: _loading && _items.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? ErrorState(message: _error!, onRetry: _load)
                    : _items.isEmpty
                        ? EmptyState(icon: Icons.mail_outline, title: l.inboxNoMessages)
                        : RefreshIndicator(
                            onRefresh: _load,
                            child: ListView.builder(
                              itemCount: _items.length,
                              itemBuilder: (_, i) {
                                final m = _items[i];
                                final other = _folder == 'inbox' ? m.senderProfileId : m.recipientProfileId;
                                final unread = _folder == 'inbox' && m.readAt == null;
                                return ListTile(
                                  leading: Avatar(
                                    text: Avatar.initialsOf(_names[other] ?? '?'),
                                    color: AppColors.brand,
                                    radius: 20,
                                  ),
                                  title: Text(
                                    m.subject?.isNotEmpty == true ? m.subject! : l.inboxNoSubject,
                                    style: TextStyle(fontWeight: unread ? FontWeight.w800 : FontWeight.w500),
                                  ),
                                  subtitle: Text(
                                    '${_folder == 'inbox' ? l.inboxFrom : l.inboxTo} ${_names[other] ?? l.inboxUnknown} · ${_when(m.createdAt, locale)}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  trailing: unread
                                      ? Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(color: AppColors.brandSoft, borderRadius: BorderRadius.circular(10)),
                                          child: Text(l.inboxNew, style: const TextStyle(fontSize: 11, color: AppColors.brand)),
                                        )
                                      : null,
                                  onTap: () async {
                                    await Navigator.push(context, MaterialPageRoute(
                                      builder: (_) => MessageDetailPage(message: m, folder: _folder, names: _names),
                                    ));
                                    _load();
                                  },
                                );
                              },
                            ),
                          ),
          ),
        ],
      ),
    );
  }
}

class MessageDetailPage extends StatefulWidget {
  final InternalMessage message;
  final String folder;
  final Map<String, String> names;
  const MessageDetailPage({super.key, required this.message, required this.folder, required this.names});

  @override
  State<MessageDetailPage> createState() => _MessageDetailPageState();
}

class _MessageDetailPageState extends State<MessageDetailPage> {
  @override
  void initState() {
    super.initState();
    if (widget.folder == 'inbox' && widget.message.readAt == null) {
      CrmRepo.markMessageRead(widget.message.id).catchError((_) {});
    }
  }

  Future<void> _delete() async {
    try {
      await CrmRepo.hideMessage(widget.message.id);
      if (mounted) Navigator.pop(context);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final m = widget.message;
    final inbox = widget.folder == 'inbox';
    final other = inbox ? m.senderProfileId : m.recipientProfileId;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Scaffold(
      appBar: AppBar(
        title: Text(m.subject?.isNotEmpty == true ? m.subject! : l.inboxNoSubject),
        actions: [IconButton(icon: const Icon(Icons.delete_outline), onPressed: _delete, tooltip: l.inboxDelete)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('${inbox ? l.inboxFrom : l.inboxTo} ${widget.names[other] ?? l.inboxUnknown}',
              style: const TextStyle(fontWeight: FontWeight.w700)),
          Text(_when(m.createdAt, locale), style: const TextStyle(color: AppColors.muted, fontSize: 12)),
          const SizedBox(height: 16),
          Text(m.body),
          const SizedBox(height: 20),
          if (inbox)
            OutlinedButton.icon(
              icon: const Icon(Icons.reply_outlined),
              label: Text(l.inboxReply),
              onPressed: () => Navigator.push(context, MaterialPageRoute(
                builder: (_) => ComposePage(
                  recipientId: m.senderProfileId,
                  subject: m.subject,
                  parentId: m.id,
                ),
              )),
            ),
        ],
      ),
    );
  }
}

/// New message or reply. Recipients are colleagues; each one gets their own copy.
class ComposePage extends StatefulWidget {
  final String? recipientId;
  final String? subject;
  final String? parentId;
  const ComposePage({super.key, this.recipientId, this.subject, this.parentId});

  @override
  State<ComposePage> createState() => _ComposePageState();
}

class _ComposePageState extends State<ComposePage> {
  final _subject = TextEditingController();
  final _body = TextEditingController();
  final Set<String> _to = {};
  List<Member> _members = [];
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    if (widget.recipientId != null) _to.add(widget.recipientId!);
    if (widget.subject != null && widget.subject!.isNotEmpty) {
      _subject.text = widget.subject!.startsWith('Re: ') ? widget.subject! : 'Re: ${widget.subject}';
    }
    CrmRepo.members().then((m) {
      if (mounted) setState(() => _members = m);
    }).catchError((_) {});
  }

  @override
  void dispose() {
    _subject.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final l = context.l10n;
    if (_to.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.inboxRecipientRequired)));
      return;
    }
    if (_body.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.inboxBodyRequired)));
      return;
    }
    setState(() => _saving = true);
    try {
      await CrmRepo.sendMessage(_to.toList(), _subject.text.trim().isEmpty ? null : _subject.text.trim(),
          _body.text.trim(), widget.parentId);
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final me = AppSession.instance.profileId;
    final recipients = _members.where((m) => m.profileId.isNotEmpty && m.profileId != me && m.active);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.parentId == null ? l.inboxCompose : l.inboxReply),
        actions: [
          TextButton(
            onPressed: _saving ? null : _send,
            child: Text(l.inboxSend, style: const TextStyle(color: AppColors.brand, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 40),
        children: [
          SectionLabel(l.inboxRecipients),
          for (final m in recipients)
            CheckboxListTile(
              value: _to.contains(m.profileId),
              title: Text(m.displayName),
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (v) => setState(() => v == true ? _to.add(m.profileId) : _to.remove(m.profileId)),
            ),
          SectionLabel(l.inboxSubject),
          FieldRow(controller: _subject, label: l.inboxSubject),
          SectionLabel(l.inboxBody),
          FieldRow(controller: _body, label: l.inboxBody, maxLines: 8),
        ],
      ),
    );
  }
}

const _statusOptions = ['AVAILABLE', 'BUSY', 'IN_MEETING', 'NOT_AVAILABLE'];

/// Dot colour for a member: grey when offline, otherwise by the status they chose.
Color _statusColor(String status, bool online) {
  if (!online) return AppColors.muted;
  if (status == 'BUSY') return const Color(0xFFE5484D);
  if (status == 'IN_MEETING') return const Color(0xFFF5A524);
  if (status == 'NOT_AVAILABLE') return const Color(0xFF9AA3B5);
  return AppColors.success;
}

String _statusLabel(BuildContext context, String status) {
  final l = context.l10n;
  if (status == 'BUSY') return l.presenceBusy;
  if (status == 'IN_MEETING') return l.presenceInMeeting;
  if (status == 'NOT_AVAILABLE') return l.presenceNotAvailable;
  return l.presenceAvailable;
}
