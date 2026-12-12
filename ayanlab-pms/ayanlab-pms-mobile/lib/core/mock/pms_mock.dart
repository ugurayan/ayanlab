import 'package:flutter/material.dart';

/// PMS mock store — no HTTP; mirrors web `mockDb` themes (TR HOA + rental).
class PmsMock {
  PmsMock._();
  static final instance = PmsMock._();

  String atsCode = '4829103746';

  final List<MockDue> dues = [
    const MockDue(
      month: 'Mart 2026',
      amountTry: 4250,
      status: DueStatus.overdue,
      breakdown: 'Aidat 3.200 · Isınma 650 · Su 400',
    ),
    const MockDue(
      month: 'Şubat 2026',
      amountTry: 4180,
      status: DueStatus.paid,
      breakdown: 'Aidat 3.200 · Isınma 580 · Su 400',
    ),
  ];

  final List<MockWorkOrder> workOrders = [
    const MockWorkOrder(
      id: 'WO-1042',
      title: 'Banyo su kaçağı — Daire 12B',
      property: 'Panorama Rezidans',
      status: WorkOrderStatus.inProgress,
      priority: 'Yüksek',
      assignee: 'Atlas Tesisat',
    ),
    const MockWorkOrder(
      id: 'WO-1038',
      title: 'Asansör aydınlatma arızası',
      property: 'Yeşil Vadi Sitesi',
      status: WorkOrderStatus.open,
      priority: 'Orta',
      assignee: '—',
    ),
    const MockWorkOrder(
      id: 'WO-1031',
      title: 'Kapı otomatı kalibrasyon',
      property: 'Panorama Rezidans',
      status: WorkOrderStatus.scheduled,
      priority: 'Düşük',
      assignee: 'Site güvenlik',
    ),
  ];

  final List<MockViolation> violations = [
    const MockViolation(
      id: 'V-220',
      unit: '12B',
      rule: 'Balkonda kurutma',
      fineTry: 850,
      status: 'Açık',
    ),
    const MockViolation(
      id: 'V-215',
      unit: '8A',
      rule: 'Gürültü (22:30)',
      fineTry: 1200,
      status: 'Ödeme bekliyor',
    ),
  ];

  final List<MockApproval> approvals = [
    const MockApproval(
      id: 'AR-18',
      type: 'Mimari onay',
      unit: '5C',
      summary: 'Mutfak tezgahı değişimi',
      submitted: '2 gün önce',
    ),
    const MockApproval(
      id: 'EFT-44',
      type: 'EFT onayı',
      unit: '—',
      summary: '₺18.400 vendor ödemesi',
      submitted: 'Bugün',
    ),
    const MockApproval(
      id: 'V-220',
      type: 'İhtar onayı',
      unit: '12B',
      summary: 'Balkon kurutma ihtarı',
      submitted: 'Dün',
    ),
  ];

  final List<MockPatrolCheckpoint> patrolRoute = [
    const MockPatrolCheckpoint(
      name: 'Ana giriş — turnike',
      status: CheckpointStatus.done,
      note: '10:02 QR',
    ),
    const MockPatrolCheckpoint(
      name: 'Otopark B2',
      status: CheckpointStatus.done,
      note: '10:18 foto',
    ),
    const MockPatrolCheckpoint(
      name: 'Çocuk parkı',
      status: CheckpointStatus.pending,
      note: '—',
    ),
    const MockPatrolCheckpoint(
      name: 'Jeneratör odası',
      status: CheckpointStatus.pending,
      note: '—',
    ),
  ];

  final List<MockParcel> parcels = [
    const MockParcel(
      carrier: 'Yurtiçi',
      tracking: 'YK78299102',
      locker: 'Koli dolabı A3',
      arrived: 'Bugün 14:20',
    ),
    const MockParcel(
      carrier: 'MNG',
      tracking: 'MNG4492011',
      locker: 'Güvenlik',
      arrived: 'Dün',
    ),
  ];

  final List<MockAnnouncement> announcements = [
    const MockAnnouncement(
      title: 'Genel kurul 28 Mart',
      body: 'Salon katı, 19:00. Gündem: bütçe ve asansör yenileme.',
      time: '3 saat önce',
    ),
    const MockAnnouncement(
      title: 'Su kesintisi',
      body: 'Yarın 09:00–12:00 ana şebeke bakımı.',
      time: 'Dün',
    ),
  ];

  List<MockNotification> notificationsFor(PmsPersona persona) {
    switch (persona.family) {
      case PmsFamily.manager:
        return const [
          MockNotification(
            title: '3 onay bekliyor',
            body: 'Mimari + EFT + ihtar',
            time: 'Şimdi',
          ),
          MockNotification(
            title: 'Banka eşleşmesi',
            body: '4 işlem eşleşmedi',
            time: '1 saat önce',
          ),
          MockNotification(
            title: 'Geciken WO',
            body: 'WO-1042 SLA aşıldı',
            time: 'Bugün',
            unread: false,
          ),
        ];
      case PmsFamily.resident:
        return const [
          MockNotification(
            title: 'Aidat hatırlatma',
            body: 'Mart aidatı ₺4.250 — gecikmiş',
            time: 'Şimdi',
          ),
          MockNotification(
            title: 'Kargo geldi',
            body: 'Yurtiçi — dolap A3',
            time: 'Bugün',
          ),
          MockNotification(
            title: 'Duyuru',
            body: 'Genel kurul 28 Mart',
            time: 'Dün',
            unread: false,
          ),
        ];
      case PmsFamily.field:
        return const [
          MockNotification(
            title: 'Yeni iş emri',
            body: 'WO-1038 atandı',
            time: 'Şimdi',
          ),
          MockNotification(
            title: 'Tur kontrol',
            body: '2 checkpoint kaldı',
            time: '30 dk önce',
          ),
        ];
    }
  }

  void refreshAts() {
    final n = DateTime.now().millisecondsSinceEpoch % 10000000000;
    atsCode = n.toString().padLeft(10, '0');
  }
}

/// Experience families: decide the dashboard, FAB and default menus.
enum PmsFamily { manager, resident, field }

/// Buildium-aligned personas. Ids match the web app and the platform ipms roles.
enum PmsPersona {
  organizationAdministrator,
  propertyManager,
  leasingAgent,
  accountant,
  communityAssociationManager,
  maintenanceOrganization,
  maintenanceStaff,
  vendor,
  propertyOwner,
  tenant,
  fieldStaff,
}

extension PmsPersonaX on PmsPersona {
  PmsFamily get family {
    switch (this) {
      case PmsPersona.organizationAdministrator:
      case PmsPersona.propertyManager:
      case PmsPersona.leasingAgent:
      case PmsPersona.accountant:
      case PmsPersona.communityAssociationManager:
      case PmsPersona.maintenanceOrganization:
        return PmsFamily.manager;
      case PmsPersona.propertyOwner:
      case PmsPersona.tenant:
        return PmsFamily.resident;
      case PmsPersona.maintenanceStaff:
      case PmsPersona.vendor:
      case PmsPersona.fieldStaff:
        return PmsFamily.field;
    }
  }

  /// Demo login email (same accounts as the web app's demoAccounts.ts).
  String get email {
    switch (this) {
      case PmsPersona.organizationAdministrator:
        return 'orgadmin@demo.ayanlab';
      case PmsPersona.propertyManager:
        return 'pm@demo.ayanlab';
      case PmsPersona.leasingAgent:
        return 'leasing@demo.ayanlab';
      case PmsPersona.accountant:
        return 'accountant@demo.ayanlab';
      case PmsPersona.communityAssociationManager:
        return 'association@demo.ayanlab';
      case PmsPersona.maintenanceOrganization:
        return 'maintenance@demo.ayanlab';
      case PmsPersona.maintenanceStaff:
        return 'worker@demo.ayanlab';
      case PmsPersona.vendor:
        return 'vendor@demo.ayanlab';
      case PmsPersona.propertyOwner:
        return 'owner@demo.ayanlab';
      case PmsPersona.tenant:
        return 'tenant@demo.ayanlab';
      case PmsPersona.fieldStaff:
        return 'field@demo.ayanlab';
    }
  }

  String get label {
    switch (this) {
      case PmsPersona.organizationAdministrator:
        return 'Kurum yöneticisi';
      case PmsPersona.propertyManager:
        return 'Yönetici (PM)';
      case PmsPersona.leasingAgent:
        return 'Kiralama danışmanı';
      case PmsPersona.accountant:
        return 'Muhasebeci';
      case PmsPersona.communityAssociationManager:
        return 'Site yöneticisi';
      case PmsPersona.maintenanceOrganization:
        return 'Bakım yöneticisi';
      case PmsPersona.maintenanceStaff:
        return 'Bakım personeli';
      case PmsPersona.vendor:
        return 'Tedarikçi';
      case PmsPersona.propertyOwner:
        return 'Mülk sahibi';
      case PmsPersona.tenant:
        return 'Sakin / Kiracı';
      case PmsPersona.fieldStaff:
        return 'Saha ekibi';
    }
  }

  IconData get icon {
    switch (this) {
      case PmsPersona.organizationAdministrator:
      case PmsPersona.propertyManager:
        return Icons.apartment_rounded;
      case PmsPersona.leasingAgent:
        return Icons.key_rounded;
      case PmsPersona.accountant:
        return Icons.calculate_rounded;
      case PmsPersona.communityAssociationManager:
        return Icons.holiday_village_rounded;
      case PmsPersona.maintenanceOrganization:
        return Icons.build_circle_rounded;
      case PmsPersona.maintenanceStaff:
        return Icons.engineering_rounded;
      case PmsPersona.vendor:
        return Icons.storefront_rounded;
      case PmsPersona.propertyOwner:
        return Icons.house_rounded;
      case PmsPersona.tenant:
        return Icons.home_work_rounded;
      case PmsPersona.fieldStaff:
        return Icons.qr_code_scanner_rounded;
    }
  }
}

PmsPersona personaFromEmail(String email) {
  final e = email.trim().toLowerCase();
  for (final p in PmsPersona.values) {
    if (p.email == e) return p;
  }
  return PmsPersona.propertyManager;
}

enum DueStatus { paid, overdue, upcoming }

class MockDue {
  const MockDue({
    required this.month,
    required this.amountTry,
    required this.status,
    required this.breakdown,
  });

  final String month;
  final int amountTry;
  final DueStatus status;
  final String breakdown;
}

enum WorkOrderStatus { open, scheduled, inProgress, done }

class MockWorkOrder {
  const MockWorkOrder({
    required this.id,
    required this.title,
    required this.property,
    required this.status,
    required this.priority,
    required this.assignee,
  });

  final String id;
  final String title;
  final String property;
  final WorkOrderStatus status;
  final String priority;
  final String assignee;
}

class MockViolation {
  const MockViolation({
    required this.id,
    required this.unit,
    required this.rule,
    required this.fineTry,
    required this.status,
  });

  final String id;
  final String unit;
  final String rule;
  final int fineTry;
  final String status;
}

class MockApproval {
  const MockApproval({
    required this.id,
    required this.type,
    required this.unit,
    required this.summary,
    required this.submitted,
  });

  final String id;
  final String type;
  final String unit;
  final String summary;
  final String submitted;
}

enum CheckpointStatus { pending, done }

class MockPatrolCheckpoint {
  const MockPatrolCheckpoint({
    required this.name,
    required this.status,
    required this.note,
  });

  final String name;
  final CheckpointStatus status;
  final String note;
}

class MockParcel {
  const MockParcel({
    required this.carrier,
    required this.tracking,
    required this.locker,
    required this.arrived,
  });

  final String carrier;
  final String tracking;
  final String locker;
  final String arrived;
}

class MockAnnouncement {
  const MockAnnouncement({
    required this.title,
    required this.body,
    required this.time,
  });

  final String title;
  final String body;
  final String time;
}

class MockNotification {
  const MockNotification({
    required this.title,
    required this.body,
    required this.time,
    this.unread = true,
  });

  final String title;
  final String body;
  final String time;
  final bool unread;
}

class PmsModule {
  const PmsModule({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    required this.personas,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final Set<PmsFamily> personas;
}

class MockUser {
  const MockUser({
    required this.name,
    required this.email,
    required this.phone,
    required this.memberSince,
  });

  final String name;
  final String email;
  final String phone;
  final String memberSince;
}

const mockUser = MockUser(
  name: 'Demo PM',
  email: 'pm@demo.ayanlab',
  phone: '+90 555 000 00 00',
  memberSince: '2026-01-01',
);

final demoLogins = <({String email, String password, String label})>[
  (email: 'orgadmin@demo.ayanlab', password: 'password', label: 'Kurum yöneticisi'),
  (email: 'pm@demo.ayanlab', password: 'password', label: 'Yönetici (PM)'),
  (email: 'leasing@demo.ayanlab', password: 'password', label: 'Kiralama danışmanı'),
  (email: 'accountant@demo.ayanlab', password: 'password', label: 'Muhasebeci'),
  (email: 'association@demo.ayanlab', password: 'password', label: 'Site yöneticisi'),
  (email: 'maintenance@demo.ayanlab', password: 'password', label: 'Bakım yöneticisi'),
  (email: 'worker@demo.ayanlab', password: 'password', label: 'Bakım personeli'),
  (email: 'vendor@demo.ayanlab', password: 'password', label: 'Tedarikçi'),
  (email: 'owner@demo.ayanlab', password: 'password', label: 'Mülk sahibi'),
  (email: 'tenant@demo.ayanlab', password: 'password', label: 'Sakin / Kiracı'),
  (email: 'field@demo.ayanlab', password: 'password', label: 'Saha ekibi'),
];
final pmsModules = <PmsModule>[
  PmsModule(
    title: 'Onaylar',
    subtitle: 'Mimari, EFT, ihtar',
    icon: Icons.fact_check_rounded,
    route: '/pms/approvals',
    personas: {PmsFamily.manager},
  ),
  PmsModule(
    title: 'Aidat & borç',
    subtitle: 'Ödeme geçmişi',
    icon: Icons.payments_rounded,
    route: '/pms/dues',
    personas: {PmsFamily.resident, PmsFamily.manager},
  ),
  PmsModule(
    title: 'Bakım / iş emri',
    subtitle: 'Talepler ve SLA',
    icon: Icons.handyman_rounded,
    route: '/pms/maintenance',
    personas: PmsFamily.values.toSet(),
  ),
  PmsModule(
    title: 'İhtarlar',
    subtitle: 'Kural ihlalleri',
    icon: Icons.gavel_rounded,
    route: '/pms/violations',
    personas: {PmsFamily.manager, PmsFamily.resident},
  ),
  PmsModule(
    title: 'Tur kontrol',
    subtitle: 'Checkpoint rotası',
    icon: Icons.route_rounded,
    route: '/pms/patrol',
    personas: {PmsFamily.field, PmsFamily.manager},
  ),
  PmsModule(
    title: 'Kargo',
    subtitle: 'Bekleyen paketler',
    icon: Icons.local_shipping_rounded,
    route: '/pms/parcels',
    personas: {PmsFamily.resident},
  ),
  PmsModule(
    title: 'ATS borç kodu',
    subtitle: '10 haneli sorgu',
    icon: Icons.pin_rounded,
    route: '/pms/ats',
    personas: {PmsFamily.resident},
  ),
  PmsModule(
    title: 'Duyurular',
    subtitle: 'Site haberleri',
    icon: Icons.campaign_rounded,
    route: '/pms/announcements',
    personas: PmsFamily.values.toSet(),
  ),
];