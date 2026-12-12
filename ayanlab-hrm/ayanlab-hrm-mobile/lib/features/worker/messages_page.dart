import 'package:flutter/material.dart';

import '../staffing/staffing_theme.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Messages + AI assistant warning (M3-19 / FR-MSG).
class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;
  final _input = TextEditingController();
  final _thread = <_Msg>[];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_thread.isEmpty) {
      final loc = AppLocalizations.of(context)!;
      _thread.addAll([
        _Msg(fromAssistant: true, text: loc.chatbotDisclaimer),
        _Msg(fromAssistant: true, text: loc.chatbotGreeting),
      ]);
    }
  }

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    _input.dispose();
    super.dispose();
  }

  void _send() {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _thread.add(_Msg(fromAssistant: false, text: text));
      _thread.add(
        _Msg(
          fromAssistant: true,
          text:
              AppLocalizations.of(context)!.chatbotReply(text),
        ),
      );
      _input.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      children: [
        TabBar(
          controller: _tabs,
          labelColor: const Color(0xFF0037B0),
          unselectedLabelColor: S.muted(context),
          indicatorColor: const Color(0xFF0037B0),
          tabs: [
            Tab(text: loc.uiChats),
            Tab(text: loc.discover),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabs,
            children: [
              Column(
                children: [
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF8E6),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      loc.uiAiGeneratedResponsesMayBe,
                      style: S.caption(context).copyWith(color: const Color(0xFF8A6D1D)),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                      itemCount: _thread.length,
                      itemBuilder: (context, i) {
                        final m = _thread[i];
                        return _Bubble(fromAssistant: m.fromAssistant, text: m.text);
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: TextField(
                      controller: _input,
                      onSubmitted: (_) => _send(),
                      decoration: staffField(context).copyWith(
                        hintText: loc.uiMessageIwAssistant,
                        suffixIcon: IconButton(
                          onPressed: _send,
                          icon: const Icon(Icons.send_outlined),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  ListTile(
                    leading: const Icon(Icons.auto_awesome),
                    title: Text(loc.uiIwAssistant),
                    subtitle: Text(loc.uiAiHelpForShiftsAnd),
                    onTap: () => _tabs.animateTo(0),
                  ),
                  ListTile(
                    leading: Icon(Icons.group_add_outlined),
                    title: Text(loc.uiNewGroupChat),
                    subtitle: Text(loc.uiComingSoonMock),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Msg {
  const _Msg({required this.fromAssistant, required this.text});
  final bool fromAssistant;
  final String text;
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.fromAssistant, required this.text});

  final bool fromAssistant;
  final String text;

  @override
  Widget build(BuildContext context) {
    final align = fromAssistant ? Alignment.centerLeft : Alignment.centerRight;
    final bg = fromAssistant ? S.field(context) : const Color(0xFF0037B0).withValues(alpha: 0.12);
    return Align(
      alignment: align,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.82),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(text, style: S.body(context)),
      ),
    );
  }
}
