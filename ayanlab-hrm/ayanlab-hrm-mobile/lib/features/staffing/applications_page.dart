import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'applicant_page.dart';
import 'staffing_chrome.dart';
import 'staffing_store.dart';
import 'staffing_theme.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Employer applications inbox — mirrors HRM UI `/app/applications`.
class ApplicationsPage extends StatelessWidget {
  const ApplicationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<StaffingStore>();
    final rows = <(StaffJob, Applicant)>[
      for (final job in store.jobs)
        for (final applicant in job.applicants) (job, applicant),
    ];
    rows.sort((a, b) {
      final status = a.$2.status.compareTo(b.$2.status);
      if (status != 0) return status;
      return a.$2.name.compareTo(b.$2.name);
    });

    return ColoredBox(
      color: S.bg(context),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            SizedBox(
              height: 52,
              child: Center(child: Text(loc.applications, style: S.title(context))),
            ),
            const Hairline(),
            Expanded(
              child: rows.isEmpty
                  ? Center(
                      child: Text(
                        loc.uiNoApplicationsYetPostA,
                        textAlign: TextAlign.center,
                        style: S.caption(context),
                      ),
                    )
                  : ListView.separated(
                      itemCount: rows.length,
                      separatorBuilder: (_, index) => const Hairline(),
                      itemBuilder: (context, index) {
                        final (job, applicant) = rows[index];
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          title: Text(
                            applicant.name,
                            style: S.body(context).copyWith(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(
                            '${applicant.role} · ${job.name}\n${applicant.status}',
                            style: S.caption(context),
                          ),
                          isThreeLine: true,
                          trailing: Icon(Icons.chevron_right, color: S.muted(context)),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ApplicantPage(
                                jobId: job.id,
                                applicantId: applicant.id,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
