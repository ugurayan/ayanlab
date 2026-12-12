import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../staffing/staffing_theme.dart';
import 'worker_models.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

List<MapEntry<String, String>> _positions(AppLocalizations loc) => [
  MapEntry('pos-barista', loc.posBarista),
  MapEntry('pos-waiter', loc.posWaiter),
  MapEntry('pos-porter', loc.posPorter),
  MapEntry('pos-bartender', loc.posBartender),
  MapEntry('pos-prep', loc.posPrep),
  MapEntry('pos-security', loc.posSecurity),
];

Future<void> showPositionFilter(BuildContext context) async {
  final loc = AppLocalizations.of(context)!;
  final store = context.read<WorkerStore>();
  final selected = Set<String>.from(store.selectedPositionIds);

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setLocal) {
          return SafeArea(
            child: SizedBox(
              height: MediaQuery.sizeOf(ctx).height * 0.7,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(ctx),
                          icon: const Icon(Icons.close),
                        ),
                        Expanded(
                          child: Text(
                            loc.uiFilterPositions,
                            textAlign: TextAlign.center,
                            style: S.section(ctx),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            store.updateShiftFilters(positions: selected);
                            Navigator.pop(ctx);
                          },
                          child: Text(loc.save),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Expanded(
                    child: ListView(
                      children: [
                        for (final p in _positions(loc))
                          CheckboxListTile(
                            value: selected.contains(p.key),
                            title: Text(p.value),
                            onChanged: (v) => setLocal(() {
                              if (v == true) {
                                selected.add(p.key);
                              } else {
                                selected.remove(p.key);
                              }
                            }),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Future<void> showShiftTypeFilter(BuildContext context) async {
  final loc = AppLocalizations.of(context)!;
  final store = context.read<WorkerStore>();
  final selected = Set<ShiftType>.from(store.selectedShiftTypes);

  await showModalBottomSheet<void>(
    context: context,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setLocal) {
          return SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: Text(loc.uiFilterShiftTypes, style: S.section(ctx)),
                  trailing: TextButton(
                    onPressed: () => setLocal(selected.clear),
                    child: Text(loc.uiClear),
                  ),
                ),
                for (final t in ShiftType.values)
                  CheckboxListTile(
                    value: selected.contains(t) ||
                        (selected.isEmpty && t == ShiftType.single && false),
                    title: Text(_typeLabel(loc, t)),
                    onChanged: (v) => setLocal(() {
                      if (v == true) {
                        selected.add(t);
                      } else {
                        selected.remove(t);
                      }
                    }),
                  ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: FilledButton(
                    onPressed: () {
                      store.updateShiftFilters(types: selected);
                      Navigator.pop(ctx);
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0037B0),
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: Text(loc.apply),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

Future<void> showAdvancedFilters(BuildContext context) async {
  final loc = AppLocalizations.of(context)!;
  final store = context.read<WorkerStore>();
  final blocks = Set<TimeBlock>.from(store.selectedTimeBlocks);
  var miles = store.maxMiles;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setLocal) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(loc.uiTimeDistanceDate, style: S.section(ctx)),
                  const SizedBox(height: 12),
                  Text(loc.uiTimeBlocks, style: S.body(ctx)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final b in TimeBlock.values)
                        FilterChip(
                          label: Text(_blockLabel(loc, b)),
                          selected: blocks.contains(b),
                          onSelected: (v) => setLocal(() {
                            if (v) {
                              blocks.add(b);
                            } else {
                              blocks.remove(b);
                            }
                          }),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    loc.uiMorning5Am12Pm,
                    style: S.caption(ctx),
                  ),
                  const SizedBox(height: 16),
                  Text(loc.maxDistance(miles.round()), style: S.body(ctx)),
                  Slider(
                    value: miles,
                    min: 5,
                    max: 100,
                    divisions: 19,
                    label: '${miles.round()} mi',
                    onChanged: (v) => setLocal(() => miles = v),
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: () {
                      store.updateShiftFilters(blocks: blocks, miles: miles);
                      Navigator.pop(ctx);
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0037B0),
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: Text(loc.uiApplyFilters),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

String _typeLabel(AppLocalizations loc, ShiftType t) {
  switch (t) {
    case ShiftType.single:
      return loc.uiSingle;
    case ShiftType.longTerm:
      return loc.uiLongTerm;
    case ShiftType.interview:
      return loc.uiInterviews;
    case ShiftType.anywhere:
      return loc.uiAnywhere;
    case ShiftType.paidBackup:
      return loc.uiPaidBackup;
  }
}

String _blockLabel(AppLocalizations loc, TimeBlock b) {
  switch (b) {
    case TimeBlock.morning:
      return loc.uiMorning;
    case TimeBlock.afternoon:
      return loc.uiAfternoon;
    case TimeBlock.evening:
      return loc.uiEvening;
    case TimeBlock.overnight:
      return loc.uiOvernight;
  }
}
