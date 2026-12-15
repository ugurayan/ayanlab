/// Endpoints and app identity. Override with --dart-define for other environments.
class AppConfig {
  static const crmBase = String.fromEnvironment('CRM_BASE', defaultValue: 'http://localhost:8106');
  static const appId = '5fd9fde7-e513-40fb-9622-9ce3e9699f89';
  static const appKey = 'crm';
  static const clientType = 'Mobile';
  static const language = 'en';

}
