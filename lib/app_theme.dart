import 'package:flutter/material.dart';

class AppColors {
  // Warna utama
  static const Color darkChocolate  = Color(0xFF2D1910);
  static const Color mediumChocolate = Color(0xFF5C2E0E);
  static const Color gold            = Color(0xFFC58940);
  static const Color lightGold       = Color(0xFFE0A855);

  // Teks & latar
  static const Color creamWhite  = Color(0xFFFFFDEB);
  static const Color softCream   = Color(0xFFF5EDD8);
  static const Color textLight   = Color(0xFFF5EDD8);
  static const Color greyText    = Color(0xFF9E8C7A);
  static const Color cardBg      = Color(0xFF3D2218);

  // Status
  static const Color successGreen = Color(0xFF4CAF50);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        primaryColor: AppColors.darkChocolate,
        scaffoldBackgroundColor: AppColors.darkChocolate,
        fontFamily: 'serif',
        colorScheme: const ColorScheme.dark(
          primary: AppColors.gold,
          secondary: AppColors.lightGold,
          surface: AppColors.cardBg,
        ),
      );
}