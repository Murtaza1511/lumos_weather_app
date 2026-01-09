import 'package:flutter/material.dart';

class AppColors {
  // General Colors
  static const Color white = Colors.white;
  static const Color white70 = Colors.white70;
  static const Color black = Colors.black;
  
  // Weather Condition Colors - Cloudy
  static const Color cloudyDarkStart = Color(0xFF2C3E50);
  static const Color cloudyDarkEnd = Color(0xFF000000);
  static const Color cloudyLightStart = Color(0xFFBDC3C7);
  static const Color cloudyLightEnd = Color(0xFF2C3E50);

  // Weather Condition Colors - Rain/Drizzle
  static const Color rainDarkStart = Color(0xFF1A1A1D);
  static const Color rainDarkEnd = Color(0xFF4E4E50);
  static const Color rainLightStart = Color(0xFF4B6CB7);
  static const Color rainLightEnd = Color(0xFF182848);

  // Weather Condition Colors - Clear
  static const Color clearDarkStart = Color(0xFF0F2027);
  static const Color clearDarkEnd = Color(0xFF2C5364);
  static const Color clearLightStart = Color(0xFF2980B9);
  static const Color clearLightEnd = Color(0xFF6DD5FA);

  // Weather Condition Colors - Sunny
  static const Color sunnyStart = Color(0xFFF2994A);
  static const Color sunnyEnd = Color(0xFFF2C94C);
}
