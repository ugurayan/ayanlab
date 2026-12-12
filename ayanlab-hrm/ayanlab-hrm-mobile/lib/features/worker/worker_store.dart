import 'package:flutter/foundation.dart';

import '../../core/api/api_config.dart';
import '../../core/api/hrm_api_clients.dart';
import 'worker_api.dart';
import 'worker_models.dart';

/// Worker domain store — local seed by default; remote when [ApiConfig.useRemote].
class WorkerStore extends ChangeNotifier {
  WorkerStore({WorkerApi? api}) {
    _api = api ?? WorkerApi(HrmApiClients.shared);
    _seed();
    if (ApiConfig.useRemote) {
      // ignore: discarded_futures
      refreshFromApi();
    }
  }

  late final WorkerApi _api;
  String? lastSyncError;
  bool loading = true;
  final List<WorkerShift> shifts = [];
  final List<WorkerBooking> bookings = [];
  final List<WorkerJob> jobs = [];
  final List<PositionAccess> access = [];
  final List<RequiredTask> requiredTasks = [];
  final List<SkillCategory> skillCategories = [];
  final List<SkillItem> skills = [];
  final List<QuizItem> quizzes = [];
  final List<AttireType> attireTypes = [];
  final List<WorkerNotification> notifications = [];
  final List<ProfileStrengthStep> profileSteps = [];
  final List<OnboardingStep> onboardingSteps = [];
  final List<Map<String, String>> businessSuggestions = [];
  bool deletionRequested = false;
  EarningsSummary? earnings;

  // Filters
  final Set<String> selectedPositionIds = {};
  final Set<ShiftType> selectedShiftTypes = {};
  final Set<TimeBlock> selectedTimeBlocks = {};
  double maxMiles = 50;
  DateTime? filterFrom;
  DateTime? filterTo;

  // Jobs filters
  bool jobsInterviewsOnly = false;
  bool jobsEasyApplyOnly = false;
  final Set<String> employmentTypes = {};
  String applicationsFilter = 'recent'; // recent | past

  void _seed() {
    final now = DateTime.now();
    shifts.addAll([
      WorkerShift(
        id: 'sh-1',
        position: 'Barista',
        positionId: 'pos-barista',
        employer: 'Ayan Kitchen',
        location: 'New York · 5th Avenue',
        startsAt: DateTime(now.year, now.month, now.day, 9),
        endsAt: DateTime(now.year, now.month, now.day, 17),
        hourlyCents: 2800,
        totalCents: 22400,
        shiftType: ShiftType.single,
        requiresApproval: true,
        miles: 3.2,
        attire: const [
          'Black shirt',
          'Black pants',
          'Black non-slip shoes',
        ],
        groomingRules: const [
          'No open-toed shoes',
          'Hair tied back',
          'Minimal jewelry',
        ],
        duties: const [
          'Prepare espresso drinks',
          'Keep counter clean',
          'Greet guests',
        ],
        prerequisites: const [
          'W-2 onboarding',
          'Success guide',
          'Attire upload (optional)',
          'Identity verification',
          'Schedule call with coach',
        ],
        rating: 4.87,
        ratingCount: 100,
        cancelPolicy:
            'Canceling within 24 hours of start may lower your priority for future shifts.',
        missingSteps: const [
          'Take a screening call to unlock advanced positions.',
        ],
      ),
      WorkerShift(
        id: 'sh-2',
        position: 'Waiter / Waitress',
        positionId: 'pos-waiter',
        employer: 'Lake Bistro',
        location: 'Chicago · Lincoln Park',
        startsAt: DateTime(now.year, now.month, now.day + 1, 17),
        endsAt: DateTime(now.year, now.month, now.day + 1, 23),
        hourlyCents: 2600,
        totalCents: 15600,
        shiftType: ShiftType.single,
        requiresApproval: false,
        miles: 5.1,
        attire: const ['Black bistro', 'Black non-slip shoes'],
        groomingRules: const ['Clean shave or neat beard'],
        duties: const ['Serve tables', 'Run food', 'Side work'],
        prerequisites: const ['Attire upload'],
        rating: 4.6,
        ratingCount: 42,
        cancelPolicy: 'Free cancel until 24 hours before start.',
        missingSteps: const [],
      ),
      WorkerShift(
        id: 'sh-3',
        position: 'Kitchen porter',
        positionId: 'pos-porter',
        employer: 'Central Hotel',
        location: 'Austin · Downtown',
        startsAt: DateTime(now.year, now.month, now.day + 2, 10),
        endsAt: DateTime(now.year, now.month, now.day + 2, 18),
        hourlyCents: 2400,
        totalCents: 19200,
        shiftType: ShiftType.longTerm,
        requiresApproval: true,
        miles: 18,
        attire: const ['Chef Uniform'],
        groomingRules: const ['Closed-toe shoes only'],
        duties: const ['Dishwashing', 'Floor cleaning'],
        prerequisites: const ['Kitchen safety quiz'],
        rating: 4.4,
        ratingCount: 18,
        cancelPolicy: 'Priority penalty if cancel < 24h.',
        missingSteps: const ['Complete kitchen safety quiz'],
      ),
      WorkerShift(
        id: 'sh-4',
        position: 'Bartender',
        positionId: 'pos-bartender',
        employer: 'Night Owl',
        location: 'Los Angeles · Downtown',
        startsAt: DateTime(now.year, now.month, now.day, 22),
        endsAt: DateTime(now.year, now.month, now.day + 1, 3),
        hourlyCents: 3200,
        totalCents: 16000,
        shiftType: ShiftType.single,
        requiresApproval: true,
        miles: 4.0,
        attire: const ['Black clothes', 'Black non-slip shoes'],
        groomingRules: const ['Professional appearance'],
        duties: const ['Mix cocktails', 'Cash handling'],
        prerequisites: const ['Alcohol certificate', 'Bartender quiz'],
        rating: 4.9,
        ratingCount: 210,
        cancelPolicy: 'Cancel policy applies within 24h.',
        missingSteps: const ['Upload alcohol certificate'],
      ),
    ]);

    jobs.addAll([
      WorkerJob(
        id: 'job-1',
        title: 'Line Cook — evenings',
        employer: 'Ayan Kitchen',
        location: 'San Francisco',
        employmentType: 'Part-Time',
        postedAt: now.subtract(const Duration(hours: 6)),
        miles: 4,
        isInterview: false,
        easyApply: true,
      ),
      WorkerJob(
        id: 'job-2',
        title: 'Banquet Captain (interview)',
        employer: 'Grand Hall',
        location: 'Houston',
        employmentType: 'Full-Time',
        postedAt: now.subtract(const Duration(days: 2)),
        miles: 55,
        isInterview: true,
        easyApply: false,
      ),
      WorkerJob(
        id: 'job-3',
        title: 'Warehouse Associate',
        employer: 'LogiCo',
        location: 'Dietikon',
        employmentType: 'Contract',
        postedAt: now.subtract(const Duration(days: 5)),
        miles: 12,
        isInterview: false,
        easyApply: true,
        applied: true,
      ),
    ]);

    access.addAll(const [
      PositionAccess(
        positionId: 'pos-barista',
        name: 'Barista',
        avgHourlyCents: 2750,
        state: AccessState.eligible,
      ),
      PositionAccess(
        positionId: 'pos-waiter',
        name: 'Waiter / Waitress',
        avgHourlyCents: 2550,
        state: AccessState.available,
      ),
      PositionAccess(
        positionId: 'pos-bartender',
        name: 'Bartender',
        avgHourlyCents: 3100,
        state: AccessState.inReview,
      ),
      PositionAccess(
        positionId: 'pos-security',
        name: 'Security',
        avgHourlyCents: 2154,
        state: AccessState.notEligible,
        reasonCode: 'CERT_EXPIRED',
      ),
      PositionAccess(
        positionId: 'pos-prep',
        name: 'Prep Cook',
        avgHourlyCents: 2341,
        state: AccessState.available,
      ),
    ]);

    requiredTasks.addAll(const [
      RequiredTask(
        id: 'rt-1',
        title: 'Take Barista Overview quiz',
        done: true,
        kind: 'quiz',
      ),
      RequiredTask(
        id: 'rt-2',
        title: 'Upload black attire photo',
        done: false,
        kind: 'attire',
      ),
      RequiredTask(
        id: 'rt-3',
        title: 'Complete beverage garnish skill',
        done: false,
        kind: 'skill',
      ),
      RequiredTask(
        id: 'rt-4',
        title: 'Add alcohol certificate',
        done: false,
        kind: 'certificate',
      ),
    ]);

    skillCategories.addAll(const [
      SkillCategory(id: 'sc-bev', name: 'Beverage service', skillCount: 22),
      SkillCategory(
        id: 'sc-clean',
        name: 'Cleaning and maintenance',
        skillCount: 47,
      ),
      SkillCategory(
        id: 'sc-dining',
        name: 'Dining and customer service',
        skillCount: 15,
      ),
      SkillCategory(
        id: 'sc-entry',
        name: 'Entry-level operations',
        skillCount: 49,
      ),
      SkillCategory(
        id: 'sc-food',
        name: 'Food preparation, cooking, and kitchen support',
        skillCount: 30,
        locked: true,
      ),
      SkillCategory(
        id: 'sc-wh',
        name: 'Warehouse and logistics',
        skillCount: 16,
      ),
    ]);

    skills.addAll(const [
      SkillItem(
        id: 'sk-keg',
        categoryId: 'sc-bev',
        name: 'Ability to tap a keg',
        tasksCount: 2,
        description: 'Demonstrate safe keg tapping and CO2 awareness.',
      ),
      SkillItem(
        id: 'sk-garnish',
        categoryId: 'sc-bev',
        name: 'Beverage garnish knowledge',
        tasksCount: 2,
        description: 'Identify and prepare common cocktail garnishes.',
      ),
      SkillItem(
        id: 'sk-espresso',
        categoryId: 'sc-bev',
        name: 'Espresso recipe knowledge',
        tasksCount: 2,
        description: 'Pull consistent espresso shots to standard.',
      ),
    ]);

    quizzes.addAll(const [
      QuizItem(
        id: 'qz-1',
        group: 'Barista',
        name: 'Coffee-based Drinks',
        passScore: 80,
        attemptScore: 90,
        passed: true,
      ),
      QuizItem(
        id: 'qz-2',
        group: 'Barista',
        name: 'Barista Overview',
        passScore: 75,
      ),
      QuizItem(
        id: 'qz-3',
        group: 'Bartender',
        name: 'Cocktail Tools',
        passScore: 80,
      ),
      QuizItem(
        id: 'qz-4',
        group: 'Dishwasher',
        name: 'Automatic Dishwasher',
        passScore: 70,
      ),
    ]);

    attireTypes.addAll(const [
      AttireType(
        id: 'at-bistro',
        name: 'Black bistro',
        description:
            'Pressed black dress shirt, black slacks, black dress shoes, black belt, black tie',
        status: AttireStatus.waiting,
      ),
      AttireType(
        id: 'at-black',
        name: 'Black clothes',
        description: 'All-black top and bottoms, closed-toe shoes',
        status: AttireStatus.approved,
      ),
      AttireType(
        id: 'at-casual',
        name: 'Business casual',
        description:
            'Khaki or cotton pants, polo or button-down long sleeved shirt',
        status: AttireStatus.none,
      ),
      AttireType(
        id: 'at-chef',
        name: 'Chef Uniform',
        description: 'Chef coat, black chef pants, black non-slip shoes',
        status: AttireStatus.rejected,
      ),
    ]);

    notifications.addAll([
      WorkerNotification(
        id: 'n-1',
        title: 'Barista',
        body: 'Good news! You\'ve been approved to work Barista shifts.',
        createdAt: now.subtract(const Duration(minutes: 1)),
        deepLink: '/my-work/access',
      ),
      WorkerNotification(
        id: 'n-2',
        title: 'Field Auditor',
        body: 'Attire photo needs more info. Please re-upload.',
        createdAt: now.subtract(const Duration(days: 3)),
        deepLink: '/attire',
        read: true,
      ),
      WorkerNotification(
        id: 'n-3',
        title: 'Photographer',
        body: 'New shifts matching your profile were published.',
        createdAt: now.subtract(const Duration(days: 3)),
        deepLink: '/shifts',
      ),
    ]);

    profileSteps.addAll(const [
      ProfileStrengthStep(id: 'ps-bday', title: 'Enter birthday', done: true),
      ProfileStrengthStep(
        id: 'ps-exp',
        title: 'Add work experience',
        done: false,
      ),
      ProfileStrengthStep(
        id: 'ps-verify',
        title: 'Verify employment',
        done: false,
      ),
      ProfileStrengthStep(id: 'ps-quiz', title: 'Complete quiz', done: false),
      ProfileStrengthStep(
        id: 'ps-photo',
        title: 'Add profile photo',
        done: true,
      ),
      ProfileStrengthStep(
        id: 'ps-vol',
        title: 'Voluntary self-identification',
        done: false,
      ),
      ProfileStrengthStep(
        id: 'ps-skill',
        title: 'Complete skill assessment',
        done: false,
      ),
    ]);

    earnings = const EarningsSummary(
      monthLabel: 'December 2026',
      earnedCents: 0,
      pendingCents: 0,
      incentiveCards: [
        IncentiveCard(
          title: 'Earn Top Pro points',
          subtitle: 'Complete shifts to climb tiers.',
          cta: 'Earn 50 Top Pro points',
        ),
        IncentiveCard(
          title: 'Refer businesses',
          subtitle: 'Earn rewards when businesses join.',
          cta: 'Refer a business',
        ),
        IncentiveCard(
          title: 'Contribute a business',
          subtitle: 'Suggest a workplace for the team to review.',
          cta: 'Contribute now',
        ),
        IncentiveCard(
          title: 'Unlock higher-pay roles',
          subtitle: 'Finish onboarding paperwork (market pack optional).',
          cta: 'Start onboarding',
        ),
      ],
    );

    onboardingSteps.addAll(const [
      OnboardingStep(
        id: 'ob-id',
        title: 'Identity attestation',
        description: 'Confirm legal work eligibility (self-attestation).',
        status: OnboardingStepStatus.approved,
      ),
      OnboardingStep(
        id: 'ob-tax',
        title: 'Tax / payout info',
        description: 'Display-only stub — no payment provider in MVP.',
        status: OnboardingStepStatus.pending,
      ),
      OnboardingStep(
        id: 'ob-emergency',
        title: 'Emergency contact',
        description: 'Name and phone for emergencies.',
        status: OnboardingStepStatus.pending,
      ),
    ]);

    // Seed bookings so My shifts shows check-in state (M3-33).
    bookings.add(
      WorkerBooking(
        id: 'bk-seed-1',
        shiftId: 'sh-2',
        status: BookingStatus.booked,
      ),
    );
    bookings.add(
      WorkerBooking(
        id: 'bk-seed-2',
        shiftId: 'sh-1',
        status: BookingStatus.checkedIn,
      ),
    );

    if (!ApiConfig.useRemote) {
      Future<void>.delayed(const Duration(milliseconds: 650), () {
        loading = false;
        notifyListeners();
      });
    }
  }

  /// Pulls shifts/bookings/earnings/onboarding/access from HRM (no-op when remote off).
  Future<void> refreshFromApi() async {
    if (!_api.enabled) return;
    loading = true;
    lastSyncError = null;
    notifyListeners();
    try {
      final remoteShifts = await _api.listShifts();
      if (remoteShifts.isNotEmpty) {
        shifts
          ..clear()
          ..addAll(remoteShifts.map(_mapShift).whereType<WorkerShift>());
      }
      final remoteBookings = await _api.myBookings();
      if (remoteBookings.isNotEmpty) {
        bookings
          ..clear()
          ..addAll(remoteBookings.map(_mapBooking).whereType<WorkerBooking>());
      }
      final earn = await _api.earnings();
      if (earn != null) {
        earnings = _mapEarnings(earn) ?? earnings;
      }
      final remoteOnboarding = await _api.onboarding();
      if (remoteOnboarding.isNotEmpty) {
        onboardingSteps
          ..clear()
          ..addAll(
            remoteOnboarding.map(_mapOnboarding).whereType<OnboardingStep>(),
          );
      }
      final remoteAccess = await _api.positionAccess();
      if (remoteAccess.isNotEmpty) {
        access
          ..clear()
          ..addAll(remoteAccess.map(_mapAccess).whereType<PositionAccess>());
      }
    } catch (e) {
      lastSyncError = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  WorkerShift? _mapShift(Map<String, dynamic> row) {
    final id = row['id']?.toString();
    if (id == null) return null;
    final starts =
        DateTime.tryParse(row['startsAt']?.toString() ?? '') ?? DateTime.now();
    final ends = DateTime.tryParse(row['endsAt']?.toString() ?? '') ??
        starts.add(const Duration(hours: 4));
    final hourly = (row['hourlyCents'] as num?)?.toInt() ?? 0;
    final total = (row['totalCents'] as num?)?.toInt() ?? hourly * 4;
    final typeRaw = (row['shiftType']?.toString() ?? 'single').toLowerCase();
    final shiftType = switch (typeRaw) {
      'long_term' => ShiftType.longTerm,
      'interview' => ShiftType.interview,
      'anywhere' => ShiftType.anywhere,
      'paid_backup' => ShiftType.paidBackup,
      _ => ShiftType.single,
    };
    return WorkerShift(
      id: id,
      position: row['title']?.toString() ?? 'Shift',
      positionId: row['positionId']?.toString() ?? 'pos-remote',
      employer: 'Employer',
      location: row['locationId']?.toString() ?? 'Location',
      startsAt: starts,
      endsAt: ends,
      hourlyCents: hourly,
      totalCents: total,
      shiftType: shiftType,
      requiresApproval: row['requiresApproval'] == true,
      miles: 0,
      attire: const [],
      groomingRules: const [],
      duties: const [],
      prerequisites: const [],
      rating: 4.5,
      ratingCount: 0,
      cancelPolicy: 'Canceling within 24 hours may lower priority.',
      missingSteps: const [],
    );
  }

  WorkerBooking? _mapBooking(Map<String, dynamic> row) {
    final id = row['id']?.toString();
    final shiftId = row['shiftId']?.toString();
    if (id == null || shiftId == null) return null;
    return WorkerBooking(
      id: id,
      shiftId: shiftId,
      status: _bookingStatus(row['status']?.toString()),
      priorityPenalty: row['priorityPenalty'] == true,
    );
  }

  BookingStatus _bookingStatus(String? raw) {
    switch ((raw ?? '').toLowerCase()) {
      case 'pending_employer':
        return BookingStatus.pendingEmployer;
      case 'checked_in':
        return BookingStatus.checkedIn;
      case 'cancelled_by_worker':
        return BookingStatus.cancelledByWorker;
      case 'cancelled_by_employer':
        return BookingStatus.cancelledByEmployer;
      case 'completed':
        return BookingStatus.completed;
      case 'no_show':
        return BookingStatus.noShow;
      default:
        return BookingStatus.booked;
    }
  }

  EarningsSummary? _mapEarnings(Map<String, dynamic> row) {
    final cards = row['cards'];
    final period = cards is Map
        ? (cards['periodEarningsCents'] as num?)?.toInt() ?? 0
        : 0;
    return EarningsSummary(
      monthLabel: row['month']?.toString() ?? 'This month',
      earnedCents: period,
      pendingCents: 0,
      incentiveCards: earnings?.incentiveCards ?? const [],
    );
  }

  OnboardingStep? _mapOnboarding(Map<String, dynamic> row) {
    final code = row['code']?.toString() ?? row['id']?.toString();
    if (code == null) return null;
    final statusRaw = (row['status']?.toString() ?? 'pending').toLowerCase();
    final status = switch (statusRaw) {
      'submitted' => OnboardingStepStatus.submitted,
      'approved' => OnboardingStepStatus.approved,
      'rejected' => OnboardingStepStatus.rejected,
      _ => OnboardingStepStatus.pending,
    };
    return OnboardingStep(
      id: code,
      title: row['title']?.toString() ?? code,
      description: row['description']?.toString() ?? '',
      status: status,
    );
  }

  PositionAccess? _mapAccess(Map<String, dynamic> row) {
    final positionId = row['positionId']?.toString();
    if (positionId == null) return null;
    final stateRaw = (row['state']?.toString() ?? 'available').toLowerCase();
    final state = switch (stateRaw) {
      'applied' => AccessState.applied,
      'in_review' => AccessState.inReview,
      'eligible' => AccessState.eligible,
      'not_eligible' => AccessState.notEligible,
      'needs_more_info' => AccessState.needsMoreInfo,
      _ => AccessState.available,
    };
    return PositionAccess(
      positionId: positionId,
      name: row['name']?.toString() ?? positionId,
      avgHourlyCents: (row['avgHourlyCents'] as num?)?.toInt() ?? 0,
      state: state,
    );
  }

  int get profileStrengthPercent {
    if (profileSteps.isEmpty) return 0;
    final done = profileSteps.where((s) => s.done).length;
    return ((done / profileSteps.length) * 100).round();
  }

  String get profileStrengthLabel {
    final p = profileStrengthPercent;
    if (p >= 80) return 'Strong';
    if (p >= 50) return 'Good';
    if (p >= 25) return 'Fair';
    return 'Weak';
  }

  Map<AccessState, int> get accessCounts {
    final map = <AccessState, int>{
      for (final s in AccessState.values) s: 0,
    };
    for (final a in access) {
      map[a.state] = (map[a.state] ?? 0) + 1;
    }
    return map;
  }

  List<WorkerShift> get filteredShifts {
    return [
      for (final s in shifts)
        if (_matchesShift(s)) s,
    ];
  }

  bool _matchesShift(WorkerShift s) {
    if (selectedPositionIds.isNotEmpty &&
        !selectedPositionIds.contains(s.positionId)) {
      return false;
    }
    if (selectedShiftTypes.isNotEmpty &&
        !selectedShiftTypes.contains(s.shiftType)) {
      return false;
    }
    if (selectedTimeBlocks.isNotEmpty &&
        !selectedTimeBlocks.contains(s.timeBlock)) {
      return false;
    }
    if (s.miles > maxMiles) return false;
    if (filterFrom != null && s.startsAt.isBefore(filterFrom!)) return false;
    if (filterTo != null && s.startsAt.isAfter(filterTo!)) return false;
    return true;
  }

  List<WorkerJob> openJobs() {
    return [
      for (final j in jobs)
        if (!j.applied && _matchesJob(j)) j,
    ];
  }

  List<WorkerJob> appliedJobs() {
    return [
      for (final j in jobs)
        if (j.applied) j,
    ];
  }

  bool _matchesJob(WorkerJob j) {
    if (jobsInterviewsOnly && !j.isInterview) return false;
    if (jobsEasyApplyOnly && !j.easyApply) return false;
    if (employmentTypes.isNotEmpty &&
        !employmentTypes.contains(j.employmentType)) {
      return false;
    }
    return true;
  }

  WorkerShift? shiftById(String id) {
    for (final s in shifts) {
      if (s.id == id) return s;
    }
    return null;
  }

  bool isBooked(String shiftId) => bookings.any(
        (b) =>
            b.shiftId == shiftId &&
            (b.status == BookingStatus.booked ||
                b.status == BookingStatus.checkedIn ||
                b.status == BookingStatus.pendingEmployer),
      );

  void submitOnboardingStep(String id) {
    final idx = onboardingSteps.indexWhere((s) => s.id == id);
    if (idx < 0) return;
    final s = onboardingSteps[idx];
    onboardingSteps[idx] = OnboardingStep(
      id: s.id,
      title: s.title,
      description: s.description,
      status: OnboardingStepStatus.submitted,
    );
    notifyListeners();
    if (_api.enabled) {
      // ignore: discarded_futures
      _api.submitOnboarding(id).then((_) => refreshFromApi());
    }
  }

  void submitBusinessSuggestion({
    required String name,
    required String address,
    String contact = '',
    String notes = '',
  }) {
    businessSuggestions.add({
      'name': name,
      'address': address,
      'contact': contact,
      'notes': notes,
      'status': 'pending_review',
    });
    notifyListeners();
  }

  void requestAccountDeletion() {
    deletionRequested = true;
    for (final b in bookings) {
      if (b.status == BookingStatus.booked ||
          b.status == BookingStatus.pendingEmployer) {
        b.status = BookingStatus.cancelledByWorker;
        b.cancelledAt = DateTime.now();
        b.priorityPenalty = false;
      }
    }
    notifyListeners();
    if (_api.enabled) {
      // ignore: discarded_futures
      _api.requestAccountDeletion();
    }
  }

  /// Returns null on success, or missing-step message when approval blocked.
  String? bookShift(String shiftId) {
    final shift = shiftById(shiftId);
    if (shift == null) return 'Shift not found';
    if (isBooked(shiftId)) return 'Already booked';
    if (shift.requiresApproval && shift.missingSteps.isNotEmpty) {
      return shift.missingSteps.first;
    }
    if (_api.enabled) {
      // Optimistic local row; API confirms via refresh.
      bookings.add(
        WorkerBooking(
          id: 'bk-pending-$shiftId',
          shiftId: shiftId,
          status: BookingStatus.booked,
        ),
      );
      notifyListeners();
      // ignore: discarded_futures
      _api.bookShift(shiftId).then((_) => refreshFromApi()).catchError((e) {
        lastSyncError = e.toString();
        bookings.removeWhere((b) => b.id == 'bk-pending-$shiftId');
        notifyListeners();
        return null;
      });
      return null;
    }
    bookings.add(
      WorkerBooking(
        id: 'bk-${bookings.length + 1}',
        shiftId: shiftId,
        status: BookingStatus.booked,
      ),
    );
    notifyListeners();
    return null;
  }

  /// Cancels booking. Returns whether priority penalty applied.
  bool cancelBooking(String bookingId) {
    WorkerBooking? b;
    for (final item in bookings) {
      if (item.id == bookingId) {
        b = item;
        break;
      }
    }
    if (b == null) return false;
    final shift = shiftById(b.shiftId);
    final within24 = shift != null &&
        shift.startsAt.difference(DateTime.now()).inHours <= 24;
    b.status = BookingStatus.cancelledByWorker;
    b.cancelledAt = DateTime.now();
    b.priorityPenalty = within24;
    notifyListeners();
    if (_api.enabled) {
      // ignore: discarded_futures
      _api.cancelBooking(bookingId).then((_) => refreshFromApi());
    }
    return within24;
  }

  void applyJob(String jobId) {
    final idx = jobs.indexWhere((j) => j.id == jobId);
    if (idx < 0) return;
    final j = jobs[idx];
    jobs[idx] = WorkerJob(
      id: j.id,
      title: j.title,
      employer: j.employer,
      location: j.location,
      employmentType: j.employmentType,
      postedAt: j.postedAt,
      miles: j.miles,
      isInterview: j.isInterview,
      easyApply: j.easyApply,
      applied: true,
    );
    notifyListeners();
  }

  void setAttireStatus(String attireId, AttireStatus status) {
    final idx = attireTypes.indexWhere((a) => a.id == attireId);
    if (idx < 0) return;
    final a = attireTypes[idx];
    attireTypes[idx] = AttireType(
      id: a.id,
      name: a.name,
      description: a.description,
      status: status,
    );
    notifyListeners();
  }

  QuizItem? attemptQuiz(String quizId, int score) {
    final idx = quizzes.indexWhere((q) => q.id == quizId);
    if (idx < 0) return null;
    final q = quizzes[idx];
    final passed = score >= q.passScore;
    final updated = QuizItem(
      id: q.id,
      group: q.group,
      name: q.name,
      passScore: q.passScore,
      attemptScore: score,
      passed: passed,
    );
    quizzes[idx] = updated;
    notifyListeners();
    return updated;
  }

  void markNotificationRead(String id) {
    final idx = notifications.indexWhere((n) => n.id == id);
    if (idx < 0) return;
    final n = notifications[idx];
    notifications[idx] = WorkerNotification(
      id: n.id,
      title: n.title,
      body: n.body,
      createdAt: n.createdAt,
      deepLink: n.deepLink,
      read: true,
    );
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (var i = 0; i < notifications.length; i++) {
      final n = notifications[i];
      notifications[i] = WorkerNotification(
        id: n.id,
        title: n.title,
        body: n.body,
        createdAt: n.createdAt,
        deepLink: n.deepLink,
        read: true,
      );
    }
    notifyListeners();
  }

  void completeProfileStep(String id) {
    final idx = profileSteps.indexWhere((s) => s.id == id);
    if (idx < 0) return;
    final s = profileSteps[idx];
    profileSteps[idx] = ProfileStrengthStep(
      id: s.id,
      title: s.title,
      done: true,
    );
    notifyListeners();
  }

  void updateShiftFilters({
    Set<String>? positions,
    Set<ShiftType>? types,
    Set<TimeBlock>? blocks,
    double? miles,
    DateTime? from,
    DateTime? to,
    bool clearDates = false,
  }) {
    if (positions != null) {
      selectedPositionIds
        ..clear()
        ..addAll(positions);
    }
    if (types != null) {
      selectedShiftTypes
        ..clear()
        ..addAll(types);
    }
    if (blocks != null) {
      selectedTimeBlocks
        ..clear()
        ..addAll(blocks);
    }
    if (miles != null) maxMiles = miles;
    if (clearDates) {
      filterFrom = null;
      filterTo = null;
    } else {
      if (from != null) filterFrom = from;
      if (to != null) filterTo = to;
    }
    notifyListeners();
  }

  void clearShiftFilters() {
    selectedPositionIds.clear();
    selectedShiftTypes.clear();
    selectedTimeBlocks.clear();
    maxMiles = 50;
    filterFrom = null;
    filterTo = null;
    notifyListeners();
  }

  void setApplicationsFilter(String value) {
    applicationsFilter = value;
    notifyListeners();
  }

  void setJobFilters({
    required bool interviewsOnly,
    required bool easyApplyOnly,
    required Set<String> types,
  }) {
    jobsInterviewsOnly = interviewsOnly;
    jobsEasyApplyOnly = easyApplyOnly;
    employmentTypes
      ..clear()
      ..addAll(types);
    notifyListeners();
  }

  List<WorkerBooking> get upcomingBookings => [
        for (final b in bookings)
          if (b.status == BookingStatus.booked ||
              b.status == BookingStatus.checkedIn ||
              b.status == BookingStatus.pendingEmployer)
            b,
      ];
}
