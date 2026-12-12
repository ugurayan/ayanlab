import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'applicant_page.dart';
import 'schedule_flow.dart';
import 'staffing_chrome.dart';
import 'staffing_store.dart';
import 'staffing_theme.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

void openJob(BuildContext context, String id) {
  Navigator.of(context).pushNamed(kJobRoute, arguments: id);
}

class JobDetailPage extends StatefulWidget {
  const JobDetailPage({super.key, required this.jobId});

  final String jobId;

  @override
  State<JobDetailPage> createState() => _JobDetailPageState();
}

class _JobDetailPageState extends State<JobDetailPage> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<StaffingStore>();
    final job = store.jobById(widget.jobId);
    if (job == null) {
      return FlowPage(
        title: loc.uiJob,
        body: Center(child: Text(loc.uiThisJobIsNoLonger, style: S.body(context))),
      );
    }
    final shifts = [...job.shifts]..sort((a, b) => a.date.compareTo(b.date));
    final index = shifts.isEmpty ? 0 : _selected.clamp(0, shifts.length);
    final shift = index == 0 ? (shifts.isEmpty ? null : shifts.first) : shifts[index - 1];
    final applied = job.applicants.where((person) => person.status == 'applied').toList();
    final hired = job.applicants.where((person) => person.status == 'hired').toList();
    final range = _range(AppLocalizations.of(context)!, shifts);

    return FlowPage(
      title: '',
      actions: [
        IconButton(
          onPressed: () => _menu(context, job),
          icon: const Icon(Icons.more_horiz),
          color: S.ink(context),
        ),
      ],
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          Text(job.name, style: S.section(context).copyWith(fontSize: 28)),
          const SizedBox(height: 4),
          Text(AppLocalizations.of(context)!.jobIdLabel(job.publicId), style: S.caption(context)),
          const SizedBox(height: 8),
          Text('$range · ${AppLocalizations.of(context)!.shiftsCountLabel(shifts.length)}', style: S.body(context)),
          Text(job.locationName, style: S.caption(context)),
          const SizedBox(height: 14),
          SizedBox(
            height: 78,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _DateCard(
                  title: loc.uiAllShifts,
                  selected: index == 0,
                  onTap: () => setState(() => _selected = 0),
                ),
                for (var i = 0; i < shifts.length; i++)
                  _DateCard(
                    title: dayMonth(shifts[i].date),
                    subtitle: '${hhmm(shifts[i].startMin)} – ${hhmm(shifts[i].endMin)}',
                    meta: '${job.hired}/${shifts[i].workers}',
                    selected: index == i + 1,
                    onTap: () => setState(() => _selected = i + 1),
                  ),
              ],
            ),
          ),
          if (shift != null) ...[
            const SizedBox(height: 16),
            Text(
              '${_when(AppLocalizations.of(context)!, shift.date)} · ${hhmm(shift.startMin)} – ${hhmm(shift.endMin)}, ${breakLabel(AppLocalizations.of(context)!, shift.breakMin)}',
              style: S.body(context).copyWith(fontWeight: FontWeight.w700),
            ),
          ],
          const SizedBox(height: 8),
          Text(
            job.appliedCount == 0 && job.hired == 0
                ? ''
                : AppLocalizations.of(context)!.peopleCount(job.appliedCount + job.hired),
            style: S.caption(context),
          ),
          if (applied.isEmpty && hired.isEmpty) ...[
            const SizedBox(height: 36),
            const Center(child: _EmptyMark()),
            const SizedBox(height: 16),
            Text(
              loc.uiNoApplicantsYet,
              textAlign: TextAlign.center,
              style: S.section(context).copyWith(fontSize: 20),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.jobNoApplicationsHint,
              textAlign: TextAlign.center,
              style: S.caption(context),
            ),
            const SizedBox(height: 16),
            Center(
              child: TextButton(
                onPressed: job.autoHire
                    ? null
                    : () {
                        store.setAutoHire(job.id, true, 'trusted');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(loc.uiAutoHireEnabledForMatching),
                          ),
                        );
                      },
                child: Text(
                  job.autoHire ? AppLocalizations.of(context)!.autoHireOn : AppLocalizations.of(context)!.enableAutoHire,
                  style: const TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.4),
                ),
              ),
            ),
            Center(
              child: TextButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(loc.uiAboutAutoHire),
                    content: Text(
                      loc.uiAutoHireAutomaticallyOffersOpen,
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: Text(loc.uiClose),
                      ),
                    ],
                  ),
                ),
                child: Text(loc.uiAboutAutoHire),
              ),
            ),
          ],
          if (applied.isNotEmpty) ...[
            const SizedBox(height: 18),
            Text(loc.uiApplied, style: S.section(context)),
            for (final person in applied)
              _PersonRow(job: job, person: person),
          ],
          if (hired.isNotEmpty) ...[
            const SizedBox(height: 18),
            Text(loc.uiHired, style: S.section(context)),
            for (final person in hired) _PersonRow(job: job, person: person),
          ],
        ],
      ),
    );
  }

  String _range(AppLocalizations loc, List<ShiftSlot> shifts) {
    if (shifts.isEmpty) return loc.noDates;
    if (shifts.length == 1) return '${dayMonth(shifts.first.date)} ${shifts.first.date.year}';
    return '${dayMonth(shifts.first.date)} – ${dayMonth(shifts.last.date)}';
  }

  String _when(AppLocalizations loc, DateTime date) {
    final today = dateOnly(DateTime.now());
    if (sameDay(date, today)) return loc.uiToday;
    if (sameDay(date, today.add(const Duration(days: 1)))) return loc.tomorrow;
    return '${weekdayName(date)}, ${dayMonth(date)}';
  }

  Future<void> _menu(BuildContext context, StaffJob job) async {
    final loc = AppLocalizations.of(context)!;
    final store = context.read<StaffingStore>();
    await showStaffSheet(
      context,
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SheetAction(
            label: loc.uiJobDetails,
            onTap: () {
              Navigator.pop(context);
              store.beginEdit(job.id);
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const OverviewPage(readOnly: true)),
              );
            },
          ),
          SheetAction(
            label: loc.uiEditShifts,
            onTap: () {
              Navigator.pop(context);
              store.beginEdit(job.id);
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ShiftsPage(finishPops: true)),
              );
            },
          ),
          SheetAction(
            label: loc.uiEditJobText,
            onTap: () {
              Navigator.pop(context);
              store.beginEdit(job.id);
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const AboutPage(finishPops: true)),
              );
            },
          ),
          SheetAction(
            label: loc.uiManageAutoHire,
            onTap: () {
              Navigator.pop(context);
              store.beginEdit(job.id);
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const AutoHirePage(finishPops: true)),
              );
            },
          ),
          SheetAction(
            label: loc.uiStopHiring2,
            danger: true,
            onTap: () {
              Navigator.pop(context);
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => StopHiringPage(jobId: job.id)),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DateCard extends StatelessWidget {
  const _DateCard({
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.meta,
  });

  final String title;
  final String? subtitle;
  final String? meta;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? Colors.white : S.ink(context);
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Material(
        color: selected ? const Color(0xFF2A2A2E) : S.field(context),
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Container(
            width: 108,
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: TextStyle(color: fg, fontWeight: FontWeight.w700, fontSize: 13)),
                if (subtitle != null)
                  Text(subtitle!, style: TextStyle(color: fg.withValues(alpha: 0.8), fontSize: 11)),
                if (meta != null)
                  Text(meta!, style: TextStyle(color: fg.withValues(alpha: 0.8), fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({required this.job, required this.person});

  final StaffJob job;
  final Applicant person;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ApplicantPage(jobId: job.id, applicantId: person.id),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Initials(name: person.name),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(person.name, style: S.body(context).copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      StarRow(rating: person.rating),
                      const SizedBox(width: 6),
                      Text(
                        '${person.rating.toStringAsFixed(1)} (${person.reviews})',
                        style: S.caption(context),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (person.status == 'hired')
              Text(loc.uiHired, style: S.caption(context).copyWith(color: S.green)),
          ],
        ),
      ),
    );
  }
}

class _EmptyMark extends StatelessWidget {
  const _EmptyMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: S.ink(context), width: 1.4),
      ),
      child: Icon(Icons.flash_off_outlined, size: 48, color: S.ink(context)),
    );
  }
}

class StopHiringPage extends StatefulWidget {
  const StopHiringPage({super.key, required this.jobId});

  final String jobId;

  @override
  State<StopHiringPage> createState() => _StopHiringPageState();
}

class _StopHiringPageState extends State<StopHiringPage> {
  String? _reason;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.read<StaffingStore>();
    final job = store.jobById(widget.jobId);
    return FlowPage(
      title: '',
      closeIcon: true,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(loc.uiStopHiring2, style: S.section(context).copyWith(fontSize: 28)),
          const SizedBox(height: 8),
          Text(
            loc.uiAfterYouStopHiringCandidates,
            style: S.caption(context),
          ),
          const SizedBox(height: 18),
          Text(
            loc.uiWhyDoYouWantTo,
            style: S.body(context).copyWith(fontWeight: FontWeight.w700),
          ),
          for (final reason in stopReasons)
            InkWell(
              onTap: () => setState(() => _reason = reason),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: S.line(context))),
                ),
                child: Row(
                  children: [
                    Icon(
                      _reason == reason
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                      color: _reason == reason ? S.accent : S.muted(context),
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Text(reason, style: S.body(context))),
                  ],
                ),
              ),
            ),
        ],
      ),
      footer: StaffFooter(
        label: loc.uiStopHiring,
        filled: true,
        onPressed: job == null || _reason == null
            ? null
            : () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(loc.uiStopHiring3),
                    content: Text(
                      AppLocalizations.of(context)!.closeJobBody(_reason ?? '', job.name),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(loc.uiBack),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: Text(loc.uiStopHiring2),
                      ),
                    ],
                  ),
                );
                if (confirmed == true && context.mounted) {
                  store.stopHiring(job.id, reason: _reason ?? '');
                  Navigator.of(context).popUntil((route) => route.isFirst);
                }
              },
      ),
    );
  }
}
