import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Inspired by SafeHer Logo Gradient
  static const Color primaryDark = Color(0xFF361F5B); // Deep purple top
  static const Color primaryPink = Color(0xFFDE1E6E); // Vibrant pink bottom
  
  static const Color primary = primaryPink;
  static const Color secondary = primaryDark;
  
  static const Color background = Color(0xFFF4F6F9); 
  static const Color surface = Colors.white;
  
  static const Color textPrimary = Color(0xFF1E1E1E);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textLight = Colors.white;
  
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  
  // Custom SOS Red
  static const Color sosRed = Color(0xFFE53935);

  // Logo gradient for backgrounds/headers
  static const LinearGradient logoGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryDark, primaryPink],
  );
  
  static const LinearGradient logoGradientHorizontal = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primaryDark, primaryPink],
  );
}
