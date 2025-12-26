enum Environment {
  development,
  production,
}

class EnvironmentConfig {
  static Environment _environment = Environment.development;
  static final Map<Environment, String> _baseUrls = {
    // Use your computer's WiFi IP address for physical devices on same Wi-Fi
    // Common IP: Check with 'ipconfig' on Windows or 'ifconfig' on Mac/Linux
    // Use 10.0.2.2 for Android Emulator
    // Use localhost for iOS Simulator
    Environment.development: 'http://192.168.1.13:8000',  // Updated to your computer's current network IP
    Environment.production: 'https://web-production-0d7b4.up.railway.app',
  };

  static void setEnvironment(Environment env) {
    _environment = env;
  }

  static Environment get environment => _environment;

  static String get baseUrl => _baseUrls[_environment]!;
} 