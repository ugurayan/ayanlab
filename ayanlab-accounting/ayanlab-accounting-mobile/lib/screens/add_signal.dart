import 'package:flutter/widgets.dart';

/// Kabuktaki FAB'ın "yeni ekle" sinyalini dinler; sinyal gelince [onAdd] çalışır.
mixin AddSignalMixin<T extends StatefulWidget> on State<T> {
  ValueNotifier<int>? get addSignal;
  void onAdd();

  @override
  void initState() {
    super.initState();
    addSignal?.addListener(_handleAdd);
  }

  void _handleAdd() {
    if (mounted) onAdd();
  }

  @override
  void dispose() {
    addSignal?.removeListener(_handleAdd);
    super.dispose();
  }
}
