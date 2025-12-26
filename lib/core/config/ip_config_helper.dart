/// IP Configuration Helper
/// 
/// This file helps you quickly switch between different network configurations
/// for development purposes.
/// 
/// HOW TO USE:
/// 1. Find your computer's IP address using:
///    - Windows: Run `ipconfig` in Command Prompt
///    - Mac/Linux: Run `ifconfig` or `ip addr show` in Terminal
/// 
/// 2. Look for "IPv4 Address" under your WiFi adapter
/// 
/// 3. Update the IP address in environment.dart file or use the constants below
/// 
/// 4. Hot restart your Flutter app (Press 'R' in the terminal)

class IPConfigHelper {
  // ==================== COMMON CONFIGURATIONS ====================
  
  /// Use this for physical Android/iOS devices connected to same WiFi network
  /// Replace with your computer's actual WiFi IP address
  static const String physicalDevice = '10.97.246.205:8000';
  
  /// Use this ONLY for Android Emulator running on the same machine
  /// This is a special IP that Android Emulator uses to access host machine
  static const String androidEmulator = '10.0.2.2:8000';
  
  /// Use this ONLY for iOS Simulator running on the same Mac
  static const String iosSimulator = 'localhost:8000';
  
  /// Production server URL
  static const String production = 'https://web-production-0d7b4.up.railway.app';
  
  // ==================== ALTERNATIVE IPs (from your computer) ====================
  // If the primary IP doesn't work, try these alternatives:
  
  static const String alternative1 = '10.2.0.2:8000';
  static const String alternative2 = '172.22.144.1:8000';
  
  // ==================== QUICK REFERENCE ====================
  
  /// Returns the appropriate base URL based on your setup
  /// 
  /// Usage in environment.dart:
  /// ```dart
  /// Environment.development: 'http://${IPConfigHelper.physicalDevice}',
  /// ```
  static String get currentDeviceIP => physicalDevice;
  
  /// Quick test URLs - Open these in your phone's browser to test connectivity
  static String get testUrl => 'http://$physicalDevice/auth/roles';
  static String get testUrlAlt1 => 'http://$alternative1/auth/roles';
  static String get testUrlAlt2 => 'http://$alternative2/auth/roles';
  
  // ==================== DEBUGGING INFORMATION ====================
  
  static const String troubleshootingSteps = '''
  
  TROUBLESHOOTING NETWORK CONNECTION:
  
  1. Check your computer's IP address:
     Windows: Run 'ipconfig' 
     Mac/Linux: Run 'ifconfig'
  
  2. Ensure phone and computer are on same WiFi network
  
  3. Test connection from phone browser:
     Open: http://YOUR_COMPUTER_IP:8000/auth/roles
  
  4. Check if backend is running:
     Run: docker ps
  
  5. Check if port 8000 is accessible:
     Windows: netstat -an | findstr "8000"
     Mac/Linux: netstat -an | grep 8000
  
  6. Disable VPN on phone and computer
  
  7. Check Windows Firewall settings
  
  8. Try alternative IP addresses
  
  For detailed guide, see: TROUBLESHOOTING_NETWORK.md
  ''';
  
  /// Prints helpful network configuration information
  static void printNetworkInfo() {
    print('====================================');
    print('NETWORK CONFIGURATION INFO');
    print('====================================');
    print('Current Device IP: $physicalDevice');
    print('Test URL: $testUrl');
    print('Alternative 1: $alternative1');
    print('Alternative 2: $alternative2');
    print('====================================');
    print('If connection fails, check:');
    print('1. Both devices on same WiFi');
    print('2. Computer IP is correct');
    print('3. Backend Docker is running');
    print('4. Firewall allows port 8000');
    print('====================================');
  }
}

