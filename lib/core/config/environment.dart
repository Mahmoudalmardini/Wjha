enum Environment {
  development,
  production,
}

class EnvironmentConfig {
  static Environment _environment = Environment.development;
  static final Map<Environment, String> _baseUrls = {
    // IMPORTANT: Update this IP address to match your computer's current network IP
    // To find your IP: Run 'ipconfig' on Windows or 'ifconfig' on Mac/Linux
    // Look for IPv4 Address under your active network adapter (usually WiFi or Ethernet)
    // 
    // For Android Emulator: Use 'http://10.0.2.2:8000'
    // For iOS Simulator: Use 'http://localhost:8000' or 'http://127.0.0.1:8000'
    // For Physical Device on same WiFi: Use your computer's IP (e.g., 'http://192.168.1.6:8000')
    // 
    // Current IP detected: 192.168.1.6 (update if your IP changes)
    Environment.development: 'http://192.168.1.6:8000',  // Update this to your current IP!
    Environment.production: 'https://web-production-0d7b4.up.railway.app',
  };

  static void setEnvironment(Environment env) {
    _environment = env;
  }

  static Environment get environment => _environment;

  static String get baseUrl => _baseUrls[_environment]!;
} 