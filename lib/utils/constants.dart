class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://api.iway.com';
  static const String apiVersion = '/v1';
  
  // App Configuration
  static const String appName = 'I-Way Pickup & Delivery';
  static const String appVersion = '1.0.0';
  
  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userTypeKey = 'user_type';
  static const String fcmTokenKey = 'fcm_token';
  
  // Default Values
  static const int defaultCoins = 50;
  static const double defaultWalletBalance = 0.0;
  static const double defaultOrderAmount = 25.0;
  
  // Timeouts
  static const int apiTimeout = 30000; // 30 seconds
  static const int splashDuration = 3000; // 3 seconds
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
  
  // Pagination
  static const int pageSize = 20;
  static const int maxRetries = 3;
  
  // Status Messages
  static const String loadingMessage = 'Loading...';
  static const String errorMessage = 'Something went wrong';
  static const String successMessage = 'Operation completed successfully';
  
  // Error Messages
  static const String networkError = 'No internet connection';
  static const String serverError = 'Server error occurred';
  static const String authError = 'Authentication failed';
  static const String validationError = 'Please check your input';
  
  // Success Messages
  static const String loginSuccess = 'Login successful';
  static const String registerSuccess = 'Registration successful';
  static const String orderCreated = 'Order created successfully';
  static const String orderUpdated = 'Order updated successfully';
  
  // Order Status Messages
  static const String orderPending = 'Order is pending';
  static const String orderAccepted = 'Order has been accepted';
  static const String orderPickedUp = 'Order has been picked up';
  static const String orderInTransit = 'Order is in transit';
  static const String orderDelivered = 'Order has been delivered';
  static const String orderCancelled = 'Order has been cancelled';
  
  // Payment Messages
  static const String paymentSuccess = 'Payment successful';
  static const String paymentFailed = 'Payment failed';
  static const String paymentPending = 'Payment is pending';
  
  // Location Messages
  static const String locationPermissionDenied = 'Location permission denied';
  static const String locationServiceDisabled = 'Location service is disabled';
  static const String locationError = 'Unable to get location';
  
  // Notification Messages
  static const String notificationPermissionDenied = 'Notification permission denied';
  static const String notificationError = 'Failed to send notification';
  
  // File Upload
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png'];
  
  // Maps Configuration
  static const double defaultZoom = 15.0;
  static const double minZoom = 10.0;
  static const double maxZoom = 20.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Debounce Duration
  static const Duration debounceDuration = Duration(milliseconds: 500);
  
  // Cache Duration
  static const Duration cacheDuration = Duration(hours: 1);
  
  // Retry Configuration
  static const int maxRetryAttempts = 3;
  static const Duration retryDelay = Duration(seconds: 2);
}