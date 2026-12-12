/// Endpoints and app identity. Override with --dart-define for other environments.
class AppConfig {
  static const platformBase = String.fromEnvironment('PLATFORM_BASE', defaultValue: 'http://localhost:8102');
  static const crmBase = String.fromEnvironment('CRM_BASE', defaultValue: 'http://localhost:8106');
  static const appId = '5fd9fde7-e513-40fb-9622-9ce3e9699f89';
  static const appKey = 'crm';
  static const clientType = 'Mobile';
  static const language = 'en';

  /// Demo accounts seeded by the CRM backend (reloaded on every backend start).
  static const demoAccounts = <({String label, String email, String role})>[
    (label: 'Company admin', email: 'admin@crm.test', role: 'Organization administrator'),
    (label: 'Sales manager', email: 'manager@crm.test', role: 'Sales manager'),
    (label: 'Finance', email: 'rep2@crm.test', role: 'Finance profile'),
    (label: 'Field sales', email: 'rep@crm.test', role: 'Field sales profile'),
    (label: 'Catalogue', email: 'viewer@crm.test', role: 'Product catalogue profile'),
  ];
  static const demoPassword = 'Demo123!';
}
