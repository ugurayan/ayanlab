import 'package:flutter/material.dart';

import '../accounting/api_api.dart';
import '../core/i18n/format.dart';
import '../core/i18n/l10n_context.dart';
import '../core/l10n/app_localizations.dart';
import '../models/report_models.dart';

String _iso(DateTime d) => '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

enum _Kind { sales, collections, income }

/// Raporlar: satış (vergili/vergisiz), tahsilat (vade yaşlandırma), gelir-gider. Dönem: gün/hafta/ay/yıl.
class ReportsHubSection extends StatefulWidget {
  const ReportsHubSection({super.key, required this.api});
  final AccountingApi api;

  @override
  State<ReportsHubSection> createState() => _ReportsHubSectionState();
}

enum _Period { day, week, month, year }

class _ReportsHubSectionState extends State<ReportsHubSection> {
  _Kind _kind = _Kind.sales;
  _Period _period = _Period.month;
  bool _includeTax = true;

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

  String _periodLabel(AppLocalizations l, _Period p) => switch (p) {
        _Period.day => l.cashPeriodDay,
        _Period.week => l.cashPeriodWeek,
        _Period.month => l.cashPeriodMonth,
        _Period.year => l.cashPeriodYear,
      };

  String _bucketLabel(AppLocalizations l, String key) => switch (key) {
        'UNPLANNED' => l.collectionsBucketUnplanned,
        'CURRENT' => l.collectionsBucketCurrent,
        'DAYS_1_30' => l.collectionsBucketDays130,
        'DAYS_31_60' => l.collectionsBucketDays3160,
        'DAYS_61_90' => l.collectionsBucketDays6190,
        'DAYS_91_120' => l.collectionsBucketDays91120,
        _ => l.collectionsBucketDays120Plus,
      };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (from, to) = _range();
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: SegmentedButton<_Kind>(
            segments: [
              ButtonSegment(value: _Kind.sales, label: Text(l.salesReportTitle)),
              ButtonSegment(value: _Kind.collections, label: Text(l.collectionsTitle)),
              ButtonSegment(value: _Kind.income, label: Text(l.incomeReportTitle)),
            ],
            selected: {_kind},
            onSelectionChanged: (s) => setState(() => _kind = s.first),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Wrap(
            spacing: 8,
            children: [
              for (final p in _Period.values)
                ChoiceChip(
                  label: Text(_periodLabel(l, p)),
                  selected: _period == p,
                  onSelected: (_) => setState(() => _period = p),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        switch (_kind) {
          _Kind.sales => _sales(l, from, to),
          _Kind.collections => _collections(l, from, to),
          _Kind.income => _income(l, from, to),
        },
      ],
    );
  }

  Widget _sales(AppLocalizations l, String from, String to) {
    return FutureBuilder<SalesReport>(
      future: widget.api.salesReport(from: from, to: to),
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator()));
        }
        if (snap.hasError) return Padding(padding: const EdgeInsets.all(16), child: Text(l.mobileLoadFailed('${snap.error}')));
        final r = snap.data!;
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(
                  label: Text(l.salesReportWithTax),
                  selected: _includeTax,
                  onSelected: (_) => setState(() => _includeTax = true),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: Text(l.salesReportWithoutTax),
                  selected: !_includeTax,
                  onSelected: (_) => setState(() => _includeTax = false),
                ),
              ],
            ),
            if (r.rows.isEmpty) Padding(padding: const EdgeInsets.all(16), child: Text(l.salesReportEmpty)),
            for (final row in r.rows)
              ListTile(
                title: Text('${row.number} · ${row.customer}'),
                subtitle: Text('${shortDate(context, row.issueDate)} · ${l.navInvoices}'),
                trailing: Text(money(context, _includeTax ? row.total : row.subtotal)),
              ),
            const Divider(),
            ListTile(
              title: Text(l.salesReportTotal, style: const TextStyle(fontWeight: FontWeight.bold)),
              trailing: Text(money(context, _includeTax ? r.totalAmount : r.totalSubtotal),
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  Widget _collections(AppLocalizations l, String from, String to) {
    return FutureBuilder<CollectionsReport>(
      future: widget.api.collectionsReport(from: from, to: to),
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator()));
        }
        if (snap.hasError) return Padding(padding: const EdgeInsets.all(16), child: Text(l.mobileLoadFailed('${snap.error}')));
        final r = snap.data!;
        return Column(
          children: [
            ListTile(title: Text(l.collectionsUnplanned), trailing: Text(money(context, r.unplanned))),
            ListTile(title: Text(l.collectionsOverdue), trailing: Text(money(context, r.overdue))),
            ListTile(title: Text(l.collectionsCollected), trailing: Text(money(context, r.collected))),
            ListTile(
              title: Text(l.collectionsAvgOverdue),
              trailing: Text('${r.averageOverdueDays} ${l.collectionsDays}'),
            ),
            const Divider(),
            for (final b in r.buckets)
              ListTile(
                title: Text(_bucketLabel(l, b.key)),
                subtitle: Text('${b.count} · ${l.collectionsColCount}'),
                trailing: Text(money(context, b.amount)),
              ),
          ],
        );
      },
    );
  }

  Widget _income(AppLocalizations l, String from, String to) {
    return FutureBuilder<IncomeExpenseReport>(
      future: widget.api.incomeExpenseReport(from: from, to: to),
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator()));
        }
        if (snap.hasError) return Padding(padding: const EdgeInsets.all(16), child: Text(l.mobileLoadFailed('${snap.error}')));
        final r = snap.data!;
        return Column(
          children: [
            ListTile(title: Text(l.incomeReportIncome), trailing: Text(money(context, r.income))),
            ListTile(title: Text(l.incomeReportCollected), trailing: Text(money(context, r.collected))),
            ListTile(
              title: Text(l.incomeReportExpenses),
              trailing: Text(r.expensesAvailable ? money(context, r.expenses) : '—'),
            ),
            if (!r.expensesAvailable)
              Padding(padding: const EdgeInsets.all(16), child: Text(l.incomeReportNoExpenseModule)),
          ],
        );
      },
    );
  }
}
