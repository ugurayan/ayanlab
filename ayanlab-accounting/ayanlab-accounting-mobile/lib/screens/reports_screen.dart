import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/format.dart';
import '../core/i18n/l10n_context.dart';
import '../models/models.dart';

/// Satış vergisi raporu: tarih aralığı + eyalet kırılımı.
class ReportsSection extends StatefulWidget {
  const ReportsSection({super.key, required this.api});
  final AccountingApi api;

  @override
  State<ReportsSection> createState() => _ReportsSectionState();
}

class _ReportsSectionState extends State<ReportsSection> {
  final _from = TextEditingController(text: _iso(DateTime(DateTime.now().year, DateTime.now().month, 1)));
  final _to = TextEditingController(text: _iso(DateTime.now()));
  Future<List<SalesTaxRow>>? _future;

  static String _iso(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  @override
  void initState() {
    super.initState();
    _run();
  }

  @override
  void dispose() {
    _from.dispose();
    _to.dispose();
    super.dispose();
  }

  void _run() {
    setState(() {
      _future = widget.api.salesTaxReport(from: _from.text.trim(), to: _to.text.trim());
    });
  }

  Future<void> _pick(TextEditingController c) async {
    final initial = DateTime.tryParse(c.text) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      c.text = _iso(picked);
      _run();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _from,
                  readOnly: true,
                  onTap: () => _pick(_from),
                  decoration: InputDecoration(labelText: l.reportsFrom, suffixIcon: const Icon(Icons.calendar_today)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _to,
                  readOnly: true,
                  onTap: () => _pick(_to),
                  decoration: InputDecoration(labelText: l.reportsTo, suffixIcon: const Icon(Icons.calendar_today)),
                ),
              ),
              const SizedBox(width: 12),
              FilledButton(onPressed: _run, child: Text(l.reportsRun)),
            ],
          ),
        ),
        Expanded(
          child: FutureBuilder<List<SalesTaxRow>>(
            future: _future,
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snap.hasError) return Center(child: Text(l.mobileLoadFailed('${snap.error}')));
              final rows = snap.data ?? const <SalesTaxRow>[];
              if (rows.isEmpty) return Center(child: Text(l.reportsEmpty));
              return ListView.separated(
                itemCount: rows.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, i) {
                  final r = rows[i];
                  return ListTile(
                    title: Text('${r.state}  ·  ${l.reportsColInvoices}: ${r.invoiceCount}'),
                    subtitle: Text(
                      '${l.reportsColSales}: ${money(context, r.salesSubtotal)}\n'
                      '${l.reportsColStateTax}: ${money(context, r.stateTax)}  ·  '
                      '${l.reportsColLocalTax}: ${money(context, r.localTax)}',
                    ),
                    isThreeLine: true,
                    trailing: Text(money(context, r.taxTotal), style: Theme.of(context).textTheme.titleMedium),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
