class AppConstants {
  static const String appName = 'Movie Explorer';
  static const String appVersion = '1.0.0';
  
  // Design constants
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 12.0;
  static const double defaultIconSize = 24.0;
  
  // Animation durations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration splashDuration = Duration(seconds: 2);
  
  // Local storage keys
  static const String keyFirstLaunch = 'first_launch';
  static const String keyFavoriteMovies = 'favorite_movies';
  static const String keyBookings = 'bookings';
  
  // Seat configuration
  static const int maxSeatsPerBooking = 8;
  static const double ticketPrice = 12.99;
  
  // Theater information
  static const String theaterName = 'Cineplex Premium';
  static const String screenType = 'IMAX';
}