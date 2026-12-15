import 'package:flutter/material.dart';

import '../../core/i18n/l10n_context.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import 'kit.dart';

/// One priced line on a quote or order: a product item, or a title row that groups items.
class DocLine {
  final String lineType; // ITEM | TITLE
  String? productId;
  String title;
  double quantity;
  double unitPrice;
  double taxRate;

  DocLine({
    required this.lineType,
    this.productId,
    this.title = '',
    this.quantity = 1,
    this.unitPrice = 0,
    this.taxRate = 0,
  });

  Map<String, dynamic> toJson(int order) => {
        'lineType': lineType,
        'productId': productId,
        'title': title,
        'quantity': quantity,
        'unitPrice': unitPrice,
        'taxRate': taxRate,
        'sortOrder': order,
      };

  double get lineTotal => lineType == 'ITEM' ? quantity * unitPrice : 0;

  static DocLine fromJson(Map<String, dynamic> j) => DocLine(
        lineType: j['lineType']?.toString() ?? 'ITEM',
        productId: j['productId']?.toString(),
        title: j['title']?.toString() ?? '',
        quantity: double.tryParse('${j['quantity'] ?? 1}') ?? 1,
        unitPrice: double.tryParse('${j['unitPrice'] ?? 0}') ?? 0,
        taxRate: double.tryParse('${j['taxRate'] ?? 0}') ?? 0,
      );
}

/// Editable list of lines with add-item and add-title actions, as in the reference quote form.
class LineEditor extends StatelessWidget {
  final List<DocLine> lines;
  final List<Product> products;
  final Color accent;
  final VoidCallback onChanged;
  final Future<DocLine?> Function(BuildContext context, List<Product> products) onAddItem;

  const LineEditor({
    super.key,
    required this.lines,
    required this.products,
    required this.accent,
    required this.onChanged,
    required this.onAddItem,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < lines.length; i++)
          Dismissible(
            key: ObjectKey(lines[i]),
            direction: DismissDirection.endToStart,
            background: Container(
              color: AppColors.danger,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete_outline, color: Colors.white),
            ),
            onDismissed: (_) {
              lines.removeAt(i);
              onChanged();
            },
            child: _LineTile(
              line: lines[i],
              products: products,
              onEdit: () async {
                final edited = await _editLine(context, lines[i]);
                if (edited != null) {
                  lines[i] = edited;
                  onChanged();
                }
              },
            ),
          ),
        ListTile(
          leading: Icon(Icons.add_circle_outline, color: accent),
          title: Text(context.l10n.addNewItem, style: TextStyle(color: accent, fontWeight: FontWeight.w600)),
          onTap: () async {
            final line = await onAddItem(context, products);
            if (line != null) {
              lines.add(line);
              onChanged();
            }
          },
        ),
        ListTile(
          leading: Icon(Icons.title, color: accent),
          title: Text(context.l10n.addNewTitle, style: TextStyle(color: accent, fontWeight: FontWeight.w600)),
          onTap: () async {
            final t = await _titleDialog(context);
            if (t != null && t.isNotEmpty) {
              lines.add(DocLine(lineType: 'TITLE', title: t));
              onChanged();
            }
          },
        ),
      ],
    );
  }

  Future<String?> _titleDialog(BuildContext context) {
    final c = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.sectionTitle),
        content: TextField(controller: c, autofocus: true, decoration: InputDecoration(hintText: ctx.l10n.sectionTitleHint)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(ctx.l10n.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: Text(ctx.l10n.add)),
        ],
      ),
    );
  }

  Future<DocLine?> _editLine(BuildContext context, DocLine line) {
    return showModalBottomSheet<DocLine>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => _LineSheet(line: line, products: products, accent: accent),
    );
  }
}

class _LineTile extends StatelessWidget {
  final DocLine line;
  final List<Product> products;
  final VoidCallback onEdit;
  const _LineTile({required this.line, required this.products, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    if (line.lineType == 'TITLE') {
      return Container(
        width: double.infinity,
        color: AppColors.surface,
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        child: Text(line.title.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.muted)),
      );
    }
    final product = products.where((p) => p.id == line.productId).firstOrNull;
    final name = product?.name ?? (line.title.isEmpty ? context.l10n.itemLabel : line.title);
    return RecordTile(
      leading: const Icon(Icons.drag_indicator, color: AppColors.muted),
      title: name,
      subtitle: '${_qty(line.quantity)} × ${money(line.unitPrice)}',
      trailing: Text(money(line.lineTotal), style: const TextStyle(fontWeight: FontWeight.w700)),
      onTap: onEdit,
    );
  }

  static String _qty(double q) => q == q.roundToDouble() ? q.toInt().toString() : q.toStringAsFixed(2);
}

class _LineSheet extends StatefulWidget {
  final DocLine line;
  final List<Product> products;
  final Color accent;
  const _LineSheet({required this.line, required this.products, required this.accent});

  @override
  State<_LineSheet> createState() => _LineSheetState();
}

class _LineSheetState extends State<_LineSheet> {
  late final _qty = TextEditingController(text: widget.line.quantity.toString());
  late final _price = TextEditingController(text: widget.line.unitPrice.toString());
  late final _title = TextEditingController(text: widget.line.title);
  late String? _productId = widget.line.productId;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final product = widget.products.where((p) => p.id == _productId).firstOrNull;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Text(l.itemLabel, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            ),
            ListTile(
              title: Text(product?.name ?? l.chooseProduct),
              subtitle: Text(l.fieldProduct),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                final picked = await showModalBottomSheet<Product>(
                  context: context,
                  showDragHandle: true,
                  isScrollControlled: true,
                  builder: (ctx) => ListView(
                    shrinkWrap: true,
                    children: [
                      for (final p in widget.products)
                        ListTile(
                          title: Text(p.name),
                          subtitle: Text(p.sku ?? ''),
                          trailing: Text(money(p.unitPrice, p.currency)),
                          onTap: () => Navigator.pop(ctx, p),
                        ),
                    ],
                  ),
                );
                if (picked != null) {
                  setState(() {
                    _productId = picked.id;
                    _price.text = picked.unitPrice.toString();
                    _title.text = picked.name;
                  });
                }
              },
            ),
            FieldRow(controller: _title, label: l.fieldDescription),
            FieldRow(controller: _qty, label: l.fieldQuantity, keyboard: const TextInputType.numberWithOptions(decimal: true)),
            FieldRow(controller: _price, label: l.fieldUnitPrice, keyboard: const TextInputType.numberWithOptions(decimal: true)),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: widget.accent),
                onPressed: () => Navigator.pop(
                  context,
                  DocLine(
                    lineType: 'ITEM',
                    productId: _productId,
                    title: _title.text.trim(),
                    quantity: double.tryParse(_qty.text) ?? 1,
                    unitPrice: double.tryParse(_price.text) ?? 0,
                  ),
                ),
                child: Text(l.done),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
