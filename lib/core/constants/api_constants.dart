class ApiConstants {
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String apiKey = '9da25e7754b834e57062aafc2dc52cff';
  
  static String weatherByLocation(double lat, double lon) => 
    '/weather?lat=$lat&lon=$lon&appid=$apiKey&units=metric';

  static String weatherByCity(String city) => 
    '/weather?q=$city&appid=$apiKey&units=metric';
}
