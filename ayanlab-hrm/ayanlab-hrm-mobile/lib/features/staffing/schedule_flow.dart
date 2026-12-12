import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'staffing_chrome.dart';
import 'staffing_store.dart';
import 'staffing_theme.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

class ShiftsPage extends StatelessWidget {
  const ShiftsPage({super.key, this.finishPops = false});

  final bool finishPops;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<StaffingStore>();
    final shifts = store.draft.shifts;
    final countLabel = AppLocalizations.of(context)!.shiftsCountLabel(shifts.length);
    return FlowPage(
      title: loc.findShifts,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          AddRow(
            label: loc.uiAddShift,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const NewShiftPage()),
            ),
          ),
          const Hairline(),
          for (final shift in shifts) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${weekdayShort(shift.date)}, ${dayMonth(shift.date)} ${shift.date.year}',
                          style: S.body(context),
                        ),
                        Text(
                          '${hhmm(shift.startMin)} – ${hhmm(shift.endMin)}, ${breakLabel(AppLocalizations.of(context)!, shift.breakMin)}',
                          style: S.caption(context),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.person_outline, size: 16, color: S.muted(context)),
                            const SizedBox(width: 4),
                            Text(
                              AppLocalizations.of(context)!.workersNeeded(shift.workers),
                              style: S.caption(context),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => store.removeShift(shift.id),
                    icon: Icon(Icons.close, color: S.muted(context)),
                  ),
                ],
              ),
            ),
            const Hairline(),
          ],
        ],
      ),
      footer: StaffFooter(
        label: loc.uiContinue2,
        caption: shifts.isEmpty ? null : countLabel,
        onPressed: shifts.isEmpty
            ? null
            : () {
                if (finishPops) {
                  if (store.editingJobId != null) store.applyDraftToJob();
                  Navigator.pop(context);
                } else {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const ContactsPage()),
                  );
                }
              },
      ),
    );
  }
}

class NewShiftPage extends StatefulWidget {
  const NewShiftPage({super.key});

  @override
  State<NewShiftPage> createState() => _NewShiftPageState();
}

class _NewShiftPageState extends State<NewShiftPage> {
  late DateTime _date;
  int _start = 9 * 60;
  int _end = 18 * 60;
  int _break = 60;
  int _workers = 1;
  var _poOn = false;
  final _po = TextEditingController();

  @override
  void initState() {
    super.initState();
    final shifts = context.read<StaffingStore>().draft.shifts;
    _date = shifts.isEmpty
        ? dateOnly(DateTime.now()).add(const Duration(days: 1))
        : shifts.last.date.add(const Duration(days: 1));
  }

  @override
  void dispose() {
    _po.dispose();
    super.dispose();
  }

  int get _work => _end - _start - _break;

  void _step(void Function() change) => setState(change);

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.read<StaffingStore>();
    final valid = _work > 0 && _workers > 0;
    final hours = _work <= 0 ? 0 : _work / 60;
    return FlowPage(
      title: loc.uiNewShift,
      closeIcon: true,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(loc.uiDate, style: S.body(context)),
          const SizedBox(height: 8),
          InkWell(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _date,
                firstDate: dateOnly(DateTime.now()),
                lastDate: dateOnly(DateTime.now()).add(const Duration(days: 365)),
              );
              if (picked != null) setState(() => _date = dateOnly(picked));
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: S.line(context)),
              ),
              child: Text(longDate(_date), style: S.body(context)),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _Spinner(
                label: loc.uiStart,
                value: hhmm(_start),
                onUp: () => _step(() => _start = (_start + 15).clamp(0, 23 * 60 + 45)),
                onDown: () => _step(() => _start = (_start - 15).clamp(0, 23 * 60 + 45)),
              ),
              _Spinner(
                label: loc.uiFinish,
                value: hhmm(_end),
                onUp: () => _step(() => _end = (_end + 15).clamp(15, 24 * 60)),
                onDown: () => _step(() => _end = (_end - 15).clamp(15, 24 * 60)),
              ),
              _Spinner(
                label: loc.uiBreak,
                value: hhmm(_break),
                onUp: () => _step(() => _break = (_break + 15).clamp(0, 180)),
                onDown: () => _step(() => _break = (_break - 15).clamp(0, 180)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(loc.workers, style: S.body(context)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: S.line(context)),
                  ),
                  child: Text('$_workers', style: S.body(context)),
                ),
              ),
              IconButton(
                onPressed: _workers <= 1 ? null : () => _step(() => _workers -= 1),
                icon: const Icon(Icons.remove),
              ),
              IconButton(
                onPressed: () => _step(() => _workers += 1),
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: Text(loc.uiAddAPurchaseOrderNumber, style: S.body(context))),
              StaffSwitch(value: _poOn, onChanged: (value) => setState(() => _poOn = value)),
            ],
          ),
          if (_poOn) ...[
            const SizedBox(height: 8),
            TextField(
              controller: _po,
              decoration: staffField(context, hint: loc.uiPoNumber),
            ),
          ],
        ],
      ),
      footer: StaffFooter(
        label: loc.uiCreateShift,
        filled: true,
        caption: valid
            ? AppLocalizations.of(context)!.totalWorkTime(hours.toStringAsFixed(hours == hours.roundToDouble() ? 0 : 1))
            : AppLocalizations.of(context)!.finishAfterBreak,
        onPressed: valid
            ? () {
                store.addShift(
                  store.newSlot(
                    date: _date,
                    startMin: _start,
                    endMin: _end,
                    breakMin: _break,
                    workers: _workers,
                    po: _poOn && _po.text.trim().isNotEmpty ? _po.text.trim() : null,
                  ),
                );
                Navigator.pop(context);
              }
            : null,
      ),
    );
  }
}

class _Spinner extends StatelessWidget {
  const _Spinner({
    required this.label,
    required this.value,
    required this.onUp,
    required this.onDown,
  });

  final String label;
  final String value;
  final VoidCallback onUp;
  final VoidCallback onDown;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          IconButton(
            onPressed: onUp,
            icon: Icon(Icons.keyboard_arrow_up, color: S.muted(context)),
          ),
          Text(label, style: S.caption(context)),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: S.field(context),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(value, style: S.body(context).copyWith(fontWeight: FontWeight.w600)),
          ),
          IconButton(
            onPressed: onDown,
            icon: Icon(Icons.keyboard_arrow_down, color: S.muted(context)),
          ),
        ],
      ),
    );
  }
}

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<StaffingStore>();
    return FlowPage(
      title: loc.uiContactPerson,
      actions: [
        IconButton(
          onPressed: () => _add(context),
          icon: const Icon(Icons.add),
          color: S.ink(context),
        ),
      ],
      body: ListView(
        children: [
          for (final contact in store.contacts)
            InkWell(
              onTap: () {
                store.draft.contactId = contact.id;
                store.touch();
              },
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(contact.name, style: S.body(context).copyWith(fontWeight: FontWeight.w700)),
                          Text(contact.email, style: S.caption(context)),
                        ],
                      ),
                    ),
                    RadioDot(selected: store.draft.contactId == contact.id),
                  ],
                ),
              ),
            ),
        ],
      ),
      footer: StaffFooter(
        label: loc.uiContinue2,
        onPressed: store.draft.contactId.isEmpty
            ? null
            : () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const AboutPage()),
                ),
      ),
    );
  }

  Future<void> _add(BuildContext context) async {
    final loc = AppLocalizations.of(context)!;
    final name = TextEditingController();
    final email = TextEditingController();
    final store = context.read<StaffingStore>();
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(loc.uiNewContact),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: InputDecoration(labelText: loc.uiName)),
            TextField(controller: email, decoration: InputDecoration(labelText: loc.emailHint)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(loc.cancel)),
          TextButton(
            onPressed: () {
              if (name.text.trim().isEmpty || !email.text.contains('@')) return;
              store.addContact(name.text.trim(), email.text.trim());
              Navigator.pop(context);
            },
            child: Text(loc.uiAdd),
          ),
        ],
      ),
    );
    name.dispose();
    email.dispose();
  }
}

class AboutPage extends StatefulWidget {
  const AboutPage({super.key, this.finishPops = false});

  final bool finishPops;

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  late final TextEditingController _name;
  late final TextEditingController _summary;
  late final TextEditingController _safety;

  @override
  void initState() {
    super.initState();
    final draft = context.read<StaffingStore>().draft;
    _name = TextEditingController(text: draft.name);
    _summary = TextEditingController(text: draft.summary);
    _safety = TextEditingController(text: draft.safety);
  }

  @override
  void dispose() {
    _name.dispose();
    _summary.dispose();
    _safety.dispose();
    super.dispose();
  }

  bool get _ready => _name.text.trim().isNotEmpty && _safety.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<StaffingStore>();
    return FlowPage(
      title: loc.uiTellUsAboutTheJob,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(loc.uiJobName, style: S.body(context)),
          const SizedBox(height: 8),
          TextField(
            controller: _name,
            decoration: staffField(context),
            onChanged: (value) {
              store.draft.name = value;
              setState(() {});
            },
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: Text(loc.uiJobDescription, style: S.body(context))),
              Text(loc.uiOptional, style: S.caption(context)),
            ],
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _summary,
            minLines: 2,
            maxLines: 4,
            decoration: staffField(context),
            onChanged: (value) => store.draft.summary = value,
          ),
          const SizedBox(height: 16),
          Text(loc.uiHealthSafetyRisks, style: S.body(context)),
          const SizedBox(height: 8),
          TextField(
            controller: _safety,
            minLines: 2,
            maxLines: 4,
            decoration: staffField(context),
            onChanged: (value) {
              store.draft.safety = value;
              setState(() {});
            },
          ),
          AddRow(
            label: store.draft.pdfAttached ? loc.uiBriefAttached : loc.uiAttachPdfInstructions,
            onTap: () {
              store.draft.pdfAttached = !store.draft.pdfAttached;
              store.touch();
            },
          ),
          Text(
            loc.uiAShortBriefHelpsHired,
            style: S.caption(context),
          ),
        ],
      ),
      footer: StaffFooter(
        label: loc.uiContinue2,
        onPressed: _ready
            ? () {
                store.draft
                  ..name = _name.text.trim()
                  ..summary = _summary.text.trim()
                  ..safety = _safety.text.trim();
                if (widget.finishPops) {
                  if (store.editingJobId != null) store.applyDraftToJob();
                  Navigator.pop(context);
                } else {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const AutoHirePage()),
                  );
                }
              }
            : null,
      ),
    );
  }
}

class AutoHirePage extends StatelessWidget {
  const AutoHirePage({super.key, this.finishPops = false});

  final bool finishPops;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<StaffingStore>();
    final draft = store.draft;
    final allMatching = draft.hiringVisibility != 'selected_only';
    return FlowPage(
      title: loc.uiHiringOptions,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Row(
            children: [
              Icon(Icons.work_outline, color: S.ink(context)),
              const SizedBox(width: 8),
              Text(loc.uiHiringOptions, style: S.section(context)),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            loc.uiOpenYourJobToAll,
            style: S.caption(context),
          ),
          const SizedBox(height: 16),
          Text(loc.uiShowJobTo, style: S.body(context).copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _VisibilityCard(
                  icon: Icons.public,
                  title: loc.uiAllMatchingWorkers,
                  detail: AppLocalizations.of(context)!.notifyFavouritesNow,
                  recommended: true,
                  selected: allMatching,
                  onTap: () {
                    draft.hiringVisibility = 'all_matching';
                    store.touch();
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _VisibilityCard(
                  icon: Icons.lock_outline,
                  title: loc.uiSelectedWorkersOnly,
                  detail: AppLocalizations.of(context)!.inviteWorkersPools,
                  selected: !allMatching,
                  onTap: () {
                    draft.hiringVisibility = 'selected_only';
                    store.touch();
                  },
                ),
              ),
            ],
          ),
          if (!allMatching) ...[
            const SizedBox(height: 16),
            Text(loc.uiPrivatePool, style: S.caption(context)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final pool in ['Favourites (11)', 'Previously hired (534)'])
                  FilterChip(
                    label: Text(pool.startsWith('Favourites') ? AppLocalizations.of(context)!.poolFavourites : AppLocalizations.of(context)!.poolPreviouslyHired),
                    selected: draft.selectedWorkerPools.any((p) => pool.startsWith(p)),
                    onSelected: (on) {
                      final key = pool.split(' ').first;
                      if (on) {
                        draft.selectedWorkerPools.add(key);
                      } else {
                        draft.selectedWorkerPools.remove(key);
                      }
                      store.touch();
                    },
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(loc.uiWorker, style: S.caption(context)),
            const SizedBox(height: 8),
            FilterChip(
              label: const Text('Mark Bark'),
              selected: draft.selectedWorkerNames.contains('Mark Bark'),
              onSelected: (on) {
                if (on) {
                  draft.selectedWorkerNames.add('Mark Bark');
                } else {
                  draft.selectedWorkerNames.remove('Mark Bark');
                }
                store.touch();
              },
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F1FB),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                loc.ui5OfTheseWorkersAre,
                style: S.caption(context).copyWith(color: const Color(0xFF0037B0)),
              ),
            ),
          ],
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      children: [
                        Text(loc.uiAutoHire, style: S.body(context).copyWith(fontWeight: FontWeight.w700)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFF0037B0)),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            loc.uiRecommended,
                            style: TextStyle(
                              color: Color(0xFF0037B0),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      loc.uiHireSuitablePeopleAutomaticallySo,
                      style: S.caption(context),
                    ),
                  ],
                ),
              ),
              StaffSwitch(
                value: draft.autoHire,
                onChanged: (value) {
                  draft.autoHire = value;
                  store.touch();
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          _PoolTile(
            icon: Icons.verified_user_outlined,
            title: loc.uiTrustedWorkers,
            detail: AppLocalizations.of(context)!.favouritesRatingsDetail,
            selected: draft.pool == 'trusted',
            onTap: draft.autoHire
                ? () {
                    draft.pool = 'trusted';
                    store.touch();
                  }
                : null,
          ),
          _PoolTile(
            icon: Icons.work_outline,
            title: loc.uiSelectedWorkersOnly,
            detail: AppLocalizations.of(context)!.autoHireRestrictionDetail,
            selected: draft.pool == 'selected',
            onTap: draft.autoHire
                ? () {
                    draft.pool = 'selected';
                    store.touch();
                  }
                : null,
          ),
        ],
      ),
      footer: StaffFooter(
        label: loc.uiContinue2,
        onPressed: () {
          if (finishPops) {
            if (store.editingJobId != null) {
              store.applyDraftToJob();
            } else {
              store.touch();
              Navigator.pop(context);
              return;
            }
            Navigator.pop(context);
          } else {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const OverviewPage()),
            );
          }
        },
      ),
    );
  }
}

class _VisibilityCard extends StatelessWidget {
  const _VisibilityCard({
    required this.icon,
    required this.title,
    required this.detail,
    required this.selected,
    required this.onTap,
    this.recommended = false,
  });

  final IconData icon;
  final String title;
  final String detail;
  final bool selected;
  final bool recommended;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Material(
      color: selected ? S.accent.withValues(alpha: 0.06) : S.bg(context),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? S.accent : S.line(context),
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 18, color: selected ? S.accent : S.ink(context)),
                  const Spacer(),
                  Icon(
                    selected ? Icons.radio_button_checked : Icons.radio_button_off,
                    color: selected ? S.accent : S.muted(context),
                    size: 20,
                  ),
                ],
              ),
              if (recommended) ...[
                const SizedBox(height: 6),
                Text(
                  loc.uiRecommended,
                  style: TextStyle(
                    color: S.accent,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
              const SizedBox(height: 6),
              Text(title, style: S.body(context).copyWith(fontWeight: FontWeight.w700, fontSize: 13)),
              const SizedBox(height: 4),
              Text(detail, style: S.caption(context).copyWith(fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }
}

class _PoolTile extends StatelessWidget {
  const _PoolTile({
    required this.icon,
    required this.title,
    required this.detail,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String detail;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: S.ink(context)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: S.body(context).copyWith(fontWeight: FontWeight.w600)),
                  Text(detail, style: S.caption(context)),
                ],
              ),
            ),
            RadioDot(selected: selected),
          ],
        ),
      ),
    );
  }
}

class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key, this.readOnly = false});

  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<StaffingStore>();
    final draft = store.draft;
    final dress = store.dressById(draft.dressId);
    final site = store.worksiteById(draft.locationId);
    return FlowPage(
      title: loc.uiOverview,
      closeIcon: true,
      onClose: () => _close(context),
      actions: [
        if (!readOnly)
          TextButton(
            onPressed: () => _close(context),
            child: Text(loc.uiDiscard),
          ),
      ],
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          IconThumb(icon: dress.icon),
          const SizedBox(height: 12),
          Text(dress.title, style: S.section(context)),
          Text(dress.detail, style: S.caption(context)),
          if (draft.clothing.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(draft.clothing.join(', '), style: S.body(context)),
          ],
          if (draft.clothingNote.trim().isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(draft.clothingNote.trim(), style: S.body(context)),
          ],
          const SizedBox(height: 16),
          Text(loc.uiJobTitle, style: S.caption(context)),
          Text(
            draft.name.isEmpty ? draft.roles.join(', ') : draft.name,
            style: S.section(context).copyWith(fontSize: 22),
          ),
          const SizedBox(height: 4),
          Text(draft.roles.join(' · '), style: S.body(context)),
          const SizedBox(height: 14),
          Text(loc.uiHourlyRate, style: S.caption(context)),
          Text(
            AppLocalizations.of(context)!.perHourWage(money(draft.wage)),
            style: S.body(context).copyWith(fontWeight: FontWeight.w700, fontSize: 18),
          ),
          Text(AppLocalizations.of(context)!.perHourCost(money(draft.cost)), style: S.caption(context)),
          const SizedBox(height: 14),
          Text(loc.uiLocation, style: S.caption(context)),
          if (site != null) ...[
            Text(site.name, style: S.body(context).copyWith(fontWeight: FontWeight.w700)),
            Text(site.address, style: S.caption(context)),
          ] else
            Text(loc.uiNoWorksiteSelected, style: S.caption(context).copyWith(color: S.danger)),
          if (draft.locationNotes.trim().isNotEmpty)
            Text(draft.locationNotes.trim(), style: S.caption(context)),
          const SizedBox(height: 8),
          Text(
            draft.hiringVisibility == 'selected_only'
                ? AppLocalizations.of(context)!.uiVisibilitySelectedWorkersOnly
                : AppLocalizations.of(context)!.uiVisibilityAllMatchingWorkers,
            style: S.caption(context),
          ),
          if (draft.autoHire)
            Text(AppLocalizations.of(context)!.autoHireEnabledPool(draft.pool), style: S.caption(context)),
          if (draft.certificates.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(AppLocalizations.of(context)!.certificatesList(draft.certificates.join(', ')), style: S.caption(context)),
          ],
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.scheduleWithShifts(AppLocalizations.of(context)!.shiftsCountLabel(draft.shifts.length)),
                  style: S.section(context),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ShiftsPage(finishPops: true),
                  ),
                ),
                child: Text(loc.uiEdit),
              ),
            ],
          ),
          for (final shift in draft.shifts)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${weekdayShort(shift.date)}, ${dayMonth(shift.date)} ${shift.date.year}',
                    style: S.body(context),
                  ),
                  Text(
                    '${hhmm(shift.startMin)} – ${hhmm(shift.endMin)}, ${breakLabel(AppLocalizations.of(context)!, shift.breakMin)}',
                    style: S.caption(context),
                  ),
                  Text(AppLocalizations.of(context)!.workersNeeded(shift.workers), style: S.caption(context)),
                ],
              ),
            ),
        ],
      ),
      footer: readOnly
          ? null
          : StaffFooter(
              label: loc.uiPublishJob,
              filled: true,
              caption: money(draft.estimatedTotal),
              secondary: Text(
                draft.estimatedTotal == 0 ? AppLocalizations.of(context)!.addShiftToEstimate : AppLocalizations.of(context)!.estimatedTotalCost,
                style: S.caption(context),
              ),
              onPressed: draft.shifts.isEmpty || draft.roles.isEmpty
                  ? null
                  : () {
                      final nav = Navigator.of(context);
                      final id = store.publish();
                      nav.popUntil((route) => route.isFirst);
                      nav.pushNamed(kJobRoute, arguments: id);
                    },
            ),
    );
  }

  void _close(BuildContext context) {
    if (readOnly) {
      Navigator.pop(context);
    } else {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }
}
