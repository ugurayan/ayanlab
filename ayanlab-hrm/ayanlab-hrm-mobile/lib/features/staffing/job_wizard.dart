import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'schedule_flow.dart';
import 'staffing_chrome.dart';
import 'staffing_store.dart';
import 'staffing_theme.dart';
import 'package:ayanlab_hrm_mobile/core/l10n/app_localizations.dart';

/// Employer create-job flow aligned with HRM UI `JobCreationWizard` (8 steps).
const kWizardStepCount = 8;

List<String> wizardSteps(AppLocalizations loc) => [
  loc.wizardStepJobDefinition,
  loc.wizardStepLocation,
  loc.schedule,
  loc.wizardStepSkills,
  loc.dashQueueCertificates,
  loc.uiDressCode,
  loc.wizardStepStaff,
  loc.wizardStepReview,
];

const kIndustries = <String>[
  'Hospitality & Food Service',
  'Retail & Sales',
  'Logistics & Warehouse',
  'Healthcare',
  'Office & Administration',
  'Events & Catering',
  'Facilities & Maintenance',
];

List<(String, String)> contractTypeOptions(AppLocalizations loc) => [
  ('hourly', loc.contractHourly),
  ('daily', loc.contractDaily),
  ('fixed', loc.contractFixed),
  ('temp', loc.contractTemp),
];

String contractTypeLabel(AppLocalizations loc, String id) => switch (id) {
      'hourly' => loc.contractHourly,
      'daily' => loc.contractDaily,
      'fixed' => loc.contractFixed,
      'temp' => loc.contractTemp,
      _ => id,
    };

String industryLabel(AppLocalizations loc, String code) => switch (code) {
      'Hospitality & Food Service' => loc.indHospitality,
      'Retail & Sales' => loc.indRetail,
      'Logistics & Warehouse' => loc.indLogistics,
      'Healthcare' => loc.indHealthcare,
      'Office & Administration' => loc.indOffice,
      'Events & Catering' => loc.indEvents,
      'Facilities & Maintenance' => loc.indFacilities,
      _ => code,
    };

List<(String, String, String)> staffOptions(AppLocalizations loc) => [
  ('open-to-all', loc.staffOpenToAll, loc.staffOpenToAllDetail),
  ('open-to-new', loc.staffOpenToNew, loc.staffOpenToNewDetail),
  ('smart-assign', loc.staffSmartAssign, loc.staffSmartAssignDetail),
  ('request-approval', loc.staffRequestApproval, loc.staffRequestApprovalDetail),
  ('top-pros-only', loc.staffTopPros, loc.staffTopProsDetail),
];

void openJobWizard(BuildContext context, {int initialStep = 0}) {
  context.read<StaffingStore>().startBlank();
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => JobWizardPage(initialStep: initialStep),
    ),
  );
}

class JobWizardPage extends StatefulWidget {
  const JobWizardPage({super.key, this.initialStep = 0});

  final int initialStep;

  @override
  State<JobWizardPage> createState() => _JobWizardPageState();
}

class _JobWizardPageState extends State<JobWizardPage> {
  late int _step;

  @override
  void initState() {
    super.initState();
    _step = widget.initialStep.clamp(0, kWizardStepCount - 1);
  }

  void _next() {
    if (_step < kWizardStepCount - 1) {
      setState(() => _step += 1);
    }
  }

  void _back() {
    if (_step > 0) {
      setState(() => _step -= 1);
    } else {
      Navigator.of(context).maybePop();
    }
  }

  Future<void> _publish() async {
    final loc = AppLocalizations.of(context)!;
    final store = context.read<StaffingStore>();
    final draft = store.draft;
    if (draft.name.trim().isEmpty && draft.roles.isNotEmpty) {
      draft.name = draft.roles.first;
    }
    if (draft.description.trim().isNotEmpty) {
      draft.summary = draft.description.trim();
    }
    draft.pool = draft.staffSelectionType;
    draft.autoHire = draft.staffSelectionType == 'smart-assign' ||
        draft.staffSelectionType == 'open-to-all';
    final id = store.publish();
    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(loc.uiJobPosted)),
    );
    Navigator.of(context).pushNamed(kJobRoute, arguments: id);
  }

  String? _canContinue() {
    final draft = context.read<StaffingStore>().draft;
    switch (_step) {
      case 0:
        if (draft.name.trim().isEmpty) return AppLocalizations.of(context)!.errJobTitle;
        if (draft.industry.isEmpty) return AppLocalizations.of(context)!.errIndustry;
        if (draft.roles.isEmpty) return AppLocalizations.of(context)!.errJobRole;
        return null;
      case 1:
        if (draft.locationId.isEmpty) return AppLocalizations.of(context)!.errWorksite;
        return null;
      case 2:
        if (draft.shifts.isEmpty) return AppLocalizations.of(context)!.errAddShift;
        return null;
      case 5:
        if (draft.dressId.isEmpty) return AppLocalizations.of(context)!.errDressCode;
        return null;
      case 6:
        if (draft.staffSelectionType.isEmpty) return AppLocalizations.of(context)!.errStaffingOption;
        return null;
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<StaffingStore>();
    final blocked = _canContinue();
    final isLast = _step == kWizardStepCount - 1;

    return Scaffold(
      backgroundColor: S.bg(context),
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                SizedBox(
                  height: 52,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 56,
                        child: IconButton(
                          onPressed: _back,
                          icon: Icon(_step == 0 ? Icons.close : Icons.arrow_back),
                          color: S.ink(context),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          loc.createJob,
                          textAlign: TextAlign.center,
                          style: S.title(context),
                        ),
                      ),
                      const SizedBox(width: 56),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.stepOf(_step + 1, kWizardStepCount),
                        style: S.caption(context),
                      ),
                      const SizedBox(height: 4),
                      Text(wizardSteps(AppLocalizations.of(context)!)[_step], style: S.section(context)),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(
                          value: (_step + 1) / kWizardStepCount,
                          minHeight: 6,
                          backgroundColor: S.field(context),
                          color: S.accent,
                        ),
                      ),
                    ],
                  ),
                ),
                const Hairline(),
              ],
            ),
          ),
          Expanded(
            child: IndexedStack(
              index: _step,
              children: [
                _StepJobDefinition(draft: store.draft, onChanged: store.touch),
                _StepLocation(draft: store.draft, onChanged: store.touch),
                _StepSchedule(onAddShift: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const NewShiftPage()),
                  );
                }),
                _StepSkills(draft: store.draft, onChanged: store.touch),
                _StepCertificates(draft: store.draft, onChanged: store.touch),
                _StepDress(draft: store.draft, onChanged: store.touch),
                _StepStaff(draft: store.draft, onChanged: store.touch),
                _StepReview(draft: store.draft, store: store),
              ],
            ),
          ),
          StaffFooter(
            label: isLast ? loc.uiPostJob : loc.uiContinue2,
            filled: isLast,
            caption: blocked,
            onPressed: blocked != null
                ? null
                : () {
                    if (isLast) {
                      _publish();
                    } else {
                      _next();
                    }
                  },
          ),
        ],
      ),
    );
  }
}

class _StepJobDefinition extends StatefulWidget {
  const _StepJobDefinition({required this.draft, required this.onChanged});

  final JobDraft draft;
  final VoidCallback onChanged;

  @override
  State<_StepJobDefinition> createState() => _StepJobDefinitionState();
}

class _StepJobDefinitionState extends State<_StepJobDefinition> {
  late final TextEditingController _title;
  late final TextEditingController _description;
  late final TextEditingController _wage;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.draft.name);
    _description = TextEditingController(text: widget.draft.description);
    _wage = TextEditingController(text: widget.draft.wage.toStringAsFixed(2));
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _wage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final draft = widget.draft;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Text(loc.uiJobTitle2, style: S.body(context).copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        TextField(
          controller: _title,
          decoration: staffField(context, hint: 'e.g. Weekend barista'),
          onChanged: (value) {
            draft.name = value;
            widget.onChanged();
          },
        ),
        const SizedBox(height: 16),
        Text(loc.uiJobIndustry, style: S.body(context).copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: draft.industry.isEmpty ? null : draft.industry,
          decoration: staffField(context),
          hint: Text(loc.uiSelectIndustry),
          items: [
            for (final item in kIndustries)
              DropdownMenuItem(value: item, child: Text(industryLabel(AppLocalizations.of(context)!, item))),
          ],
          onChanged: (value) {
            draft.industry = value ?? '';
            widget.onChanged();
            setState(() {});
          },
        ),
        const SizedBox(height: 16),
        Text(loc.uiJobRole2, style: S.body(context).copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: draft.roles.isEmpty ? null : draft.roles.first,
          decoration: staffField(context),
          hint: Text(loc.uiSelectARole),
          items: [
            for (final profile in jobProfiles)
              DropdownMenuItem(value: profile.name, child: Text(profile.name)),
          ],
          onChanged: (value) {
            if (value == null) return;
            final profile = jobProfiles.firstWhere((p) => p.name == value);
            draft.roles
              ..clear()
              ..add(value);
            draft.wage = profile.wage;
            draft.skills = {...profile.skills};
            draft.expertise = {...profile.expertise};
            draft.summary = profile.summary;
            if (draft.description.trim().isEmpty) {
              draft.description = profile.summary;
              _description.text = profile.summary;
            }
            _wage.text = profile.wage.toStringAsFixed(2);
            widget.onChanged();
            setState(() {});
          },
        ),
        const SizedBox(height: 16),
        Text(loc.uiJobDescription2, style: S.body(context).copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        TextField(
          controller: _description,
          minLines: 3,
          maxLines: 5,
          decoration: staffField(
            context,
            hint: 'Describe the role, responsibilities and requirements…',
          ),
          onChanged: (value) {
            draft.description = value;
            widget.onChanged();
          },
        ),
        const SizedBox(height: 16),
        Text(loc.uiContractType, style: S.body(context).copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: draft.contractType,
          decoration: staffField(context),
          items: [
            for (final (id, label) in contractTypeOptions(AppLocalizations.of(context)!))
              DropdownMenuItem(value: id, child: Text(label)),
          ],
          onChanged: (value) {
            draft.contractType = value ?? 'hourly';
            widget.onChanged();
            setState(() {});
          },
        ),
        const SizedBox(height: 16),
        Text(loc.uiWageUsdH, style: S.body(context).copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        TextField(
          controller: _wage,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: staffField(context),
          onChanged: (value) {
            final parsed = double.tryParse(value.replaceAll(',', '.'));
            if (parsed != null && parsed > 0) {
              draft.wage = parsed;
              widget.onChanged();
            }
          },
        ),
      ],
    );
  }
}

class _StepLocation extends StatelessWidget {
  const _StepLocation({required this.draft, required this.onChanged});

  final JobDraft draft;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<StaffingStore>();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Text(loc.uiWorksite2, style: S.body(context).copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        for (final site in worksites) ...[
          InkWell(
            onTap: () {
              draft.locationId = site.id;
              onChanged();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(site.name, style: S.body(context).copyWith(fontWeight: FontWeight.w700)),
                        Text(site.address, style: S.caption(context)),
                      ],
                    ),
                  ),
                  CheckBox(selected: draft.locationId == site.id),
                ],
              ),
            ),
          ),
          const Hairline(),
        ],
        const SizedBox(height: 16),
        Text(loc.uiOnSiteContact, style: S.body(context).copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        for (final contact in store.contacts) ...[
          InkWell(
            onTap: () {
              draft.contactId = contact.id;
              onChanged();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(contact.name, style: S.body(context)),
                        Text(contact.email, style: S.caption(context)),
                      ],
                    ),
                  ),
                  CheckBox(selected: draft.contactId == contact.id),
                ],
              ),
            ),
          ),
          const Hairline(),
        ],
      ],
    );
  }
}

class _StepSchedule extends StatelessWidget {
  const _StepSchedule({required this.onAddShift});

  final VoidCallback onAddShift;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final store = context.watch<StaffingStore>();
    final shifts = store.draft.shifts;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        AddRow(label: loc.uiAddShift, onTap: onAddShift),
        const Hairline(),
        if (shifts.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              loc.uiAddOneOrMoreShifts,
              textAlign: TextAlign.center,
              style: S.caption(context),
            ),
          )
        else
          for (final shift in shifts) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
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
                          '${hhmm(shift.startMin)} – ${hhmm(shift.endMin)} · ${AppLocalizations.of(context)!.shiftWorkers(shift.workers)}',
                          style: S.caption(context),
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
    );
  }
}

class _StepSkills extends StatelessWidget {
  const _StepSkills({required this.draft, required this.onChanged});

  final JobDraft draft;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Text(loc.uiExpertise, style: S.section(context)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final item in expertiseOptions)
              SelectChip(
                label: item,
                selected: draft.expertise.contains(item),
                onTap: () {
                  draft.expertise.contains(item)
                      ? draft.expertise.remove(item)
                      : draft.expertise.add(item);
                  onChanged();
                },
              ),
          ],
        ),
        const SizedBox(height: 22),
        Text(loc.skills, style: S.section(context)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final item in skillOptions)
              SelectChip(
                label: item,
                selected: draft.skills.contains(item),
                onTap: () {
                  draft.skills.contains(item)
                      ? draft.skills.remove(item)
                      : draft.skills.add(item);
                  onChanged();
                },
              ),
          ],
        ),
      ],
    );
  }
}

class _StepCertificates extends StatelessWidget {
  const _StepCertificates({required this.draft, required this.onChanged});

  final JobDraft draft;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Text(
          loc.uiOptionalApplicantsWithoutTheseCan,
          style: S.caption(context),
        ),
        const SizedBox(height: 12),
        for (final item in certificateOptions) ...[
          InkWell(
            onTap: () {
              draft.certificates.contains(item)
                  ? draft.certificates.remove(item)
                  : draft.certificates.add(item);
              onChanged();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                children: [
                  Expanded(child: Text(item, style: S.body(context))),
                  CheckBox(selected: draft.certificates.contains(item)),
                ],
              ),
            ),
          ),
          const Hairline(),
        ],
      ],
    );
  }
}

class _StepDress extends StatelessWidget {
  const _StepDress({required this.draft, required this.onChanged});

  final JobDraft draft;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        for (final option in dressOptions) ...[
          InkWell(
            onTap: () {
              draft.dressId = option.id;
              onChanged();
            },
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Row(
                children: [
                  IconThumb(icon: option.icon),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(option.title, style: S.body(context).copyWith(fontWeight: FontWeight.w700)),
                        Text(option.detail, style: S.caption(context)),
                      ],
                    ),
                  ),
                  CheckBox(selected: draft.dressId == option.id),
                ],
              ),
            ),
          ),
          const Hairline(),
        ],
      ],
    );
  }
}

class _StepStaff extends StatelessWidget {
  const _StepStaff({required this.draft, required this.onChanged});

  final JobDraft draft;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        for (final (id, title, detail) in staffOptions(AppLocalizations.of(context)!)) ...[
          InkWell(
            onTap: () {
              draft.staffSelectionType = id;
              onChanged();
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: draft.staffSelectionType == id ? S.accent : S.line(context),
                  width: draft.staffSelectionType == id ? 2 : 1,
                ),
                color: draft.staffSelectionType == id
                    ? S.accent.withValues(alpha: 0.06)
                    : S.bg(context),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    draft.staffSelectionType == id
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    color: draft.staffSelectionType == id ? S.accent : S.muted(context),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: S.body(context).copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Text(detail, style: S.caption(context)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _StepReview extends StatelessWidget {
  const _StepReview({required this.draft, required this.store});

  final JobDraft draft;
  final StaffingStore store;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final site = store.worksiteById(draft.locationId);
    final dressTitle = draft.dressId.isEmpty
        ? null
        : store.dressById(draft.dressId).title;
    String? staffLabel;
    for (final option in staffOptions(AppLocalizations.of(context)!)) {
      if (option.$1 == draft.staffSelectionType) {
        staffLabel = option.$2;
        break;
      }
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Text(draft.name.isEmpty ? loc.uiUntitledJob : draft.name, style: S.section(context).copyWith(fontSize: 22)),
        if (draft.roles.isNotEmpty) Text(draft.roles.join(' · '), style: S.body(context)),
        if (draft.industry.isNotEmpty) Text(draft.industry, style: S.caption(context)),
        const SizedBox(height: 8),
        Text('${money(draft.wage)}/h · ${contractTypeLabel(AppLocalizations.of(context)!, draft.contractType)}', style: S.caption(context)),
        if (draft.description.trim().isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(draft.description.trim(), style: S.body(context)),
        ],
        const SizedBox(height: 16),
        if (site != null) ...[
          Text(site.name, style: S.body(context).copyWith(fontWeight: FontWeight.w700)),
          Text(site.address, style: S.caption(context)),
        ],
        const SizedBox(height: 12),
        Text(AppLocalizations.of(context)!.scheduleCount(draft.shifts.length), style: S.section(context)),
        for (final shift in draft.shifts)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              '${weekdayShort(shift.date)} ${dayMonth(shift.date)} · ${hhmm(shift.startMin)}–${hhmm(shift.endMin)} · ${AppLocalizations.of(context)!.shiftWorkers(shift.workers)}',
              style: S.caption(context),
            ),
          ),
        if (draft.skills.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(AppLocalizations.of(context)!.skillsList(draft.skills.join(', ')), style: S.caption(context)),
        ],
        if (draft.certificates.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(AppLocalizations.of(context)!.certificatesList(draft.certificates.join(', ')), style: S.caption(context)),
        ],
        if (dressTitle != null) ...[
          const SizedBox(height: 12),
          Text(AppLocalizations.of(context)!.dressList(dressTitle), style: S.caption(context)),
        ],
        if (staffLabel != null) ...[
          const SizedBox(height: 8),
          Text(AppLocalizations.of(context)!.staffingList(staffLabel), style: S.caption(context)),
        ],
      ],
    );
  }
}
