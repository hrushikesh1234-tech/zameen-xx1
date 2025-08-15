class AppConfig {
  static const String appName = 'ZameenX';
  static const String appVersion = '1.0.0';
  static const String targetRegion = 'Lonavala-Pune';
  
  // Firebase Config (to be added after Firebase setup)
  static const String firebaseProjectId = 'zameenx-app';
  
  // Google Maps API Key (to be added)
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';
  
  // App URLs
  static const String privacyPolicyUrl = 'https://zameenx.com/privacy';
  static const String termsOfServiceUrl = 'https://zameenx.com/terms';
  static const String supportEmail = 'support@zameenx.com';
  
  // Pricing
  static const Map<String, int> listingPrices = {
    'basic': 499,
    'premium': 999,
    'featured': 1999,
  };
  
  static const int leadCreditsPrice = 999;
  static const int leadCreditsCount = 10;
}