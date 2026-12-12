// Domain shapes aligned with docs/06_sistem_tasarimi.md (mock layer).

import '../../core/format/money.dart';

export '../../core/format/money.dart';

enum ShiftType { single, longTerm, interview, anywhere, paidBackup }

enum TimeBlock { morning, afternoon, evening, overnight }

enum AccessState {
  available,
  applied,
  inReview,
  eligible,
  notEligible,
  needsMoreInfo,
}

enum AttireStatus { none, waiting, approved, rejected, moreInfo }

enum BookingStatus {
  booked,
  pendingEmployer,
  checkedIn,
  cancelledByWorker,
  cancelledByEmployer,
  completed,
  noShow,
}

enum OnboardingStepStatus { pending, submitted, approved, rejected }

class OnboardingStep {
  const OnboardingStep({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
  });

  final String id;
  final String title;
  final String description;
  final OnboardingStepStatus status;
}

class WorkerShift {
  const WorkerShift({
    required this.id,
    required this.position,
    required this.positionId,
    required this.employer,
    required this.location,
    required this.startsAt,
    required this.endsAt,
    required this.hourlyCents,
    required this.totalCents,
    required this.shiftType,
    required this.requiresApproval,
    required this.miles,
    required this.attire,
    required this.groomingRules,
    required this.duties,
    required this.prerequisites,
    required this.rating,
    required this.ratingCount,
    required this.cancelPolicy,
    required this.missingSteps,
  });

  final String id;
  final String position;
  final String positionId;
  final String employer;
  final String location;
  final DateTime startsAt;
  final DateTime endsAt;
  final int hourlyCents;
  final int totalCents;
  final ShiftType shiftType;
  final bool requiresApproval;
  final double miles;
  final List<String> attire;
  final List<String> groomingRules;
  final List<String> duties;
  final List<String> prerequisites;
  final double rating;
  final int ratingCount;
  final String cancelPolicy;
  final List<String> missingSteps;

  TimeBlock get timeBlock {
    final h = startsAt.hour;
    if (h >= 5 && h < 12) return TimeBlock.morning;
    if (h >= 12 && h < 17) return TimeBlock.afternoon;
    if (h >= 17 && h < 22) return TimeBlock.evening;
    return TimeBlock.overnight;
  }
}

class WorkerBooking {
  WorkerBooking({
    required this.id,
    required this.shiftId,
    required this.status,
    this.priorityPenalty = false,
    this.cancelledAt,
  });

  final String id;
  final String shiftId;
  BookingStatus status;
  bool priorityPenalty;
  DateTime? cancelledAt;
}

class WorkerJob {
  const WorkerJob({
    required this.id,
    required this.title,
    required this.employer,
    required this.location,
    required this.employmentType,
    required this.postedAt,
    required this.miles,
    required this.isInterview,
    required this.easyApply,
    this.applied = false,
  });

  final String id;
  final String title;
  final String employer;
  final String location;
  final String employmentType;
  final DateTime postedAt;
  final double miles;
  final bool isInterview;
  final bool easyApply;
  final bool applied;
}

class PositionAccess {
  const PositionAccess({
    required this.positionId,
    required this.name,
    required this.avgHourlyCents,
    required this.state,
    this.reasonCode,
  });

  final String positionId;
  final String name;
  final int avgHourlyCents;
  final AccessState state;
  final String? reasonCode;
}

class RequiredTask {
  const RequiredTask({
    required this.id,
    required this.title,
    required this.done,
    required this.kind,
  });

  final String id;
  final String title;
  final bool done;
  final String kind; // quiz | skill | certificate | attire | onboarding
}

class SkillCategory {
  const SkillCategory({
    required this.id,
    required this.name,
    required this.skillCount,
    this.locked = false,
  });

  final String id;
  final String name;
  final int skillCount;
  final bool locked;
}

class SkillItem {
  const SkillItem({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.tasksCount,
    required this.description,
  });

  final String id;
  final String categoryId;
  final String name;
  final int tasksCount;
  final String description;
}

class QuizItem {
  const QuizItem({
    required this.id,
    required this.group,
    required this.name,
    required this.passScore,
    this.attemptScore,
    this.passed,
  });

  final String id;
  final String group;
  final String name;
  final int passScore;
  final int? attemptScore;
  final bool? passed;
}

class AttireType {
  const AttireType({
    required this.id,
    required this.name,
    required this.description,
    required this.status,
  });

  final String id;
  final String name;
  final String description;
  final AttireStatus status;
}

class WorkerNotification {
  const WorkerNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.deepLink,
    this.read = false,
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final String deepLink;
  final bool read;
}

class ProfileStrengthStep {
  const ProfileStrengthStep({
    required this.id,
    required this.title,
    required this.done,
  });

  final String id;
  final String title;
  final bool done;
}

class EarningsSummary {
  const EarningsSummary({
    required this.monthLabel,
    required this.earnedCents,
    required this.pendingCents,
    required this.incentiveCards,
  });

  final String monthLabel;
  final int earnedCents;
  final int pendingCents;
  final List<IncentiveCard> incentiveCards;
}

class IncentiveCard {
  const IncentiveCard({
    required this.title,
    required this.subtitle,
    required this.cta,
  });

  final String title;
  final String subtitle;
  final String cta;
}


String formatHourly(int cents) => '${formatMoney(cents)}/hr';
