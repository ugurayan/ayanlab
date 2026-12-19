import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/format.dart';
import '../core/i18n/l10n_context.dart';
import '../core/i18n/locale_notifier.dart';
import '../models/models.dart';
import 'add_signal.dart';
import 'invoice_form_screen.dart';

/// Faturalar bölümü (kabuğun gövdesi).
class InvoicesSection extends StatefulWidget {
  const InvoicesSection({super.key, required this.api, required this.locale, required this.addSignal});
  final AccountingApi api;
  final LocaleNotifier locale;
  final ValueNotifier<int> addSignal;

  @override
  State<InvoicesSection> createState() => _InvoicesSectionState();
}

class _InvoicesSectionState extends State<InvoicesSection> with AddSignalMixin<InvoicesSection> {
  late Future<List<Invoice>> _future;

  @override
  ValueNotifier<int>? get addSignal => widget.addSignal;

  @override
  void initState() {
    super.initState();
    _future = widget.api.invoices();
  }

  @override
  void onAdd() => _openNew();

  void _reload() => setState(() => _future = widget.api.invoices());

  Future<void> _openNew() async {
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => InvoiceFormScreen(api: widget.api, locale: widget.locale)),
    );
    if (created == true) _reload();
  }

  Future<void> _pay(Invoice inv) async {
    final messenger = ScaffoldMessenger.of(context);
    final text = context.l10n;
    final amount = await showDialog<double>(
      context: context,
      builder: (_) => _PaymentDialog(initial: inv.balanceDue),
    );
    if (amount == null || !mounted) return;
    final amountLabel = money(context, amount);
    try {
      await widget.api.pay(inv.id,
          amount: amount, paidOn: DateTime.now().toIso8601String().substring(0, 10), method: 'ACH');
      messenger.showSnackBar(SnackBar(content: Text(text.mobilePaymentRecorded(amountLabel, inv.number))));
      _reload();
    } on ApiException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  Future<void> _send(Invoice inv) async {
    await widget.api.send(inv.id);
    _reload();
  }

  String _statusLabel(BuildContext context, String status) {
    final l = context.l10n;
    return switch (status) {
      'DRAFT' => l.statusDraft,
      'SENT' => l.statusSent,
      'PARTIALLY_PAID' => l.statusPartiallyPaid,
      'PAID' => l.statusPaid,
      'VOID' => l.statusVoid,
      _ => status,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return RefreshIndicator(
      onRefresh: () async => _reload(),
      child: FutureBuilder<List<Invoice>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return ListView(children: [Padding(
              padding: const EdgeInsets.all(24),
              child: Text(l.mobileLoadFailed('${snap.error}')),
            )]);
          }
          final items = snap.data!;
          if (items.isEmpty) {
            return ListView(children: [Padding(
              padding: const EdgeInsets.all(24),
              child: Text(l.invoicesEmpty),
            )]);
          }
          return ListView.separated(
            padding: const EdgeInsets.only(bottom: 90),
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final inv = items[i];
              return ListTile(
                title: Text('${inv.number}  ·  ${money(context, inv.total)}'),
                subtitle: Text(l.mobileInvoiceSubtitle(
                  shortDate(context, inv.issueDate),
                  inv.shipState ?? l.commonNone,
                  money(context, inv.taxTotal),
                )),
                trailing: Text(_statusLabel(context, inv.status)),
                onTap: () {
                  if (inv.isDraft) {
                    _send(inv);
                  } else if (inv.isPayable) {
                    _pay(inv);
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}

/// Ödeme tutarı (varsayılan: kalan bakiye, kısmi ödeme için değiştirilebilir).
class _PaymentDialog extends StatefulWidget {
  const _PaymentDialog({required this.initial});
  final double initial;

  @override
  State<_PaymentDialog> createState() => _PaymentDialogState();
}

class _PaymentDialogState extends State<_PaymentDialog> {
  late final TextEditingController _amount =
      TextEditingController(text: widget.initial.toStringAsFixed(2));
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _submit() {
    final v = double.tryParse(_amount.text.trim().replaceAll(',', '.'));
    if (v == null || v <= 0) {
      setState(() => _error = _amount.text);
      return;
    }
    Navigator.of(context).pop(v);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.invoicesRecordPayment),
      content: TextField(
        controller: _amount,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: l.invoicesPaymentAmountPrompt,
          errorText: _error == null ? null : l.commonUnexpectedError,
        ),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l.commonCancel)),
        FilledButton(onPressed: _submit, child: Text(l.invoicesRecordPayment)),
      ],
    );
  }
}
