import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/api/api_client.dart';
import '../../app/data/crm_repo.dart';
import '../../app/models/models.dart';
import '../../app/theme/app_theme.dart';
import '../../app/widgets/kit.dart';
import '../../core/i18n/l10n_context.dart';
import '../../core/l10n/app_localizations.dart';

/// Activity types, in the order the web form shows them. The value is the API code.
const activityTypes = ['TASK', 'CALL', 'MEETING', 'VISIT', 'EVENT', 'OTHER'];
const repeatRules = ['NONE', 'DAILY', 'WEEKLY', 'MONTHLY', 'YEARLY'];

/// Localized label for an activity type code.
String activityKindLabel(AppLocalizations l, String code) => switch (code) {
      'TASK' => l.actKindTask,
      'CALL' => l.actKindCall,
      'MEETING' => l.actKindMeeting,
      'VISIT' => l.actKindVisit,
      'EVENT' => l.actKindEvent,
      _ => l.actKindOther,
    };

String _repeatLabel(AppLocalizations l, String code) => switch (code) {
      'DAILY' => l.actRepeatDaily,
      'WEEKLY' => l.actRepeatWeekly,
      'MONTHLY' => l.actRepeatMonthly,
      'YEARLY' => l.actRepeatYearly,
      _ => l.actRepeatNone,
    };

/// Mirrors the web activity form: type, subject, details, assignees, scheduled start,
/// due date and repeat, record relations, a checklist and a news-feed flag.
class ActivityFormPage extends StatefulWidget {
  const ActivityFormPage({super.key});

  @override
  State<ActivityFormPage> createState() => _ActivityFormPageState();
}

class _ActivityFormPageState extends State<ActivityFormPage> {
  final _form = GlobalKey<FormState>();
  final _subject = TextEditingController();
  final _details = TextEditingController();
  final _newItem = TextEditingController();

  String _kind = 'TASK';
  String _repeat = 'NONE';
  DateTime _scheduled = DateTime.now();
  TimeOfDay? _scheduledTime;
  DateTime _due = DateTime.now();
  bool _publish = false;
  bool _separate = false;

  List<Member> _members = [];
  List<Company> _companies = [];
  List<Contact> _contacts = [];
  final Set<String> _assignees = {};
  final Set<String> _relationKeys = {}; // "COMPANY:id" or "CONTACT:id"
  final List<(String, bool)> _checklist = [];

  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadLookups();
  }

  Future<void> _loadLookups() async {
    try {
      final results = await Future.wait([
        CrmRepo.members().catchError((_) => <Member>[]),
        CrmRepo.companies().catchError((_) => <Company>[]),
        CrmRepo.contacts().catchError((_) => <Contact>[]),
        CrmRepo.me().catchError((_) => <String, dynamic>{}),
      ]);
      if (!mounted) return;
      setState(() {
        _members = results[0] as List<Member>;
        _companies = results[1] as List<Company>;
        _contacts = results[2] as List<Contact>;
        final me = results[3] as Json;
        final myProfile = me['profileId']?.toString();
        if (myProfile != null && myProfile.isNotEmpty) _assignees.add(myProfile);
        _loading = false;
      });
    } on ApiException catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _subject.dispose();
    _details.dispose();
    _newItem.dispose();
    super.dispose();
  }

  String _isoOf(DateTime date, TimeOfDay? time) {
    final d = time == null ? DateTime(date.year, date.month, date.day) : DateTime(date.year, date.month, date.day, time.hour, time.minute);
    return d.toUtc().toIso8601String();
  }

  Future<void> _pickDate(DateTime initial, ValueChanged<DateTime> onPicked) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => onPicked(picked));
  }

  Future<void> _save() async {
    final l = context.l10n;
    if (!_form.currentState!.validate()) return;
    if (_assignees.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.actAssigneeRequired)));
      return;
    }
    setState(() => _saving = true);
    final relations = _relationKeys.map((k) {
      final parts = k.split(':');
      return {'relatedType': parts[0], 'relatedId': parts[1]};
    }).toList();
    final body = <String, dynamic>{
      'kind': _kind,
      'subject': _subject.text.trim(),
      'notes': _details.text.trim().isEmpty ? null : _details.text.trim(),
      'status': 'OPEN',
      'assigneeProfileIds': _assignees.toList(),
      'scheduledStart': _isoOf(_scheduled, _scheduledTime),
      'showTimeOfDay': _scheduledTime != null,
      'dueAt': _isoOf(_due, null),
      'repeatRule': _repeat,
      'relations': relations,
      'createSeparatePerRelation': _separate,
      'checklist': [for (final (text, done) in _checklist) {'text': text, 'done': done}],
      'publishToFeed': _publish,
    };
    try {
      await CrmRepo.createActivities(body);
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _addItem() {
    final text = _newItem.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _checklist.add((text, false));
      _newItem.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFmt = DateFormat.yMd(locale);
    final timeFmt = DateFormat.jm(locale);

    return Scaffold(
      appBar: AppBar(
        title: Text(l.actNewActivity),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(l.save, style: const TextStyle(color: AppColors.brand, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _form,
              child: ListView(
                padding: const EdgeInsets.only(bottom: 40),
                children: [
                  SectionLabel(l.actType),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: DropdownButtonFormField<String>(
                      initialValue: _kind,
                      items: [for (final k in activityTypes) DropdownMenuItem(value: k, child: Text(activityKindLabel(l, k)))],
                      onChanged: (v) => setState(() => _kind = v ?? 'TASK'),
                    ),
                  ),
                  SectionLabel(l.actSubject),
                  FieldRow(
                    controller: _subject,
                    label: l.actSubject,
                    required: true,
                    validator: (v) => (v == null || v.trim().isEmpty) ? l.actSubjectRequired : null,
                  ),
                  FieldRow(controller: _details, label: l.actDetails, maxLines: 4),
                  SectionLabel(l.actAssignedTo),
                  if (_members.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Text(l.actNoMembers, style: const TextStyle(color: AppColors.muted)),
                    ),
                  for (final m in _members.where((m) => m.profileId.isNotEmpty))
                    CheckboxListTile(
                      value: _assignees.contains(m.profileId),
                      title: Text(m.displayName),
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged: (v) => setState(() => v == true ? _assignees.add(m.profileId) : _assignees.remove(m.profileId)),
                    ),
                  SectionLabel(l.actScheduledStart),
                  FormRow(
                    label: l.actScheduledStart,
                    value: _scheduledTime == null
                        ? dateFmt.format(_scheduled)
                        : '${dateFmt.format(_scheduled)} ${timeFmt.format(DateTime(0, 1, 1, _scheduledTime!.hour, _scheduledTime!.minute))}',
                    showChevron: true,
                    onTap: () => _pickDate(_scheduled, (d) => _scheduled = d),
                  ),
                  SwitchRow(
                    label: l.actShowTime,
                    value: _scheduledTime != null,
                    onChanged: (on) async {
                      if (!on) {
                        setState(() => _scheduledTime = null);
                        return;
                      }
                      final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                      if (t != null) setState(() => _scheduledTime = t);
                    },
                  ),
                  SectionLabel(l.actDueDate),
                  FormRow(
                    label: l.actDueDate,
                    value: dateFmt.format(_due),
                    showChevron: true,
                    onTap: () => _pickDate(_due, (d) => _due = d),
                  ),
                  SectionLabel(l.actRepeat),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: DropdownButtonFormField<String>(
                      initialValue: _repeat,
                      items: [for (final r in repeatRules) DropdownMenuItem(value: r, child: Text(_repeatLabel(l, r)))],
                      onChanged: (v) => setState(() => _repeat = v ?? 'NONE'),
                    ),
                  ),
                  SectionLabel(l.actPrimaryRelation),
                  for (final c in _companies)
                    CheckboxListTile(
                      value: _relationKeys.contains('COMPANY:${c.id}'),
                      title: Text(c.name),
                      subtitle: Text(l.actCompanyBadge),
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged: (v) => _toggleRelation('COMPANY:${c.id}', v == true),
                    ),
                  for (final c in _contacts)
                    CheckboxListTile(
                      value: _relationKeys.contains('CONTACT:${c.id}'),
                      title: Text('${c.firstName} ${c.lastName}'.trim()),
                      subtitle: Text(l.actContactBadge),
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged: (v) => _toggleRelation('CONTACT:${c.id}', v == true),
                    ),
                  if (_relationKeys.length > 1)
                    SwitchRow(
                      label: l.actSeparatePerRelation,
                      value: _separate,
                      onChanged: (v) => setState(() => _separate = v),
                    ),
                  SectionLabel(l.actChecklist),
                  for (var i = 0; i < _checklist.length; i++)
                    CheckboxListTile(
                      value: _checklist[i].$2,
                      title: Text(_checklist[i].$1),
                      controlAffinity: ListTileControlAffinity.leading,
                      secondary: IconButton(
                        icon: const Icon(Icons.close, color: AppColors.muted),
                        onPressed: () => setState(() => _checklist.removeAt(i)),
                      ),
                      onChanged: (v) => setState(() => _checklist[i] = (_checklist[i].$1, v == true)),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(children: [
                      Expanded(
                        child: TextField(
                          controller: _newItem,
                          decoration: InputDecoration(hintText: l.actChecklistHint),
                          onSubmitted: (_) => _addItem(),
                        ),
                      ),
                      TextButton(onPressed: _addItem, child: Text(l.actAddItem)),
                    ]),
                  ),
                  SwitchRow(label: l.publishToFeed, value: _publish, onChanged: (v) => setState(() => _publish = v)),
                ],
              ),
            ),
    );
  }

  void _toggleRelation(String key, bool on) {
    setState(() => on ? _relationKeys.add(key) : _relationKeys.remove(key));
  }
}
