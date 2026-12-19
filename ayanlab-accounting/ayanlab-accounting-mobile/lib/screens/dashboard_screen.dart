import 'package:flutter/material.dart';

import '../accounting/api_api.dart';
import '../core/i18n/format.dart';
import '../core/i18n/l10n_context.dart';
import '../core/widgets/bar_chart.dart';
import '../models/models.dart';

/// Kontrol Paneli (web ile aynı hesaplar): Alacaklar, haftalık tahsilat, aylık faturalanan/tahsil edilen,
/// Satış vergisi ve eyalet bazında vergi.
class DashboardSection extends StatelessWidget {
  const DashboardSection({super.key, required this.api});
  final AccountingApi api;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return FutureBuilder<List<Invoice>>(
      future: api.invoices(),
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasError) return Center(child: Text(l.mobileLoadFailed('${snap.error}')));
        final s = DashboardStats.from(snap.data!, DateTime.now());

        return ListView(
          padding: const EdgeInsets.all(12),
          children: [
            _Panel(
              title: l.dashboardPanelReceivables,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: _Gauge(value: s.collectedShare, label: l.dashboardGaugeCollected)),
                      Expanded(child: _Gauge(value: s.overdueShare, label: l.dashboardGaugeOverdue)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _Line(label: l.dashboardStatUnpaid, value: money(context, s.unpaid)),
                  _Line(label: l.dashboardStatOverdue, value: money(context, s.overdue)),
                  _Line(label: l.dashboardStatInvoices, value: '${s.issuedCount}'),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _Panel(
              title: l.dashboardPanelCollections,
              subtitle: l.dashboardChartWeekTitle,
              child: BarChart(
                data: [
                  ChartBucket(l.dashboardChartOverdueBucket, [s.overdue]),
                  for (final w in s.weeks)
                    ChartBucket(monthDay(context, w.start), [w.expected]),
                ],
                colors: [Theme.of(context).colorScheme.error],
                legend: [l.dashboardLegendExpected],
                fmt: (v) => money(context, v),
              ),
            ),
            const SizedBox(height: 12),
            _Panel(
              title: l.dashboardPanelMonthly,
              child: BarChart(
                data: [
                  for (final m in s.months) ChartBucket(monthName(context, m.month), [m.invoiced, m.collected]),
                ],
                colors: const [Color(0xFF2F5DA8), Color(0xFF2E7D32)],
                legend: [l.dashboardLegendInvoiced, l.dashboardLegendCollected],
                fmt: (v) => money(context, v),
              ),
            ),
            const SizedBox(height: 12),
            _Panel(
              title: l.dashboardPanelTax,
              child: Column(
                children: [
                  _Line(label: l.dashboardStatTax, value: money(context, s.tax)),
                  const Divider(height: 24),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(l.dashboardPanelTaxStates, style: Theme.of(context).textTheme.titleSmall),
                  ),
                  const SizedBox(height: 8),
                  if (s.byState.isEmpty)
                    Align(alignment: Alignment.centerLeft, child: Text(l.dashboardNoData))
                  else
                    for (final e in s.byState)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            SizedBox(width: 90, child: Text(e.key)),
                            Expanded(
                              child: LinearProgressIndicator(
                                value: s.maxStateTax <= 0 ? 0 : e.value / s.maxStateTax,
                                minHeight: 8,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(money(context, e.value)),
                          ],
                        ),
                      ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class WeekExpected {
  WeekExpected(this.start, this.expected);
  final DateTime start;
  final double expected;
}

class MonthTotals {
  MonthTotals(this.month, this.invoiced, this.collected);
  final DateTime month;
  final double invoiced;
  final double collected;
}

/// Gösterge sayıları; web'deki Dashboard hesaplarıyla aynı tanımlar.
class DashboardStats {
  DashboardStats({
    required this.unpaid,
    required this.overdue,
    required this.tax,
    required this.issuedCount,
    required this.collectedShare,
    required this.overdueShare,
    required this.weeks,
    required this.months,
    required this.byState,
  });

  final double unpaid;
  final double overdue;
  final double tax;
  final int issuedCount;
  final double collectedShare;
  final double overdueShare;
  final List<WeekExpected> weeks;
  final List<MonthTotals> months;
  final List<MapEntry<String, double>> byState;

  double get maxStateTax => byState.isEmpty ? 0 : byState.first.value;

  static String _iso(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  factory DashboardStats.from(List<Invoice> items, DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    final todayIso = _iso(today);
    final billed = items.where((i) => !i.isDraft && i.status != 'VOID').toList();
    final billedTotal = billed.fold<double>(0, (s, i) => s + i.total);
    final collected = billed.fold<double>(0, (s, i) => s + i.amountPaid);
    final open = billed.where((i) => i.isPayable).toList();
    final unpaid = open.fold<double>(0, (s, i) => s + i.balanceDue);
    final overdueInvoices = open.where((i) => i.dueDate != null && i.dueDate!.compareTo(todayIso) < 0);
    final overdue = overdueInvoices.fold<double>(0, (s, i) => s + i.balanceDue);

    // Önümüzdeki 12 hafta: vade tarihine göre beklenen tahsilat.
    final weeks = <WeekExpected>[];
    for (var w = 0; w < 12; w++) {
      final start = today.add(Duration(days: w * 7));
      final end = today.add(Duration(days: (w + 1) * 7));
      final startIso = _iso(start);
      final endIso = _iso(end);
      final sum = open
          .where((i) => i.dueDate != null && i.dueDate!.compareTo(startIso) >= 0 && i.dueDate!.compareTo(endIso) < 0 && i.dueDate!.compareTo(todayIso) >= 0)
          .fold<double>(0, (s, i) => s + i.balanceDue);
      weeks.add(WeekExpected(start, sum));
    }

    // Son 6 ay: düzenlenen (faturalanan) ve tahsil edilen tutarlar.
    final months = <MonthTotals>[];
    for (var k = 5; k >= 0; k--) {
      final m = DateTime(today.year, today.month - k, 1);
      final key = '${m.year}-${m.month.toString().padLeft(2, '0')}';
      final inMonth = billed.where((i) => i.issueDate.startsWith(key));
      months.add(MonthTotals(
        m,
        inMonth.fold<double>(0, (s, i) => s + i.total),
        inMonth.fold<double>(0, (s, i) => s + i.amountPaid),
      ));
    }

    // Eyalet bazında vergi (ship-to).
    final byStateMap = <String, double>{};
    for (final i in billed) {
      final key = i.shipState ?? '—';
      byStateMap[key] = (byStateMap[key] ?? 0) + i.taxTotal;
    }
    final byState = byStateMap.entries.toList()..sort((a, b) => b.value.compareTo(a.value));

    double share(double part, double whole) => whole <= 0 ? 0 : (part / whole).clamp(0.0, 1.0).toDouble();

    return DashboardStats(
      unpaid: unpaid,
      overdue: overdue,
      tax: billed.fold<double>(0, (s, i) => s + i.taxTotal),
      issuedCount: billed.length,
      collectedShare: share(collected, billedTotal),
      overdueShare: share(overdue, unpaid),
      weeks: weeks,
      months: months,
      byState: byState,
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.title, required this.child, this.subtitle});
  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: t.textTheme.titleMedium?.copyWith(color: t.colorScheme.primary)),
            if (subtitle != null) Text(subtitle!, style: t.textTheme.bodySmall),
            const Divider(height: 24),
            child,
          ],
        ),
      ),
    );
  }
}

class _Gauge extends StatelessWidget {
  const _Gauge({required this.value, required this.label});
  final double value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        SizedBox(
          width: 110,
          height: 110,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: value,
                strokeWidth: 10,
                strokeCap: StrokeCap.round,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
              ),
              Text('${(value * 100).round()}%', style: theme.textTheme.titleLarge),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
