import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../api/accounting_api.dart';
import '../core/i18n/l10n_context.dart';
import '../core/us_standards.dart';
import '../models/models.dart';

/// Sağdan açılan "Müşteri bilgileri ekle" paneli. Kaydedilen müşteriyi döner; vazgeçilirse null.
Future<Customer?> showCustomerPanel(BuildContext context, {required AccountingApi api, String initialName = ''}) {
  final rtl = Directionality.of(context) == TextDirection.rtl;
  final width = math.min(520.0, MediaQuery.sizeOf(context).width);
  return showGeneralDialog<Customer>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black38,
    transitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (ctx, _, _) => Align(
      alignment: AlignmentDirectional.centerEnd,
      child: SizedBox(
        width: width,
        height: double.infinity,
        child: Material(
          elevation: 8,
          child: CustomerPanel(api: api, initialName: initialName),
        ),
      ),
    ),
    transitionBuilder: (ctx, anim, _, child) => SlideTransition(
      position: Tween<Offset>(begin: Offset(rtl ? -1 : 1, 0), end: Offset.zero)
          .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
      child: child,
    ),
  );
}

class CustomerPanel extends StatefulWidget {
  const CustomerPanel({super.key, required this.api, this.initialName = ''});
  final AccountingApi api;
  final String initialName;

  @override
  State<CustomerPanel> createState() => _CustomerPanelState();
}

class _CustomerPanelState extends State<CustomerPanel> {
  String _type = 'BUSINESS';
  String _rateType = 'SELL';
  String _currency = 'USD';
  String? _state;
  bool _foreign = false;
  bool _busy = false;
  String? _error;

  final _taxId = TextEditingController();
  final _company = TextEditingController();
  late final _name = TextEditingController(text: widget.initialName);
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _address = TextEditingController();
  final _zip = TextEditingController();
  final _city = TextEditingController();
  final _county = TextEditingController();
  final _exemption = TextEditingController();

  @override
  void dispose() {
    for (final c in [_taxId, _company, _name, _phone, _email, _address, _zip, _city, _county, _exemption]) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _isBusiness => _type == 'BUSINESS';

  String? _opt(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    final l = context.l10n;
    final taxDigits = _taxId.text.replaceAll(RegExp(r'\D'), '');
    if (_name.text.trim().isEmpty) {
      setState(() => _error = l.customerDrawerFullName);
      return;
    }
    if (_isBusiness && _company.text.trim().isEmpty) {
      setState(() => _error = l.customerDrawerCompanyName);
      return;
    }
    if (taxDigits.isNotEmpty && taxDigits.length != 9) {
      setState(() => _error = l.customerDrawerTaxIdInvalid);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final saved = await widget.api.createCustomer(
        name: _name.text.trim(),
        customerType: _type,
        companyName: _isBusiness ? _company.text.trim() : null,
        taxId: taxDigits.isEmpty ? null : taxDigits,
        email: _opt(_email),
        phone: _opt(_phone),
        addressLine1: _opt(_address),
        foreignAddress: _foreign,
        shipState: _foreign ? null : _state,
        shipCity: _opt(_city),
        shipZip: _opt(_zip),
        localityCode: _opt(_county),
        exemptionCertificate: _opt(_exemption),
        currencyCode: _currency,
        rateType: _rateType,
      );
      if (mounted) Navigator.of(context).pop(saved);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 8, 8),
            child: Row(children: [
              Expanded(child: Text(l.customerDrawerTitle, style: theme.textTheme.titleLarge)),
              IconButton(
                tooltip: l.commonCancel,
                icon: const Icon(Icons.close),
                onPressed: _busy ? null : () => Navigator.of(context).pop(),
              ),
            ]),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(l.customerDrawerType, style: theme.textTheme.labelLarge),
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(value: 'BUSINESS', label: Text(l.customerDrawerTypeBusiness)),
                    ButtonSegment(value: 'INDIVIDUAL', label: Text(l.customerDrawerTypeIndividual)),
                  ],
                  selected: {_type},
                  onSelectionChanged: (s) => setState(() => _type = s.first),
                ),
                const SizedBox(height: 6),
                Text(
                  _isBusiness ? l.customerDrawerTypeBusinessNote : l.customerDrawerTypeIndividualNote,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _taxId,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: _isBusiness ? l.customerDrawerTaxIdEin : l.customerDrawerTaxIdSsn,
                      hintText: _isBusiness ? '12-3456789' : '123-45-6789'),
                ),
                if (_isBusiness)
                  TextField(controller: _company, decoration: InputDecoration(labelText: l.customerDrawerCompanyName)),
                TextField(
                  controller: _name,
                  decoration: InputDecoration(
                      labelText: _isBusiness ? l.customerDrawerShortName : l.customerDrawerFullName),
                ),
                TextField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(labelText: l.customerDrawerPhone, hintText: '(555) 123-4567'),
                ),
                TextField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(labelText: l.customerDrawerEmail),
                ),
                TextField(
                  controller: _address,
                  minLines: 1,
                  maxLines: 3,
                  decoration: InputDecoration(labelText: l.customerDrawerAddress),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: _foreign,
                  title: Text(l.customerDrawerForeignAddress),
                  onChanged: (v) => setState(() => _foreign = v ?? false),
                ),
                Row(children: [
                  Expanded(
                    child: TextField(
                      controller: _zip,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(labelText: l.customerDrawerZip),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(controller: _city, decoration: InputDecoration(labelText: l.customerDrawerCity)),
                  ),
                ]),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _state,
                      isExpanded: true,
                      decoration: InputDecoration(labelText: l.customerDrawerState),
                      items: [
                        for (final s in usStates) DropdownMenuItem(value: s.$1, child: Text('${s.$2} (${s.$1})')),
                      ],
                      onChanged: _foreign ? null : (v) => setState(() => _state = v),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(controller: _county, decoration: InputDecoration(labelText: l.customerDrawerCounty)),
                  ),
                ]),
                TextField(
                  controller: _exemption,
                  decoration: InputDecoration(labelText: l.customerDrawerExemption),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _currency,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: l.customerDrawerCurrency),
                  items: [
                    for (final c in usCurrencies) DropdownMenuItem(value: c.code, child: Text('${c.code} — ${c.name}')),
                  ],
                  onChanged: (v) => setState(() => _currency = v ?? 'USD'),
                ),
                const SizedBox(height: 12),
                Text(l.customerDrawerRateType, style: theme.textTheme.labelLarge),
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(value: 'BUY', label: Text(l.customerDrawerRateBuy)),
                    ButtonSegment(value: 'SELL', label: Text(l.customerDrawerRateSell)),
                  ],
                  selected: {_rateType},
                  onSelectionChanged: (s) => setState(() => _rateType = s.first),
                ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [
              TextButton(
                onPressed: _busy ? null : () => Navigator.of(context).pop(),
                child: Text(l.commonCancel),
              ),
              const SizedBox(width: 8),
              FilledButton(onPressed: _busy ? null : _save, child: Text(l.customerDrawerOk)),
            ]),
          ),
        ],
      ),
    );
  }
}
