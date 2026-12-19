import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/l10n_context.dart';
import '../models/models.dart';

/// İşletme ayarları: ad, merkez eyalet, vergi yükümlülüğü (nexus) eyaletleri.
class SettingsSection extends StatefulWidget {
  const SettingsSection({super.key, required this.api});
  final AccountingApi api;

  @override
  State<SettingsSection> createState() => _SettingsSectionState();
}

class _SettingsSectionState extends State<SettingsSection> {
  final _name = TextEditingController();
  final _state = TextEditingController();
  final _nexus = TextEditingController();
  late Future<BusinessInfo> _future;
  bool _busy = false;
  String? _message;
  String? _error;

  @override
  void initState() {
    super.initState();
    _future = widget.api.business().then((b) {
      _name.text = b.name;
      _state.text = b.stateCode;
      _nexus.text = b.nexusStates.join(', ');
      return b;
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _state.dispose();
    _nexus.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l = context.l10n;
    final nexus = _nexus.text
        .split(',')
        .map((e) => e.trim().toUpperCase())
        .where((e) => e.isNotEmpty)
        .toList();
    setState(() {
      _busy = true;
      _error = null;
      _message = null;
    });
    try {
      final saved = await widget.api.saveBusiness(
        name: _name.text.trim(),
        stateCode: _state.text.trim().toUpperCase(),
        nexusStates: nexus,
      );
      setState(() => _message = l.settingsSaved(saved.name, saved.nexusStates.join(', '), saved.stateCode));
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return FutureBuilder<BusinessInfo>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasError) return Center(child: Text(l.mobileLoadFailed('${snap.error}')));
        final biz = snap.data!;
        final initials = biz.name
            .split(RegExp(r'\s+'))
            .where((w) => w.isNotEmpty)
            .take(2)
            .map((w) => w[0])
            .join()
            .toUpperCase();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(l.settingsNote, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 16),
            Text(l.settingsAccountTitle, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: CircleAvatar(child: Text(initials.isEmpty ? '?' : initials)),
                title: Text(biz.name),
                subtitle: Text(l.settingsAccountNote),
              ),
            ),
            const SizedBox(height: 16),
            Text(l.settingsBusinessTitle, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            TextField(controller: _name, decoration: InputDecoration(labelText: l.settingsFieldName)),
            const SizedBox(height: 12),
            TextField(
              controller: _state,
              maxLength: 2,
              decoration: InputDecoration(labelText: l.settingsFieldState),
            ),
            const SizedBox(height: 12),
            TextField(controller: _nexus, decoration: InputDecoration(labelText: l.settingsFieldNexus)),
            const SizedBox(height: 16),
            FilledButton(onPressed: _busy ? null : _save, child: Text(l.commonSave)),
            if (_message != null)
              Padding(padding: const EdgeInsets.only(top: 12), child: Text(_message!)),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
          ],
        );
      },
    );
  }
}
