import 'package:flutter/material.dart';

import '../accounting/api_api.dart';
import '../core/i18n/l10n_context.dart';
import '../models/cash_template_models.dart';
import 'add_signal.dart';

/// Fatura ve teklif şablonları: tür seçimi, liste, yeni şablon, varsayılan yapma.
class TemplatesSection extends StatefulWidget {
  const TemplatesSection({super.key, required this.api, required this.addSignal});
  final AccountingApi api;
  final ValueNotifier<int> addSignal;

  @override
  State<TemplatesSection> createState() => _TemplatesSectionState();
}

class _TemplatesSectionState extends State<TemplatesSection> with AddSignalMixin<TemplatesSection> {
  String _docType = 'INVOICE';
  late Future<List<DocumentTemplate>> _future;

  @override
  ValueNotifier<int>? get addSignal => widget.addSignal;

  @override
  void initState() {
    super.initState();
    _future = widget.api.documentTemplates(_docType);
  }

  @override
  void onAdd() => _openAdd();

  void _reload() => setState(() => _future = widget.api.documentTemplates(_docType));

  Future<void> _openAdd() async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _TemplateForm(api: widget.api, docType: _docType),
    );
    if (saved == true) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return RefreshIndicator(
      onRefresh: () async => _reload(),
      child: FutureBuilder<List<DocumentTemplate>>(
        future: _future,
        builder: (context, snap) {
          final header = Padding(
            padding: const EdgeInsets.all(12),
            child: SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'INVOICE', label: Text(l.templatesTypeInvoice)),
                ButtonSegment(value: 'QUOTE', label: Text(l.templatesTypeQuote)),
              ],
              selected: {_docType},
              onSelectionChanged: (s) {
                setState(() {
                  _docType = s.first;
                  _future = widget.api.documentTemplates(_docType);
                });
              },
            ),
          );
          if (snap.connectionState != ConnectionState.done) {
            return Column(children: [header, const Expanded(child: Center(child: CircularProgressIndicator()))]);
          }
          if (snap.hasError) {
            return Column(children: [header, Expanded(child: Center(child: Text(l.mobileLoadFailed('${snap.error}'))))]);
          }
          final items = snap.data!;
          return ListView(
            padding: const EdgeInsets.only(bottom: 90),
            children: [
              header,
              if (items.isEmpty) Padding(padding: const EdgeInsets.all(16), child: Text(l.templatesEmpty)),
              for (final tpl in items)
                ListTile(
                  title: Text(tpl.name),
                  subtitle: Text('${tpl.documentTitle}${tpl.footerNote.isEmpty ? '' : ' · ${tpl.footerNote}'}'),
                  trailing: tpl.defaultTemplate
                      ? Chip(label: Text(l.templatesDefaultBadge))
                      : TextButton(
                          onPressed: () async {
                            await widget.api.makeDocumentTemplateDefault(tpl);
                            _reload();
                          },
                          child: Text(l.templatesMakeDefault),
                        ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _TemplateForm extends StatefulWidget {
  const _TemplateForm({required this.api, required this.docType});
  final AccountingApi api;
  final String docType;

  @override
  State<_TemplateForm> createState() => _TemplateFormState();
}

class _TemplateFormState extends State<_TemplateForm> {
  final _name = TextEditingController();
  late final _title = TextEditingController(text: widget.docType == 'INVOICE' ? 'Fatura' : 'Teklif');
  final _header = TextEditingController();
  final _footer = TextEditingController();
  bool _taxBreakdown = true;
  bool _default = false;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _title.dispose();
    _header.dispose();
    _footer.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l = context.l10n;
    if (_name.text.trim().isEmpty || _title.text.trim().isEmpty) {
      setState(() => _error = l.templatesFieldName);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.api.createDocumentTemplate(
        docType: widget.docType,
        name: _name.text.trim(),
        documentTitle: _title.text.trim(),
        headerNote: _header.text.trim(),
        footerNote: _footer.text.trim(),
        showTaxBreakdown: _taxBreakdown,
        defaultTemplate: _default,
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
      title: Text(l.templatesAdd),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _name, decoration: InputDecoration(labelText: l.templatesFieldName)),
            TextField(controller: _title, decoration: InputDecoration(labelText: l.templatesFieldTitle)),
            TextField(controller: _header, decoration: InputDecoration(labelText: l.templatesFieldHeader)),
            TextField(controller: _footer, decoration: InputDecoration(labelText: l.templatesFieldFooter)),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.templatesFieldTaxBreakdown),
              value: _taxBreakdown,
              onChanged: (v) => setState(() => _taxBreakdown = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.templatesFieldDefault),
              value: _default,
              onChanged: (v) => setState(() => _default = v),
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
