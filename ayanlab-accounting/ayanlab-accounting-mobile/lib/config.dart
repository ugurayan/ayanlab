/// Backend adresi. Derleme sırasında değiştirilebilir:
///   flutter run --dart-define=API_BASE=http://10.0.2.2:8109   (Android emülatör)
const String apiBase = String.fromEnvironment('API_BASE', defaultValue: 'http://localhost:8109');
