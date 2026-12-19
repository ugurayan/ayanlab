import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/format.dart';
import '../core/i18n/l10n_context.dart';
import '../models/cash_template_models.dart';
import 'add_signal.dart';

String _iso(DateTime d) => '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Kasa ve bankalar: dönem seçici + toplamlar, hesap listesi, "yeni kasa" formu.
class CashSection extends StatefulWidget {
  const CashSection({super.key, required this.api, required this.addSignal});
  final AccountingApi api;
  final ValueNotifier<int> addSignal;

  @override
  State<CashSection> createState() => _CashSectionState();
}

enum _Period { day, week, month, year }

class _CashSectionState extends State<CashSection> with AddSignalMixin<CashSection> {
  _Period _period = _Period.month;
  late Future<(CashReport, List<CashAccount>)> _future;

  @override
  ValueNotifier<int>? get addSignal => widget.addSignal;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  @override
  void onAdd() => _openAdd();

  (String, String) _range() {
    final now = DateTime.now();
    final to = _iso(now);
    final from = switch (_period) {
      _Period.day => _iso(now),
      _Period.week => _iso(now.subtract(const Duration(days: 6))),
      _Period.month => _iso(DateTime(now.year, now.month, 1)),
      _Period.year => _iso(DateTime(now.year, 1, 1)),
    };
    return (from, to);
  }

  Future<(CashReport, List<CashAccount>)> _load() async {
    final (from, to) = _range();
    final report = await widget.api.cashReport(from: from, to: to);
    final accounts = await widget.api.cashAccounts();
    return (report, accounts);
  }

  void _reload() => setState(() => _future = _load());

  Future<void> _openAdd() async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _CashForm(api: widget.api),
    );
    if (saved == true) _reload();
  }

  String _periodLabel(BuildContext context, _Period p) {
    final l = context.l10n;
    return switch (p) {
      _Period.day => l.cashPeriodDay,
      _Period.week => l.cashPeriodWeek,
      _Period.month => l.cashPeriodMonth,
      _Period.year => l.cashPeriodYear,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return RefreshIndicator(
      onRefresh: () async => _reload(),
      child: FutureBuilder<(CashReport, List<CashAccount>)>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text(l.mobileLoadFailed('${snap.error}')));
          final (report, accounts) = snap.data!;
          return ListView(
            padding: const EdgeInsets.only(bottom: 90),
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 8,
                  children: [
                    for (final p in _Period.values)
                      ChoiceChip(
                        label: Text(_periodLabel(context, p)),
                        selected: _period == p,
                        onSelected: (_) {
                          setState(() => _period = p);
                          _reload();
                        },
                      ),
                  ],
                ),
              ),
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(children: [
                  ListTile(
                    title: Text(l.cashTotalInflow),
                    trailing: Text(money(context, report.totalInflow)),
                  ),
                  ListTile(
                    title: Text(l.cashTotalBalance),
                    trailing: Text(money(context, report.totalBalance)),
                  ),
                ]),
              ),
              const Divider(height: 24),
              for (final r in report.rows)
                ListTile(
                  title: Text(r.name),
                  subtitle: Text(
                      '${r.accountType == 'BANK' ? l.cashTypeBank : l.cashTypeCash} · ${l.cashColInflow}: ${money(context, r.inflow)}'),
                  trailing: Text(money(context, r.balance)),
                ),
              const Divider(height: 24),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                child: Text(l.cashAccountsTitle, style: Theme.of(context).textTheme.titleSmall),
              ),
              if (accounts.isEmpty)
                Padding(padding: const EdgeInsets.all(16), child: Text(l.cashEmpty)),
              for (final a in accounts)
                SwitchListTile(
                  title: Text(a.name),
                  subtitle: Text(
                      '${a.accountType == 'BANK' ? l.cashTypeBank : l.cashTypeCash} · ${a.currency} · ${money(context, a.openingBalance)}'),
                  value: a.active,
                  onChanged: (v) async {
                    await widget.api.setCashAccountActive(a, v);
                    _reload();
                  },
                ),
            ],
          );
        },
      ),
    );
  }
}

class _CashForm extends StatefulWidget {
  const _CashForm({required this.api});
  final AccountingApi api;

  @override
  State<_CashForm> createState() => _CashFormState();
}

class _CashFormState extends State<_CashForm> {
  final _name = TextEditingController();
  final _currency = TextEditingController(text: 'USD');
  final _opening = TextEditingController(text: '0');
  String _type = 'CASH';
  DateTime _openingDate = DateTime.now();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _currency.dispose();
    _opening.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l = context.l10n;
    final opening = double.tryParse(_opening.text.trim().replaceAll(',', '.'));
    if (_name.text.trim().isEmpty || opening == null || opening < 0) {
      setState(() => _error = l.cashFieldName);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.api.createCashAccount(
        name: _name.text.trim(),
        accountType: _type,
        currency: _currency.text.trim().isEmpty ? 'USD' : _currency.text.trim().toUpperCase(),
        openingBalance: opening,
        openingBalanceDate: _iso(_openingDate),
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
      title: Text(l.cashAdd),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _name, decoration: InputDecoration(labelText: l.cashFieldName)),
            DropdownButtonFormField<String>(
              initialValue: _type,
              decoration: InputDecoration(labelText: l.cashFieldType),
              items: [
                DropdownMenuItem(value: 'CASH', child: Text(l.cashTypeCash)),
                DropdownMenuItem(value: 'BANK', child: Text(l.cashTypeBank)),
              ],
              onChanged: (v) => setState(() => _type = v ?? 'CASH'),
            ),
            TextField(controller: _currency, maxLength: 3, decoration: InputDecoration(labelText: l.cashFieldCurrency)),
            TextField(
              controller: _opening,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: l.cashFieldOpeningBalance),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.cashFieldOpeningDate),
              subtitle: Text(shortDate(context, _iso(_openingDate))),
              trailing: const Icon(Icons.calendar_today_outlined),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _openingDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (picked != null) setState(() => _openingDate = picked);
              },
            ),
            if (_error != null)
              Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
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
