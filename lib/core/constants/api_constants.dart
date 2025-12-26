import '../config/environment.dart';

class ApiConstants {
  // Base URL
  static String get baseUrl => EnvironmentConfig.baseUrl;
  
  // API Endpoints - Register
  static const String sendVerificationCode = '/auth/send-verification-code';
  static const String verifyCode = '/auth/verify-email';
  static const String completeRegistration = '/auth/register-users';
  
  // API Endpoints - Login
  static const String login = '/api/login';
  static const String logout = '/logout';
  static const String refreshToken = '/auth/refresh';
  static const String authTest = '/auth/test';
  static const String getRoles = '/auth/roles';
  
  // API Endpoints - Forgot Password
  static const String forgotPassword = '/auth/password-reset/request';
  static const String verifyResetCode = '/auth/password-reset/verify-code';
  static const String resetPassword = '/auth/password-reset/reset';
  
  // API Endpoints - Google Auth
  static const String completeProfile = '/auth/complete-profile';
  static const String firebaseGoogleAuth = '/auth/google/firebase';
  
  // API Endpoints - Profile
  static const String profile = '/profile';
  
  // API Endpoints - Community/Home (using real estate endpoints as base)
  // Note: Backend doesn't have unified community endpoint, using real estate endpoints
  static const String communityHome = '/api/v1/realestates-sale';
  
  // API Endpoints - Search
  static const String generalSearch = '/api/search';
  static const String popularSearches = '/api/search/popular';
  static const String recentSearches = '/api/search/recent';
  
  // API Endpoints - Categories
  static const String categories = '/api/categories';
  static const String subcategories = '/api/listings/subcategories';
  
  // API Endpoints - Listings (using actual backend endpoints)
  // Featured, recent, and popular listings use real estate sale endpoint with filters
  static const String featuredListings = '/api/v1/realestates-sale';
  static const String recentListings = '/api/v1/realestates-sale';
  static const String popularListings = '/api/v1/realestates-sale';
  static const String nearbyListings = '/api/v1/realestates-sale';
  static const String similarListings = '/api/v1/realestates-sale/{id}';
  
  // API Endpoints - Real Estate (actual backend endpoints)
  static const String realEstateRent = '/api/v1/realestates-rent';
  static const String realEstateSale = '/api/v1/realestates-sale';
  static const String realEstateRentalsSearch = '/api/v1/realestates-rent';
  static const String realEstateSalesSearch = '/api/v1/realestates-sale';
  static const String realEstateRoomsSearch = '/api/real-estate/rooms/search';
  static const String realEstateInvestmentSearch = '/api/real-estate/investment/search';
  
  // API Endpoints - Vehicles (actual backend endpoints)
  static const String vehicles = '/api/v1/vehicles';
  static const String vehiclesSearch = '/api/v1/vehicles';
  
  // API Endpoints - Services (actual backend endpoints)
  static const String services = '/api/service-ads';
  static const String servicesSearch = '/api/service-ads';
  
  // API Endpoints - Jobs Search
  static const String jobsSearch = '/api/jobs/search';
  
  // Headers
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  
  // Timeouts (in seconds)
  static const int connectTimeout = 50;
  static const int receiveTimeout = 50;
  static const int sendTimeout = 50;
} 