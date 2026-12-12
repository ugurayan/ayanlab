import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/skeleton.dart';
import '../staffing/staffing_theme.dart';
import 'worker_models.dart';
import 'worker_store.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Open / Applied jobs for worker (M3-10).
class WorkerJobsPage extends StatefulWidget {
  const WorkerJobsPage({super.key});

  @override
  State<WorkerJobsPage> createState() => _WorkerJobsPageState();
}

class _WorkerJobsPageState extends State<WorkerJobsPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<WorkerStore>();
    if (store.loading) return const SkeletonList();

    return Column(
      children: [
        TabBar(
          controller: _tabs,
          labelColor: const Color(0xFF0037B0),
          unselectedLabelColor: S.muted(context),
          indicatorColor: const Color(0xFF0037B0),
          tabs: [
            Tab(text: loc.dashStatOpenJobs),
            Tab(text: loc.uiAppliedJobs),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => _showJobFilters(context, store),
              icon: const Icon(Icons.tune, size: 18),
              label: Text(loc.uiFilterJobs),
            ),
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabs,
            children: [
              _JobList(
                jobs: store.openJobs(),
                emptyTitle: loc.uiNoOpenJobs,
                emptyBody: loc.tryWidening,
                onApply: (id) => store.applyJob(id),
              ),
              _JobList(
                jobs: store.appliedJobs(),
                emptyTitle: loc.uiNoApplicationsYet,
                emptyBody: loc.uiJobsYouApplyToWill,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _showJobFilters(BuildContext context, WorkerStore store) async {
    final loc = AppLocalizations.of(context)!;
    var interviews = store.jobsInterviewsOnly;
    var easy = store.jobsEasyApplyOnly;
    final types = Set<String>.from(store.employmentTypes);

    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setLocal) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(loc.uiFilterJobs, style: S.section(ctx)),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(loc.uiShowOnlyInterviews),
                      value: interviews,
                      onChanged: (v) => setLocal(() => interviews = v),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(loc.uiShowOnlyEasyApplyJobs),
                      value: easy,
                      onChanged: (v) => setLocal(() => easy = v),
                    ),
                    Text(loc.uiEmploymentType, style: S.body(ctx)),
                    for (final t in ['Full-Time', 'Part-Time', 'Contract'])
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(employmentLabel(loc, t)),
                        value: types.contains(t),
                        onChanged: (v) => setLocal(() {
                          if (v == true) {
                            types.add(t);
                          } else {
                            types.remove(t);
                          }
                        }),
                      ),
                    FilledButton(
                      onPressed: () {
                        store.setJobFilters(
                          interviewsOnly: interviews,
                          easyApplyOnly: easy,
                          types: types,
                        );
                        Navigator.pop(ctx);
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF0037B0),
                        minimumSize: const Size.fromHeight(48),
                      ),
                      child: Text(loc.apply),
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
}

class _JobList extends StatelessWidget {
  const _JobList({
    required this.jobs,
    required this.emptyTitle,
    required this.emptyBody,
    this.onApply,
  });

  final List<WorkerJob> jobs;
  final String emptyTitle;
  final String emptyBody;
  final void Function(String id)? onApply;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    if (jobs.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.public, size: 48, color: S.muted(context)),
              const SizedBox(height: 12),
              Text(emptyTitle, style: S.body(context).copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(emptyBody, textAlign: TextAlign.center, style: S.caption(context)),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: jobs.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        final j = jobs[i];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            border: Border.all(color: S.line(context)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(j.title, style: S.body(context).copyWith(fontWeight: FontWeight.w700)),
              Text('${j.employer} · ${j.location}', style: S.caption(context)),
              Text(
                '${employmentLabel(loc, j.employmentType)} · ${loc.postedDate(DateFormat('MMM d').format(j.postedAt))}',
                style: S.caption(context),
              ),
              if (j.isInterview || j.easyApply) ...[
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  children: [
                    if (j.isInterview)
                      Chip(
                        label: Text(loc.uiInterview),
                        visualDensity: VisualDensity.compact,
                        backgroundColor: S.field(context),
                      ),
                    if (j.easyApply)
                      Chip(
                        label: Text(loc.uiEasyApply),
                        visualDensity: VisualDensity.compact,
                        backgroundColor: S.field(context),
                      ),
                  ],
                ),
              ],
              if (onApply != null && !j.applied) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => onApply!(j.id),
                    child: Text(loc.apply),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

/// Localized label for a stored employment-type code ('Full-Time', 'Part-Time', 'Contract').
String employmentLabel(AppLocalizations loc, String code) {
  switch (code) {
    case 'Full-Time':
      return loc.empFullTime;
    case 'Part-Time':
      return loc.empPartTime;
    case 'Contract':
      return loc.empContract;
    default:
      return code;
  }
}
