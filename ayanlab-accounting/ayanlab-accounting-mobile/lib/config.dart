/// Backend ve platform adresleri. Derleme sırasında değiştirilebilir:
///   flutter run --dart-define=API_BASE=http://10.0.2.2:8109 --dart-define=PLATFORM_BASE=http://10.0.2.2:8102
const String apiBase = String.fromEnvironment('API_BASE', defaultValue: 'http://localhost:8109');

/// ayanlab-platform: giriş, kayıt, şifre sıfırlama ve izinler burada (CRM/HRM ile aynı).
const String platformBase = String.fromEnvironment('PLATFORM_BASE', defaultValue: 'http://localhost:8102');

/// Platform kataloğundaki accounting uygulama id'si (apps-catalog.json).
const String appId = 'b7d2c9a4-3e1f-4f6b-9a8e-2c5d7f10a6e3';
const String clientType = 'Mobile';
const String clientLanguage = 'en';
