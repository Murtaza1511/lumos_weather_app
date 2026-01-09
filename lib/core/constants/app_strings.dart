class AppStrings {
  // App General
  static const String appName = 'Lumos Weather App';
  
  // Weather Info Labels
  static const String feelsLike = 'Feels Like';
  static const String humidity = 'Humidity';
  static const String wind = 'Wind';
  static const String condition = 'Condition';
  static const String currentLocation = 'Current Location';
  
  // Error Messages
  static const String locationDisabled = 'Location services are disabled.';
  static const String locationDenied = 'Location permissions are denied';
  static const String locationPermanentlyDenied = 'Location permissions are permanently denied, we cannot request permissions.';
  static String failedToFetchWeather = 'Failed to fetch weather';
  static const String cityNotFound = 'City not found';
  static const String unknownError = 'Unknown error occurred';
  static const String unexpectedError = 'An unexpected error occurred';
  static const String serverError = 'Server error';
  
  // UI Actions/Labels
  static const String tryAgain = 'Try Again';
  static const String refreshing = 'Refreshing...';
  static const String searchCity = 'Search city...';
  static const String oopsCityNotFound = 'Oops! City Not Found';
  static const String somethingWentWrong = 'Something went wrong';
  static const String citySearchErrorDescription = 'We couldn\'t find the city you searched for. Please check the spelling and try again.';
  static const String tryCurrentLocation = 'Try Current Location';
}
