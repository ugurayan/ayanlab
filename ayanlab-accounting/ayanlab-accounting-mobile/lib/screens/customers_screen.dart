import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/l10n_context.dart';
import '../models/models.dart';
import 'add_signal.dart';
import 'customer_panel.dart';

/// Müşteriler bölümü: liste + sağdan açılan "müşteri bilgileri ekle" paneli.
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
    final saved = await showCustomerPanel(context, api: widget.api);
    if (saved != null) _reload();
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
              final company = c.companyName != null && c.companyName != c.name ? c.companyName! : null;
              return ListTile(
                title: Text(c.name),
                subtitle: Text([
                  ?company,
                  ?c.taxId,
                  c.shipState ?? l.commonNone,
                ].join('  ·  ')),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(c.currencyCode),
                    Text(c.exemptionCertificate != null ? l.commonOnFile : '', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
