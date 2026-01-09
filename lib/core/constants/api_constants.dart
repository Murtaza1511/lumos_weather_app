import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static String get apiKey => dotenv.get('OPENWEATHER_API_KEY', fallback: '');
  
  static String weatherByLocation(double lat, double lon) => 
    '/weather?lat=$lat&lon=$lon&appid=$apiKey&units=metric';

  static String weatherByCity(String city) => 
    '/weather?q=$city&appid=$apiKey&units=metric';
}
