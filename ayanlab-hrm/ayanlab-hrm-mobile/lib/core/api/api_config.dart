/// HRM API connection for mobile. Prefer mocks until platform auth is wired.
class ApiConfig {
  ApiConfig._();

  /// Override at build time: `--dart-define=HRM_API_BASE=http://10.0.2.2:8104/hrm/api`
  static const baseUrl = String.fromEnvironment(
    'HRM_API_BASE',
    defaultValue: 'http://localhost:8104/hrm/api',
  );

  /// Platform identity API host (no trailing path). Refresh/login live under `/core/api`.
  /// `--dart-define=PLATFORM_API_BASE=http://10.0.2.2:8102`
  static const platformBaseUrl = String.fromEnvironment(
    'PLATFORM_API_BASE',
    defaultValue: 'http://localhost:8102',
  );

  /// `--dart-define=HRM_USE_REMOTE=true` for demo/dev against HRM backend.
  /// Offline seed remains the default when unset.
  static const useRemote = bool.fromEnvironment(
    'HRM_USE_REMOTE',
    defaultValue: false,
  );

  static const appId = String.fromEnvironment(
    'HRM_APP_ID',
    defaultValue: 'f01ae844-85fd-48a0-90ed-8bdd7e0e48a6',
  );
}
