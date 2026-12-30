import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/format.dart';
import '../core/i18n/l10n_context.dart';
import '../models/finance_models.dart';
import '../models/stock_models.dart';
import 'add_signal.dart';

String _isoDay(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

void _showError(BuildContext context, Object e) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
}

/// Tarih seçici; seçilen gün ISO (YYYY-MM-DD) olarak döner.
Future<String?> _pickDate(BuildContext context, String? current) async {
  final initial = DateTime.tryParse(current ?? '') ?? DateTime.now();
  final picked = await showDatePicker(
    context: context,
    initialDate: initial,
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
  );
  return picked == null ? null : _isoDay(picked);
}

class _DateField extends StatelessWidget {
  const _DateField({required this.label, required this.value, required this.onChanged});
  final String label;
  final String? value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: () async {
          final v = await _pickDate(context, value);
          if (v != null) onChanged(v);
        },
        child: InputDecorator(
          decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
          child: Text(shortDate(context, value)),
        ),
      );
}

/// Alt sayfa formu için ortak kabuk: başlık, alanlar, kaydet/vazgeç.
Future<T?> _sheet<T>(BuildContext context, {required String title, required Widget Function(BuildContext) body}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: Theme.of(ctx).textTheme.titleLarge),
            const SizedBox(height: 12),
            body(ctx),
          ],
        ),
      ),
    ),
  );
}

class _Kpi extends StatelessWidget {
  const _Kpi({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 4),
            Text(value, style: Theme.of(context).textTheme.titleMedium),
          ]),
        ),
      );
}

// ---------- Tedarikçiler ----------

class SuppliersSection extends StatefulWidget {
  const SuppliersSection({super.key, required this.api, required this.addSignal});
  final AccountingApi api;
  final ValueNotifier<int> addSignal;

  @override
  State<SuppliersSection> createState() => _SuppliersSectionState();
}

class _SuppliersSectionState extends State<SuppliersSection> with AddSignalMixin<SuppliersSection> {
  late Future<List<Supplier>> _future = widget.api.suppliers();

  @override
  ValueNotifier<int>? get addSignal => widget.addSignal;

  @override
  void onAdd() => _edit(null);

  void _reload() => setState(() => _future = widget.api.suppliers());

  Future<void> _edit(Supplier? s) async {
    final l = context.l10n;
    final name = TextEditingController(text: s?.name ?? '');
    final company = TextEditingController(text: s?.companyName ?? '');
    final taxId = TextEditingController(text: s?.taxId ?? '');
    final email = TextEditingController(text: s?.email ?? '');
    final phone = TextEditingController(text: s?.phone ?? '');
    final address = TextEditingController(text: s?.addressLine1 ?? '');
    final city = TextEditingController(text: s?.city ?? '');
    final state = TextEditingController(text: s?.stateCode ?? '');
    final zip = TextEditingController(text: s?.postalCode ?? '');
    final routing = TextEditingController(text: s?.routingNumber ?? '');
    final account = TextEditingController(text: s?.accountNumber ?? '');
    final currency = TextEditingController(text: s?.currencyCode ?? 'USD');
    var type = s?.supplierType ?? 'BUSINESS';

    final saved = await _sheet<bool>(context, title: s == null ? l.supNew : l.supEdit, body: (ctx) {
      return StatefulBuilder(builder: (ctx, setSheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(controller: name, decoration: InputDecoration(labelText: l.supName)),
          TextField(controller: company, decoration: InputDecoration(labelText: l.supCompanyName)),
          DropdownButtonFormField<String>(
            initialValue: type,
            decoration: InputDecoration(labelText: l.supType),
            items: [
              DropdownMenuItem(value: 'BUSINESS', child: Text(l.supTypeBusiness)),
              DropdownMenuItem(value: 'INDIVIDUAL', child: Text(l.supTypeIndividual)),
            ],
            onChanged: (v) => setSheet(() => type = v ?? 'BUSINESS'),
          ),
          TextField(controller: taxId, keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: type == 'BUSINESS' ? l.supEin : l.supSsn)),
          TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: InputDecoration(labelText: l.supEmail)),
          TextField(controller: phone, keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: l.supPhone)),
          TextField(controller: address, decoration: InputDecoration(labelText: l.supAddress)),
          TextField(controller: city, decoration: InputDecoration(labelText: l.supCity)),
          Row(children: [
            Expanded(child: TextField(controller: state, maxLength: 2, decoration: InputDecoration(labelText: l.supState))),
            const SizedBox(width: 8),
            Expanded(child: TextField(controller: zip, decoration: InputDecoration(labelText: l.supZip))),
          ]),
          TextField(controller: routing, keyboardType: TextInputType.number, maxLength: 9,
              decoration: InputDecoration(labelText: l.supRouting)),
          TextField(controller: account, decoration: InputDecoration(labelText: l.supAccount)),
          TextField(controller: currency, maxLength: 3, decoration: InputDecoration(labelText: l.supCurrency)),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l.commonSave),
          ),
        ],
      ));
    });

    if (saved == true) {
      try {
        await widget.api.saveSupplier(
          Supplier(
            id: s?.id ?? 0,
            name: name.text.trim(),
            companyName: company.text.trim(),
            supplierType: type,
            taxId: taxId.text,
            email: email.text.trim(),
            phone: phone.text.trim(),
            addressLine1: address.text.trim(),
            city: city.text.trim(),
            stateCode: state.text.trim().toUpperCase(),
            postalCode: zip.text.trim(),
            routingNumber: routing.text.trim(),
            accountNumber: account.text.trim(),
            currencyCode: currency.text.trim().toUpperCase(),
          ),
          id: s?.id,
        );
        _reload();
      } catch (e) {
        if (mounted) _showError(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return FutureBuilder<List<Supplier>>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
        if (snap.hasError) return Center(child: Text(snap.error.toString()));
        final rows = snap.data ?? const <Supplier>[];
        if (rows.isEmpty) return Center(child: Text(l.supEmpty));
        return RefreshIndicator(
          onRefresh: () async => _reload(),
          child: ListView.separated(
            itemCount: rows.length,
            separatorBuilder: (ctx, idx) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final s = rows[i];
              final type = s.supplierType == 'BUSINESS' ? l.supTypeBusiness : l.supTypeIndividual;
              return ListTile(
                title: Text(s.name),
                subtitle: Text([type, s.phone, s.city].where((x) => x.isNotEmpty).join(' · ')),
                trailing: Text(s.currencyCode),
                onTap: () => _edit(s),
              );
            },
          ),
        );
      },
    );
  }
}

// ---------- Çalışanlar ----------

class EmployeesSection extends StatefulWidget {
  const EmployeesSection({super.key, required this.api, required this.addSignal});
  final AccountingApi api;
  final ValueNotifier<int> addSignal;

  @override
  State<EmployeesSection> createState() => _EmployeesSectionState();
}

class _EmployeesSectionState extends State<EmployeesSection> with AddSignalMixin<EmployeesSection> {
  late Future<List<Employee>> _future = widget.api.employees();

  @override
  ValueNotifier<int>? get addSignal => widget.addSignal;

  @override
  void onAdd() => _edit(null);

  void _reload() => setState(() => _future = widget.api.employees());

  Future<void> _edit(Employee? e) async {
    final l = context.l10n;
    final name = TextEditingController(text: e?.fullName ?? '');
    final email = TextEditingController(text: e?.email ?? '');
    final ssn = TextEditingController();
    final category = TextEditingController(text: e?.category ?? '');
    final routing = TextEditingController();
    final account = TextEditingController();

    final saved = await _sheet<bool>(context, title: e == null ? l.empNew : l.empEdit, body: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(controller: name, decoration: InputDecoration(labelText: l.empFullName)),
        TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: InputDecoration(labelText: l.empEmail)),
        TextField(controller: ssn, keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l.empSsn, helperText: e == null ? l.empSsnHint : (e.ssnMasked.isEmpty ? l.empSsnHint : e.ssnMasked))),
        TextField(controller: category, decoration: InputDecoration(labelText: l.empCategory)),
        TextField(controller: routing, keyboardType: TextInputType.number, maxLength: 9, decoration: InputDecoration(labelText: l.empRouting)),
        TextField(controller: account, decoration: InputDecoration(labelText: l.empAccount)),
        const SizedBox(height: 12),
        FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l.commonSave)),
      ],
    ));

    if (saved == true) {
      try {
        await widget.api.saveEmployee(
          id: e?.id,
          fullName: name.text.trim(),
          email: email.text.trim(),
          ssn: ssn.text,
          routingNumber: routing.text.trim(),
          accountNumber: account.text.trim(),
          category: category.text.trim(),
        );
        _reload();
      } catch (err) {
        if (mounted) _showError(context, err);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return FutureBuilder<List<Employee>>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
        if (snap.hasError) return Center(child: Text(snap.error.toString()));
        final rows = snap.data ?? const <Employee>[];
        if (rows.isEmpty) return Center(child: Text(l.empEmpty));
        return RefreshIndicator(
          onRefresh: () async => _reload(),
          child: ListView.separated(
            itemCount: rows.length,
            separatorBuilder: (ctx, idx) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final e = rows[i];
              return ListTile(
                title: Text(e.fullName),
                subtitle: Text([e.category, e.ssnMasked].where((x) => x.isNotEmpty).join(' · ')),
                onTap: () => _edit(e),
              );
            },
          ),
        );
      },
    );
  }
}

// ---------- Giderler ----------

class ExpensesSection extends StatefulWidget {
  const ExpensesSection({super.key, required this.api, required this.addSignal});
  final AccountingApi api;
  final ValueNotifier<int> addSignal;

  @override
  State<ExpensesSection> createState() => _ExpensesSectionState();
}

class _ExpensesSectionState extends State<ExpensesSection> with AddSignalMixin<ExpensesSection> {
  String _filter = '';
  late Future<List<Expense>> _future = widget.api.expenses();

  @override
  ValueNotifier<int>? get addSignal => widget.addSignal;

  @override
  void onAdd() => _create();

  void _reload() => setState(() => _future = widget.api.expenses(status: _filter.isEmpty ? null : _filter));

  String _statusLabel(BuildContext context, ExpenseStatus s) {
    final l = context.l10n;
    return switch (s) {
      ExpenseStatus.unpaid => l.expStatusUnpaid,
      ExpenseStatus.paid => l.expStatusPaid,
      ExpenseStatus.employeePaid => l.expStatusEmployeePaid,
    };
  }

  Future<void> _create() async {
    final l = context.l10n;
    final title = TextEditingController();
    final total = TextEditingController();
    final rate = TextEditingController(text: '0');
    final category = TextEditingController();
    var expenseDate = _isoDay(DateTime.now());
    String? dueDate;
    var status = 'UNPAID';
    int? supplierId;
    int? accountId;
    final suppliers = await widget.api.suppliers();
    final accounts = await widget.api.cashAccounts();
    if (!mounted) return;

    final saved = await _sheet<bool>(context, title: l.expNew, body: (ctx) => StatefulBuilder(builder: (ctx, setSheet) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(controller: title, decoration: InputDecoration(labelText: l.expTitleField)),
        DropdownButtonFormField<int?>(
          initialValue: supplierId,
          decoration: InputDecoration(labelText: l.expSupplier),
          items: [
            const DropdownMenuItem<int?>(value: null, child: Text('—')),
            for (final s in suppliers) DropdownMenuItem<int?>(value: s.id, child: Text(s.name)),
          ],
          onChanged: (v) => setSheet(() => supplierId = v),
        ),
        TextField(controller: category, decoration: InputDecoration(labelText: l.expCategory)),
        TextField(controller: total, keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l.expTotalWithTax)),
        TextField(controller: rate, keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l.expTaxRate)),
        _DateField(label: l.expDate, value: expenseDate, onChanged: (v) => setSheet(() => expenseDate = v)),
        _DateField(label: l.expDueDate, value: dueDate, onChanged: (v) => setSheet(() => dueDate = v)),
        DropdownButtonFormField<String>(
          initialValue: status,
          decoration: InputDecoration(labelText: l.expPaymentStatus),
          items: [
            DropdownMenuItem(value: 'UNPAID', child: Text(l.expStatusUnpaid)),
            DropdownMenuItem(value: 'PAID', child: Text(l.expStatusPaid)),
            DropdownMenuItem(value: 'EMPLOYEE_PAID', child: Text(l.expStatusEmployeePaid)),
          ],
          onChanged: (v) => setSheet(() => status = v ?? 'UNPAID'),
        ),
        if (status == 'PAID')
          DropdownButtonFormField<int?>(
            initialValue: accountId,
            decoration: InputDecoration(labelText: l.expPayAccount),
            items: [
              const DropdownMenuItem<int?>(value: null, child: Text('—')),
              for (final a in accounts) DropdownMenuItem<int?>(value: a.id, child: Text(a.name)),
            ],
            onChanged: (v) => setSheet(() => accountId = v),
          ),
        const SizedBox(height: 12),
        FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l.commonSave)),
      ],
    )));

    if (saved == true) {
      try {
        await widget.api.createExpense(
          title: title.text.trim(),
          supplierId: supplierId,
          category: category.text.trim(),
          expenseDate: expenseDate,
          dueDate: dueDate,
          taxRatePercent: double.tryParse(rate.text) ?? 0,
          totalIncludingTax: double.tryParse(total.text) ?? 0,
          paymentStatus: status,
          payAccountId: accountId,
        );
        _reload();
      } catch (e) {
        if (mounted) _showError(context, e);
      }
    }
  }

  Future<void> _detail(Expense x) async {
    final l = context.l10n;
    final fresh = await widget.api.expense(x.id);
    if (!mounted) return;
    await _sheet<void>(context, title: fresh.title, body: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('${fresh.number} · ${_statusLabel(ctx, fresh.status)}'),
        const SizedBox(height: 8),
        Text('${l.expSubtotal}: ${money(ctx, fresh.subtotal)}'),
        Text('${l.expTax}: ${money(ctx, fresh.taxAmount)}'),
        Text('${l.expTotal}: ${money(ctx, fresh.total)}'),
        Text('${l.expOpen}: ${money(ctx, fresh.amountDue)}'),
        const SizedBox(height: 12),
        Text(l.expPayments, style: Theme.of(ctx).textTheme.titleSmall),
        if (fresh.payments.isEmpty) Text(l.expNoPayments),
        for (final p in fresh.payments)
          Text('${shortDate(ctx, p.paidOn)} · ${money(ctx, p.amount)} · ${p.method}'),
        if (fresh.amountDue > 0 && fresh.status != ExpenseStatus.paid) ...[
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _pay(fresh);
            },
            child: Text(l.expRecordPayment),
          ),
        ],
      ],
    ));
  }

  Future<void> _pay(Expense x) async {
    final l = context.l10n;
    final amount = TextEditingController(text: x.amountDue.toStringAsFixed(2));
    var paidOn = _isoDay(DateTime.now());
    var method = 'CHECK';
    int? accountId;
    final accounts = await widget.api.cashAccounts();
    if (!mounted) return;
    final saved = await _sheet<bool>(context, title: l.expRecordPayment, body: (ctx) => StatefulBuilder(builder: (ctx, setSheet) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(controller: amount, keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l.expPayAmount)),
        _DateField(label: l.expPayDate, value: paidOn, onChanged: (v) => setSheet(() => paidOn = v)),
        DropdownButtonFormField<String>(
          initialValue: method,
          decoration: InputDecoration(labelText: l.expPayMethod),
          items: [
            for (final m in ['CHECK', 'ACH', 'CARD', 'CASH', 'WIRE', 'OTHER']) DropdownMenuItem(value: m, child: Text(m)),
          ],
          onChanged: (v) => setSheet(() => method = v ?? 'CHECK'),
        ),
        DropdownButtonFormField<int?>(
          initialValue: accountId,
          decoration: InputDecoration(labelText: l.expPayAccount),
          items: [
            const DropdownMenuItem<int?>(value: null, child: Text('—')),
            for (final a in accounts) DropdownMenuItem<int?>(value: a.id, child: Text(a.name)),
          ],
          onChanged: (v) => setSheet(() => accountId = v),
        ),
        const SizedBox(height: 12),
        FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l.expRecordPayment)),
      ],
    )));
    if (saved == true) {
      try {
        await widget.api.payExpense(x.id,
            amount: double.tryParse(amount.text) ?? 0, paidOn: paidOn, method: method, accountId: accountId);
        _reload();
      } catch (e) {
        if (mounted) _showError(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(children: [
            for (final (value, label) in [('', l.expFilterAll), ('UNPAID', l.expStatusUnpaid), ('PAID', l.expStatusPaid), ('EMPLOYEE_PAID', l.expStatusEmployeePaid)])
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(label),
                  selected: _filter == value,
                  onSelected: (_) => setState(() {
                    _filter = value;
                    _future = widget.api.expenses(status: value.isEmpty ? null : value);
                  }),
                ),
              ),
          ]),
        ),
        Expanded(
          child: FutureBuilder<List<Expense>>(
            future: _future,
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
              if (snap.hasError) return Center(child: Text(snap.error.toString()));
              final rows = snap.data ?? const <Expense>[];
              if (rows.isEmpty) return Center(child: Text(l.expEmpty));
              return RefreshIndicator(
                onRefresh: () async => _reload(),
                child: ListView.separated(
                  itemCount: rows.length,
                  separatorBuilder: (ctx, idx) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final x = rows[i];
                    return ListTile(
                      title: Text(x.title),
                      subtitle: Text('${x.number} · ${shortDate(context, x.expenseDate)} · ${_statusLabel(context, x.status)}'),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(money(context, x.total)),
                          if (x.amountDue > 0) Text('${l.expOpen}: ${money(context, x.amountDue)}',
                              style: Theme.of(context).textTheme.bodySmall),
                        ],
                      ),
                      onTap: () => _detail(x),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ---------- Çekler ----------

class ChecksSection extends StatefulWidget {
  const ChecksSection({super.key, required this.api, required this.addSignal});
  final AccountingApi api;
  final ValueNotifier<int> addSignal;

  @override
  State<ChecksSection> createState() => _ChecksSectionState();
}

class _ChecksSectionState extends State<ChecksSection> with AddSignalMixin<ChecksSection> {
  String _direction = 'RECEIVED';
  late Future<List<CheckItem>> _future = widget.api.checks(direction: _direction);

  @override
  ValueNotifier<int>? get addSignal => widget.addSignal;

  @override
  void onAdd() => _create();

  void _reload() => setState(() => _future = widget.api.checks(direction: _direction));

  Future<void> _create() async {
    final l = context.l10n;
    final number = TextEditingController();
    final bank = TextEditingController();
    final party = TextEditingController();
    final amount = TextEditingController();
    var dueDate = _isoDay(DateTime.now());
    if (!mounted) return;
    final saved = await _sheet<bool>(context, title: l.chkAdd, body: (ctx) => StatefulBuilder(builder: (ctx, setSheet) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(controller: number, decoration: InputDecoration(labelText: l.chkNumber)),
        TextField(controller: bank, decoration: InputDecoration(labelText: l.chkBank)),
        TextField(controller: party, decoration: InputDecoration(labelText: _direction == 'RECEIVED' ? l.chkFrom : l.chkTo)),
        TextField(controller: amount, keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l.chkAmount)),
        _DateField(label: l.chkDueDate, value: dueDate, onChanged: (v) => setSheet(() => dueDate = v)),
        const SizedBox(height: 12),
        FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l.commonSave)),
      ],
    )));
    if (saved == true) {
      try {
        await widget.api.createCheck(
          direction: _direction,
          checkNumber: number.text.trim(),
          bankName: bank.text.trim(),
          partyName: party.text.trim(),
          amount: double.tryParse(amount.text) ?? 0,
          dueDate: dueDate,
        );
        _reload();
      } catch (e) {
        if (mounted) _showError(context, e);
      }
    }
  }

  Future<void> _settle(CheckItem c, String status) async {
    final l = context.l10n;
    int? accountId = c.accountId;
    if (status == 'CLEARED') {
      final accounts = await widget.api.cashAccounts();
      if (!mounted) return;
      accountId = await showDialog<int>(
        context: context,
        builder: (ctx) => SimpleDialog(
          title: Text(l.chkChooseAccount),
          children: [
            for (final a in accounts)
              SimpleDialogOption(onPressed: () => Navigator.of(ctx).pop(a.id), child: Text(a.name)),
          ],
        ),
      );
      if (accountId == null) return;
    }
    try {
      await widget.api.settleCheck(c.id, status: status, clearedOn: _isoDay(DateTime.now()), accountId: accountId);
      _reload();
    } catch (e) {
      if (mounted) _showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    String statusLabel(String s) => switch (s) {
          'CLEARED' => l.chkStatusCleared,
          'BOUNCED' => l.chkStatusBounced,
          _ => l.chkStatusPending,
        };
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: SegmentedButton<String>(
            segments: [
              ButtonSegment(value: 'RECEIVED', label: Text(l.chkDirReceived)),
              ButtonSegment(value: 'ISSUED', label: Text(l.chkDirIssued)),
            ],
            selected: {_direction},
            onSelectionChanged: (s) => setState(() {
              _direction = s.first;
              _future = widget.api.checks(direction: _direction);
            }),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<CheckItem>>(
            future: _future,
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
              if (snap.hasError) return Center(child: Text(snap.error.toString()));
              final rows = snap.data ?? const <CheckItem>[];
              if (rows.isEmpty) return Center(child: Text(l.chkEmpty));
              return RefreshIndicator(
                onRefresh: () async => _reload(),
                child: ListView.separated(
                  itemCount: rows.length,
                  separatorBuilder: (ctx, idx) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final c = rows[i];
                    return ListTile(
                      title: Text('${c.checkNumber} · ${c.partyName.isEmpty ? '—' : c.partyName}'),
                      subtitle: Text('${shortDate(context, c.dueDate)} · ${statusLabel(c.status)}'),
                      trailing: c.isPending
                          ? PopupMenuButton<String>(
                              onSelected: (v) => _settle(c, v),
                              itemBuilder: (_) => [
                                PopupMenuItem(value: 'CLEARED', child: Text(l.chkClear)),
                                PopupMenuItem(value: 'BOUNCED', child: Text(l.chkBounce)),
                              ],
                            )
                          : Text(money(context, c.amount)),
                      leading: c.isPending ? null : Text(money(context, c.amount)),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ---------- Kasa ve banka raporu ----------

class CashBankReportSection extends StatefulWidget {
  const CashBankReportSection({super.key, required this.api});
  final AccountingApi api;

  @override
  State<CashBankReportSection> createState() => _CashBankReportSectionState();
}

class _CashBankReportSectionState extends State<CashBankReportSection> {
  late String _from = _isoDay(DateTime(DateTime.now().year, DateTime.now().month, 1));
  late String _to = _isoDay(DateTime.now());
  late Future<CashBankReport> _future = _load();

  Future<CashBankReport> _load() => widget.api.cashBankReport(from: _from, to: _to);

  void _reload() => setState(() => _future = _load());

  Future<void> _movement() async {
    final l = context.l10n;
    final accounts = await widget.api.cashAccounts();
    if (!mounted || accounts.isEmpty) return;
    var accountId = accounts.first.id;
    var direction = 'IN';
    var txnDate = _isoDay(DateTime.now());
    final amount = TextEditingController();
    final description = TextEditingController();
    final saved = await _sheet<bool>(context, title: l.cashAddMovement, body: (ctx) => StatefulBuilder(builder: (ctx, setSheet) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<int>(
          initialValue: accountId,
          decoration: InputDecoration(labelText: l.cashAccount),
          items: [for (final a in accounts) DropdownMenuItem(value: a.id, child: Text(a.name))],
          onChanged: (v) => setSheet(() => accountId = v ?? accountId),
        ),
        SegmentedButton<String>(
          segments: [
            ButtonSegment(value: 'IN', label: Text(l.cashDirIn)),
            ButtonSegment(value: 'OUT', label: Text(l.cashDirOut)),
          ],
          selected: {direction},
          onSelectionChanged: (s) => setSheet(() => direction = s.first),
        ),
        TextField(controller: amount, keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l.cashAmount)),
        _DateField(label: l.cashDate, value: txnDate, onChanged: (v) => setSheet(() => txnDate = v)),
        TextField(controller: description, decoration: InputDecoration(labelText: l.cashDescription)),
        const SizedBox(height: 12),
        FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l.commonSave)),
      ],
    )));
    if (saved == true) {
      try {
        await widget.api.addCashTransaction(accountId,
            direction: direction, amount: double.tryParse(amount.text) ?? 0, txnDate: txnDate, description: description.text.trim());
        _reload();
      } catch (e) {
        if (mounted) _showError(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return FutureBuilder<CashBankReport>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
        if (snap.hasError) return Center(child: Text(snap.error.toString()));
        final r = snap.data!;
        return RefreshIndicator(
          onRefresh: () async => _reload(),
          child: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              Row(children: [
                Expanded(child: _DateField(label: l.reportsFrom, value: _from, onChanged: (v) { _from = v; _reload(); })),
                const SizedBox(width: 8),
                Expanded(child: _DateField(label: l.reportsTo, value: _to, onChanged: (v) { _to = v; _reload(); })),
              ]),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 2.4,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                children: [
                  _Kpi(label: l.rptInflow, value: money(context, r.totalInflow)),
                  _Kpi(label: l.rptOutflow, value: money(context, r.totalOutflow)),
                  _Kpi(label: l.rptNet, value: money(context, r.netFlow)),
                  _Kpi(label: l.cashTotalBalance, value: money(context, r.totalBalance)),
                ],
              ),
              const SizedBox(height: 12),
              for (final row in r.rows)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(row.name),
                  subtitle: Text('${row.accountType == 'BANK' ? l.cashTypeBank : l.cashTypeCash} · ${l.rptInflow} ${money(context, row.inflow)} · ${l.rptOutflow} ${money(context, row.outflow)}'),
                  trailing: Text(money(context, row.balance)),
                ),
              const SizedBox(height: 12),
              OutlinedButton.icon(onPressed: _movement, icon: const Icon(Icons.add), label: Text(l.cashAddMovement)),
            ],
          ),
        );
      },
    );
  }
}

// ---------- Nakit akışı tahmini ----------

class CashFlowSection extends StatefulWidget {
  const CashFlowSection({super.key, required this.api});
  final AccountingApi api;

  @override
  State<CashFlowSection> createState() => _CashFlowSectionState();
}

class _CashFlowSectionState extends State<CashFlowSection> {
  String _mode = 'WEEKS';
  late Future<CashFlowReport> _future = widget.api.cashFlow(mode: _mode);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return FutureBuilder<CashFlowReport>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
        if (snap.hasError) return Center(child: Text(snap.error.toString()));
        final r = snap.data!;
        return ListView(
          padding: const EdgeInsets.all(12),
          children: [
            SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'WEEKS', label: Text(l.rptTwelveWeeks)),
                ButtonSegment(value: 'MONTHS', label: Text(l.rptTwelveMonths)),
              ],
              selected: {_mode},
              onSelectionChanged: (s) => setState(() {
                _mode = s.first;
                _future = widget.api.cashFlow(mode: _mode);
              }),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 2.4,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: [
                _Kpi(label: l.rptTodayBalance, value: money(context, r.todayBalance)),
                _Kpi(label: l.rptOverdueReceipts, value: money(context, r.overdueReceipts)),
                _Kpi(label: l.rptOverduePayments, value: money(context, r.overduePayments)),
              ],
            ),
            const SizedBox(height: 12),
            for (final b in r.buckets)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(b.label),
                subtitle: Text('${l.rptReceipts} ${money(context, b.receipts)} · ${l.rptPayments} ${money(context, b.payments)}'),
                trailing: Text(money(context, b.closing), style: TextStyle(color: b.closing < 0 ? Theme.of(context).colorScheme.error : null)),
              ),
          ],
        );
      },
    );
  }
}

// ---------- Stok sayımı ----------

class StockCountSection extends StatefulWidget {
  const StockCountSection({super.key, required this.api});
  final AccountingApi api;

  @override
  State<StockCountSection> createState() => _StockCountSectionState();
}

class _StockCountSectionState extends State<StockCountSection> {
  List<Warehouse> _warehouses = const [];
  int? _warehouseId;
  List<StockCountRow> _rows = const [];
  final Map<int, TextEditingController> _counted = {};
  final _note = TextEditingController();
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void dispose() {
    for (final c in _counted.values) {
      c.dispose();
    }
    _note.dispose();
    super.dispose();
  }

  Future<void> _init() async {
    try {
      final w = await widget.api.warehouses();
      if (!mounted) return;
      final defaults = w.where((x) => x.defaultWarehouse);
      final def = defaults.isNotEmpty ? defaults.first : (w.isEmpty ? null : w.first);
      setState(() {
        _warehouses = w;
        _warehouseId = def?.id;
      });
      if (_warehouseId != null) await _loadGrid();
    } catch (e) {
      if (mounted) _showError(context, e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _loadGrid() async {
    final id = _warehouseId;
    if (id == null) return;
    final rows = await widget.api.stockCountGrid(id);
    if (!mounted) return;
    for (final c in _counted.values) {
      c.dispose();
    }
    _counted.clear();
    for (final r in rows) {
      _counted[r.productId] = TextEditingController(text: _qty(r.systemQuantity));
    }
    setState(() => _rows = rows);
  }

  String _qty(double v) => v == v.roundToDouble() ? v.toInt().toString() : v.toString();

  Future<void> _save() async {
    final l = context.l10n;
    final id = _warehouseId;
    if (id == null) return;
    try {
      final lines = [
        for (final r in _rows)
          {'productId': r.productId, 'countedQuantity': double.tryParse(_counted[r.productId]?.text ?? '') ?? r.systemQuantity},
      ];
      final res = await widget.api.applyStockCount(warehouseId: id, note: _note.text.trim(), lines: lines);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(l.scSaved('${res['adjustedLines']}', '${res['netChange']}')),
      ));
      _note.clear();
      await _loadGrid();
    } catch (e) {
      if (mounted) _showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_loading) return const Center(child: CircularProgressIndicator());
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: DropdownButtonFormField<int>(
            initialValue: _warehouseId,
            decoration: InputDecoration(labelText: l.scWarehouse),
            items: [for (final w in _warehouses) DropdownMenuItem(value: w.id, child: Text(w.displayName.isEmpty ? w.name : w.displayName))],
            onChanged: (v) async {
              setState(() => _warehouseId = v);
              await _loadGrid();
            },
          ),
        ),
        Expanded(
          child: _rows.isEmpty
              ? Center(child: Text(l.scEmpty))
              : ListView.separated(
                  itemCount: _rows.length,
                  separatorBuilder: (ctx, idx) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final r = _rows[i];
                    final ctrl = _counted[r.productId]!;
                    return ListTile(
                      title: Text(r.name),
                      subtitle: Text('${l.scSystem}: ${_qty(r.systemQuantity)}${r.sku.isEmpty ? '' : ' · ${r.sku}'}'),
                      trailing: SizedBox(
                        width: 96,
                        child: TextField(
                          controller: ctrl,
                          textAlign: TextAlign.end,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: InputDecoration(labelText: l.scCounted, isDense: true),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                    );
                  },
                ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Expanded(child: TextField(controller: _note, decoration: InputDecoration(labelText: l.scNote))),
            const SizedBox(width: 8),
            FilledButton(onPressed: _rows.isEmpty ? null : _save, child: Text(l.scSave)),
          ]),
        ),
      ],
    );
  }
}
