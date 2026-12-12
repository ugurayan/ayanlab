import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../staffing/staffing_theme.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Suggest a business (M3-30 · AKIŞ-28 / FR-REF-004).
class ContributePage extends StatefulWidget {
  const ContributePage({super.key});

  @override
  State<ContributePage> createState() => _ContributePageState();
}

class _ContributePageState extends State<ContributePage> {
  final _name = TextEditingController();
  final _address = TextEditingController();
  final _contact = TextEditingController();
  final _notes = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    _contact.dispose();
    _notes.dispose();
    super.dispose();
  }

  bool get _ready =>
      _name.text.trim().isNotEmpty && _address.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: S.bg(context),
      appBar: AppBar(
        title: Text(loc.uiContributeABusiness, style: S.title(context)),
        backgroundColor: S.bg(context),
        foregroundColor: S.ink(context),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Text(
            loc.uiSuggestAWorkplaceSuggestionsGo,
            style: S.caption(context),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            decoration: staffField(context).copyWith(labelText: loc.uiBusinessName),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _address,
            decoration: staffField(context).copyWith(labelText: loc.admFieldAddress),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _contact,
            decoration: staffField(context).copyWith(labelText: loc.uiContactOptional),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notes,
            maxLines: 3,
            decoration: staffField(context).copyWith(labelText: loc.uiNotesOptional),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _ready
                ? () {
                    context.read<WorkerStore>().submitBusinessSuggestion(
                          name: _name.text.trim(),
                          address: _address.text.trim(),
                          contact: _contact.text.trim(),
                          notes: _notes.text.trim(),
                        );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(loc.uiSuggestionQueuedForReviewMock),
                      ),
                    );
                    Navigator.of(context).pop();
                  }
                : null,
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF0037B0),
              minimumSize: const Size.fromHeight(48),
            ),
            child: Text(loc.uiSubmitSuggestion),
          ),
        ],
      ),
    );
  }
}
