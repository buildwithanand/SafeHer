import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF673AB7); // Deep Purple
  static const Color primaryDark = Color(0xFF1E0A3C); // Dark Blue / Deep Purple Top
  static const Color primaryBlack = Color(0xFF0D0218); // Almost black

  static const Color accent = Color(0xFFE91E63); // Pink / Magenta
  static const Color accentVariant = Color(0xFFFF4081); // Lighter pink
  
  static const Color background = primaryBlack; 
  static const Color surface = Colors.transparent;
  
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color textDim = Color(0xFF757575);
  
  static const Color error = Color(0xFFFF5252);
  static const Color success = Color(0xFF00E676);
  
  static const Color sosRed = Color(0xFFFF1744);
  static const Color sosGlow = Color(0x66FF1744);

  // Logo gradient for backgrounds/headers (Deep purple → dark blue → black)
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primaryDark,
      Color(0xFF100B29),
      primaryBlack,
    ],
  );
  
  // Safe routes map colors
  static const Color routeVerySafe = Color(0xFF00E676);
  static const Color routeSafe = Color(0xFF76FF03);
  static const Color routeModerate = Color(0xFFFFEA00);
  static const Color routeRisk = Color(0xFFFF9100);
  static const Color routeDangerous = Color(0xFFFF3D00);
  static const Color routeCritical = Color(0xFFD50000);
}
