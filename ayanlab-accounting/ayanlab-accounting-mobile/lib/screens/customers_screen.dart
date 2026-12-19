import 'package:flutter/material.dart';

import '../accounting/api_api.dart';
import '../core/i18n/l10n_context.dart';
import '../models/models.dart';
import 'add_signal.dart';

/// Müşteriler bölümü: liste + "müşteri ekle" formu.
class CustomersSection extends StatefulWidget {
  const CustomersSection({super.key, required this.api, required this.addSignal});
  final AccountingApi api;
  final ValueNotifier<int> addSignal;

  @override
  State<CustomersSection> createState() => _CustomersSectionState();
}

class _CustomersSectionState extends State<CustomersSection> with AddSignalMixin<CustomersSection> {
  late Future<List<Customer>> _future;

  @override
  ValueNotifier<int>? get addSignal => widget.addSignal;

  @override
  void initState() {
    super.initState();
    _future = widget.api.customers();
  }

  @override
  void onAdd() => _openAdd();

  void _reload() => setState(() => _future = widget.api.customers());

  Future<void> _openAdd() async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _CustomerForm(api: widget.api),
    );
    if (saved == true) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return RefreshIndicator(
      onRefresh: () async => _reload(),
      child: FutureBuilder<List<Customer>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text(l.mobileLoadFailed('${snap.error}')));
          final items = snap.data!;
          if (items.isEmpty) return Center(child: Text(l.commonNone));
          return ListView.separated(
            padding: const EdgeInsets.only(bottom: 90),
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final c = items[i];
              return ListTile(
                title: Text(c.name),
                subtitle: Text('${c.email ?? l.commonNone}  ·  ${c.shipState ?? l.commonNone}'),
                trailing: Text(c.exemptionCertificate != null ? l.commonOnFile : l.commonNone),
              );
            },
          );
        },
      ),
    );
  }
}

class _CustomerForm extends StatefulWidget {
  const _CustomerForm({required this.api});
  final AccountingApi api;

  @override
  State<_CustomerForm> createState() => _CustomerFormState();
}

class _CustomerFormState extends State<_CustomerForm> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _state = TextEditingController();
  final _city = TextEditingController();
  final _zip = TextEditingController();
  final _exemption = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    for (final c in [_name, _email, _state, _city, _zip, _exemption]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _opt(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    final l = context.l10n;
    if (_name.text.trim().isEmpty) {
      setState(() => _error = l.customersFieldName);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.api.createCustomer(
        name: _name.text.trim(),
        email: _opt(_email),
        shipState: _opt(_state)?.toUpperCase(),
        shipCity: _opt(_city),
        shipZip: _opt(_zip),
        exemptionCertificate: _opt(_exemption),
      );
      if (mounted) Navigator.of(context).pop(true);
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.customersAdd),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _name, decoration: InputDecoration(labelText: l.customersFieldName)),
            TextField(controller: _email, decoration: InputDecoration(labelText: l.customersFieldEmail)),
            TextField(
              controller: _state,
              maxLength: 2,
              decoration: InputDecoration(labelText: l.customersFieldShipState),
            ),
            TextField(controller: _city, decoration: InputDecoration(labelText: l.customersFieldShipCity)),
            TextField(controller: _zip, decoration: InputDecoration(labelText: l.customersFieldShipZip)),
            TextField(controller: _exemption, decoration: InputDecoration(labelText: l.customersFieldExemption)),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.of(context).pop(false), child: Text(l.commonCancel)),
        FilledButton(onPressed: _busy ? null : _save, child: Text(l.commonSave)),
      ],
    );
  }
}
