import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/security/profile_store.dart';
import 'create_flow.dart';
import 'job_detail_page.dart';
import 'job_wizard.dart';
import 'staffing_chrome.dart';
import 'staffing_store.dart';
import 'staffing_theme.dart';

enum JobsPageMode {
  /// Worker: search open jobs and apply (no create).
  workerBrowse,

  /// Organization: manage posted jobs; create when permitted.
  employerManage,

  /// System: oversee all jobs.
  systemOversee,
}

class JobsPage extends StatefulWidget {
  const JobsPage({super.key, this.mode = JobsPageMode.employerManage});

  final JobsPageMode mode;

  @override
  State<JobsPage> createState() => _JobsPageState();
}

class _JobsPageState extends State<JobsPage> {
  var _filled = false;
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  bool get _canCreate {
    final profile = context.read<ProfileStore>().activeProfile;
    if (profile == null) return false;
    if (widget.mode == JobsPageMode.workerBrowse) return false;
    return profile.canCreateJobs ||
        profile.hasPermission('hrm:jobs:create');
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<StaffingStore>();
    final query = _search.text.trim().toLowerCase();

    if (widget.mode == JobsPageMode.workerBrowse) {
      return _workerBrowse(context, store, query);
    }
    return _employerList(context, store);
  }

  Widget _workerBrowse(
    BuildContext context,
    StaffingStore store,
    String query,
  ) {
    final jobs = [
      for (final job in store.jobs)
        if (job.open &&
            (query.isEmpty ||
                job.name.toLowerCase().contains(query) ||
                job.locationName.toLowerCase().contains(query)))
          job,
    ];

    return ColoredBox(
      color: S.bg(context),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _search,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.searchJobsHint,
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: S.field(context),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: S.line(context)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: S.line(context)),
                ),
              ),
            ),
          ),
          Expanded(
            child: jobs.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        query.isEmpty
                            ? AppLocalizations.of(context)!.noOpenJobs
                            : AppLocalizations.of(context)!.noJobsMatch(query),
                        textAlign: TextAlign.center,
                        style: S.caption(context),
                      ),
                    ),
                  )
                : ListView.separated(
                    itemCount: jobs.length,
                    separatorBuilder: (_, index) => const Hairline(),
                    itemBuilder: (context, index) =>
                        _WorkerJobRow(job: jobs[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _employerList(BuildContext context, StaffingStore store) {
    final loc = AppLocalizations.of(context)!;
    final jobs = [
      for (final job in store.jobs)
        if (job.open && job.filled == _filled) job,
    ];
    final title = widget.mode == JobsPageMode.systemOversee
        ? AppLocalizations.of(context)!.jobsAllTab
        : AppLocalizations.of(context)!.jobsMineTab;

    return ColoredBox(
      color: S.bg(context),
      child: Column(
        children: [
          if (_canCreate)
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () => openJobWizard(context),
                      icon: const Icon(Icons.add),
                      color: S.ink(context),
                      tooltip: loc.createJob,
                    ),
                    IconButton(
                      onPressed: () => openJobComposer(context),
                      icon: const Icon(Icons.library_add_outlined),
                      tooltip: loc.uiTemplates,
                      color: S.ink(context),
                    ),
                  ],
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(title, style: S.caption(context)),
              ),
            ),
          Row(
            children: [
              _Tab(
                label: AppLocalizations.of(context)!.understaffed,
                selected: !_filled,
                onTap: () => setState(() => _filled = false),
              ),
              _Tab(
                label: AppLocalizations.of(context)!.fullyStaffed,
                selected: _filled,
                onTap: () => setState(() => _filled = true),
              ),
            ],
          ),
          const Hairline(),
          Expanded(
            child: jobs.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        _filled
                            ? AppLocalizations.of(context)!.noJobFullyStaffed
                            : _canCreate
                                ? AppLocalizations.of(context)!.noOpenJobsTapPlus
                                : AppLocalizations.of(context)!.noOpenJobsToReview,
                        textAlign: TextAlign.center,
                        style: S.caption(context),
                      ),
                    ),
                  )
                : ListView.separated(
                    itemCount: jobs.length,
                    separatorBuilder: (_, index) => const Hairline(),
                    itemBuilder: (context, index) => _JobRow(job: jobs[index]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(
                color: selected ? S.ink(context) : S.muted(context),
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 3,
              color: selected ? S.accent : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}

class _JobRow extends StatelessWidget {
  const _JobRow({required this.job});

  final StaffJob job;

  @override
  Widget build(BuildContext context) {
    final shift = job.firstShift;
    final when = shift == null ? '' : weekdayShort(shift.date);
    final applicants = AppLocalizations.of(context)!.applicantsCount(job.appliedCount);
    return InkWell(
      onTap: () => openJob(context, job.id),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (when.isNotEmpty)
                    Text(when, style: S.caption(context)),
                  Text(job.name, style: S.section(context)),
                  const SizedBox(height: 2),
                  Text(applicants, style: S.caption(context)),
                ],
              ),
            ),
            RadioDot(selected: job.hired > 0, active: job.filled),
            const SizedBox(width: 8),
            Text(
              '${job.hired}/${job.needed}',
              style: S.body(context).copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkerJobRow extends StatelessWidget {
  const _WorkerJobRow({required this.job});

  final StaffJob job;

  @override
  Widget build(BuildContext context) {
    final shift = job.firstShift;
    final when = shift == null
        ? job.locationName
        : '${weekdayShort(shift.date)} · ${job.locationName}';
    final canApply = context.watch<ProfileStore>().can('hrm:applications:create');

    return InkWell(
      onTap: () => openJob(context, job.id),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(job.name, style: S.section(context)),
                  const SizedBox(height: 2),
                  Text(when, style: S.caption(context)),
                ],
              ),
            ),
            if (canApply)
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(AppLocalizations.of(context)!.mockTagged(AppLocalizations.of(context)!.appliedTo(job.name))),
                    ),
                  );
                },
                child: Text(AppLocalizations.of(context)!.apply),
              )
            else
              Icon(Icons.chevron_right, color: S.muted(context)),
          ],
        ),
      ),
    );
  }
}
